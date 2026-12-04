import numpy as np
from scipy.spatial import Voronoi
import math, sys

# ===== Dense RANDOM (Poisson-disc) voronoi field on the unrolled cylinder =====
# Metric unrolled coords: u = x[mm], w = arc length[mm] = R_REF * theta[rad].
R_REF   = 15.5
X_HALF  = float(sys.argv[1]) if len(sys.argv)>1 else 56.0
TH_LO   = float(sys.argv[2]) if len(sys.argv)>2 else 20.0    # crest band low (deg)
TH_HI   = float(sys.argv[3]) if len(sys.argv)>3 else 160.0   # crest band high (deg)
R_MIN   = float(sys.argv[4]) if len(sys.argv)>4 else 8.0     # poisson min seed spacing (mm) -> cell size
INSET   = float(sys.argv[5]) if len(sys.argv)>5 else 1.0     # half strut width (mm)
MIN_AREA= float(sys.argv[6]) if len(sys.argv)>6 else 18.0    # drop cells below this (mm^2) -> no slivers
SIZEVAR = float(sys.argv[7]) if len(sys.argv)>7 else 0.45    # 0..1 randomness of cell SIZE (radius jitter)
CELL_ROUND = 1.6            # corner fillet radius for the organic rounded-cell look (mm)
SEED    = int(sys.argv[8])   if len(sys.argv)>8 else 11
OUT     = sys.argv[9]        if len(sys.argv)>9 else "voronoi_cells_cyl_organic.scad"

W_LO = math.radians(TH_LO)*R_REF
W_HI = math.radians(TH_HI)*R_REF
rng  = np.random.default_rng(SEED)

# ---- variable-radius Bridson Poisson-disc sampling in [xlo,xhi] x [wlo,whi] ----
# Variable radius gives the reference's mix of big and small cells.
def rad_at(p):
    # smooth-ish spatial variation of target spacing -> varied cell sizes
    n = 0.5 + 0.5*math.sin(p[0]*0.13+1.7)*math.cos(p[1]*0.17-0.6)
    return R_MIN * (1.0 - SIZEVAR*0.5 + SIZEVAR*n)

def poisson(xlo,xhi,wlo,whi,k=30):
    cell = R_MIN/math.sqrt(2)
    gw = int((xhi-xlo)/cell)+1; gh=int((whi-wlo)/cell)+1
    grid = -np.ones((gw,gh),dtype=int)
    pts=[]; active=[]
    def gi(p): return (int((p[0]-xlo)/cell), int((p[1]-wlo)/cell))
    p0=np.array([rng.uniform(xlo,xhi), rng.uniform(wlo,whi)])
    pts.append(p0); active.append(0); g=gi(p0); grid[g]=0
    def ok(p):
        if not (xlo<=p[0]<=xhi and wlo<=p[1]<=whi): return False
        gx,gy=gi(p)
        rr=rad_at(p)
        for ax in range(max(0,gx-2),min(gw,gx+3)):
            for ay in range(max(0,gy-2),min(gh,gy+3)):
                j=grid[ax,ay]
                if j>=0:
                    q=pts[j]
                    if (p[0]-q[0])**2+(p[1]-q[1])**2 < (0.5*(rr+rad_at(q)))**2:
                        return False
        return True
    while active:
        ai=rng.integers(len(active)); idx=active[ai]; base=pts[idx]
        placed=False
        rr=rad_at(base)
        for _ in range(k):
            ang=rng.uniform(0,2*math.pi); d=rng.uniform(rr,2*rr)
            p=base+np.array([math.cos(ang),math.sin(ang)])*d
            if ok(p):
                pts.append(p); active.append(len(pts)-1); grid[gi(p)]=len(pts)-1
                placed=True; break
        if not placed:
            active.pop(ai)
    return np.array(pts)

interior = poisson(-X_HALF, X_HALF, W_LO, W_HI)
print(f"  poisson placed {len(interior)} seeds")

# guard ring placed JUST outside the band so interior cells are bounded tightly
# to the band edge (not dragged far out -> avoids losing edge cells).
go = R_MIN*0.55
gstep = R_MIN*0.7
g=[]
for x in np.arange(-X_HALF-go, X_HALF+go+1e-6, gstep):
    g.append((x,W_LO-go)); g.append((x,W_HI+go))
for w in np.arange(W_LO-go, W_HI+go+1e-6, gstep):
    g.append((-X_HALF-go,w)); g.append((X_HALF+go,w))
guards=np.array(g)

vor=Voronoi(np.vstack([interior,guards]))

def convex_inset(P,d):
    P=np.asarray(P,float)
    area=sum(P[i][0]*P[(i+1)%len(P)][1]-P[(i+1)%len(P)][0]*P[i][1] for i in range(len(P)))
    if area<0: P=P[::-1]
    n=len(P); lines=[]
    for i in range(n):
        a=P[i]; b=P[(i+1)%n]; e=b-a; L=math.hypot(*e)
        if L<1e-9: return None
        nrm=np.array([-e[1],e[0]])/L
        lines.append((a+nrm*d,nrm))
    out=[]
    for i in range(n):
        a1,n1=lines[i]; a2,n2=lines[(i+1)%n]
        A=np.array([n1,n2]); bb=np.array([n1@a1,n2@a2])
        if abs(np.linalg.det(A))<1e-9: return None
        out.append(np.linalg.solve(A,bb))
    return np.array(out)

def sarea(P):  # signed area
    return sum(P[i][0]*P[(i+1)%len(P)][1]-P[(i+1)%len(P)][0]*P[i][1] for i in range(len(P)))/2
def parea(P):
    return abs(sarea(P))

def is_convex_ccw(P):
    n=len(P)
    if n<3: return False
    s=0
    for i in range(n):
        a=P[i]; b=P[(i+1)%n]; c=P[(i+2)%n]
        cz=(b[0]-a[0])*(c[1]-b[1])-(b[1]-a[1])*(c[0]-b[0])
        if cz<-1e-6: return False   # right turn -> not convex CCW
    return True

def round_corners(P, r, seg=2):
    # fillet each convex corner of CCW polygon P with radius ~r
    P=np.asarray(P,float); n=len(P); out=[]
    for i in range(n):
        a=P[(i-1)%n]; v=P[i]; b=P[(i+1)%n]
        e1=a-v; e2=b-v
        l1=np.linalg.norm(e1); l2=np.linalg.norm(e2)
        if l1<1e-6 or l2<1e-6: out.append(v); continue
        u1=e1/l1; u2=e2/l2
        t=min(r, 0.45*l1, 0.45*l2)
        p1=v+u1*t; p2=v+u2*t
        for s in range(seg+1):
            f=s/seg
            # quadratic bezier p1 -> v -> p2 approximates the fillet
            q=(1-f)**2*p1 + 2*(1-f)*f*v + f*f*p2
            out.append(q)
    return np.array(out)

cells=[]; dropped=0
for k in range(len(interior)):
    reg=vor.regions[vor.point_region[k]]
    if not reg or -1 in reg: continue
    poly=vor.vertices[reg]
    # clip region vertices to the band (so edge cells stay, bounded to the band)
    poly=np.array(poly)
    poly[:,0]=np.clip(poly[:,0], -X_HALF, X_HALF)
    poly[:,1]=np.clip(poly[:,1], W_LO, W_HI)
    a0=sarea(poly)
    ins=convex_inset(poly,INSET)
    if ins is None: dropped+=1; continue
    if sarea(ins)*a0 <= 0: dropped+=1; continue          # winding flipped -> collapsed (spike source)
    if parea(ins)<MIN_AREA: dropped+=1; continue
    bb=ins.max(axis=0)-ins.min(axis=0)
    if min(bb)<3.0: dropped+=1; continue
    fin = round_corners(ins, CELL_ROUND)
    cells.append([(float(p[0]), math.degrees(p[1]/R_REF)) for p in fin])

L=[f"// AUTO-GENERATED gen_cyl_voronoi_organic.py - dense RANDOM voronoi (poisson-disc)",
   f"// each cell = [x_mm, theta_deg] verts. theta: 0=+Z seam, 90=-Y crest, 180=-Z",
   f"// R_MIN={R_MIN} inset={INSET} band th=[{TH_LO},{TH_HI}] x=+/-{X_HALF} sizevar={SIZEVAR} seed={SEED}",
   f"// {len(cells)} cells ({dropped} small dropped)","cyl_cells = ["]
for c in cells:
    L.append("  ["+", ".join(f"[{x:.3f},{t:.3f}]" for x,t in c)+"],")
L.append("];")
open(OUT,"w").write("\n".join(L)+"\n")
print(f"wrote {OUT}: {len(cells)} cells, {dropped} small dropped (R_MIN={R_MIN}, seed={SEED})")
