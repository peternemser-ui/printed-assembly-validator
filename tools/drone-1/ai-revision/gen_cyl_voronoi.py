import numpy as np
from scipy.spatial import Voronoi
import math, sys

# ----- domain (metric unrolled: u = x[mm], w = arc length[mm]) -----
R_REF   = 15.5          # mid-wall radius used to map theta<->arc (mm)
# voronoi x span (mm, half-length).  Must stay CLAMP_L/2 - end-cap land; arg 7
# so a longer clamp body can be re-skeletonised without editing this file.
X_HALF  = float(sys.argv[7]) if len(sys.argv)>7 else 56.0
TH_LO, TH_HI = 14.0, 166.0   # crest band (deg)
W_LO = math.radians(TH_LO)*R_REF
W_HI = math.radians(TH_HI)*R_REF
SPACING = float(sys.argv[1]) if len(sys.argv)>1 else 11.0   # seed pitch (mm)
INSET   = float(sys.argv[2]) if len(sys.argv)>2 else 1.7    # half strut width (mm)
LLOYD   = 1            # 1 relax keeps organic width variation (3 over-regularises)
SEED    = 3

rng = np.random.default_rng(SEED)

def jittered(xlo,xhi,wlo,whi,pitch,jit):
    pts=[]
    nx=max(1,int(round((xhi-xlo)/pitch)))
    nw=max(1,int(round((whi-wlo)/pitch)))
    for i in range(nx+1):
        for j in range(nw+1):
            x=xlo+(xhi-xlo)*i/nx
            w=wlo+(whi-wlo)*j/nw
            x+=rng.uniform(-jit,jit); w+=rng.uniform(-jit,jit)
            pts.append((x,w))
    return np.array(pts)

# ----- ROW-BASED seeding: ROWS even rows centred on the crest (theta=90) -----
# A single row (ROWS=1) gives one clean line of larger windows along the crest,
# instead of the cramped 2-row honeycomb that put small holes against the seam.
ROWS          = int(sys.argv[5]) if len(sys.argv)>5 else 1
BAND_HALF_DEG = float(sys.argv[6]) if len(sys.argv)>6 else 40.0   # holes span theta 90 +/- this
pad = SPACING*1.4
W_C    = math.radians(90)*R_REF              # crest arc coordinate
W_HALF = math.radians(BAND_HALF_DEG)*R_REF   # half band height in arc
W_LO_B, W_HI_B = W_C - W_HALF, W_C + W_HALF   # hole-band edges (solid seam land outside)

if ROWS == 1:
    row_ws = [W_C]
else:
    span = 2*W_HALF*(ROWS-1)/ROWS
    row_ws = [W_C - span/2 + span*r/(ROWS-1) for r in range(ROWS)]

interior=[]
nx = max(1, int(round(2*X_HALF/SPACING)))
for ri,w0 in enumerate(row_ws):
    xoff = 0 if ri%2==0 else SPACING*0.5     # brick-stagger multi-row
    for i in range(nx+1):
        x = -X_HALF + 2*X_HALF*i/nx + xoff + rng.uniform(-SPACING*0.42, SPACING*0.42)
        w = w0 + rng.uniform(-1,1)*(SPACING*0.10 if ROWS>1 else 2.2)
        interior.append((x,w))
interior=np.array(interior)

def make_guards():
    g=[]
    # guard rows at twice the band half-height so kept cells reach the band edge
    for gw in (W_C - 2*W_HALF, W_C + 2*W_HALF):
        for x in np.arange(-X_HALF-pad, X_HALF+pad+1e-6, SPACING):
            g.append((x, gw))
    for w in np.arange(W_LO_B-pad, W_HI_B+pad+1e-6, SPACING):
        g.append((-X_HALF-pad, w)); g.append((X_HALF+pad, w))
    return np.array(g)

def in_domain(p):
    return (-X_HALF<=p[0]<=X_HALF) and (W_LO_B-1<=p[1]<=W_HI_B+1)

# Lloyd relaxation on interior seeds; for ROWS=1 lock theta so it stays one row
for it in range(LLOYD):
    guards=make_guards()
    allpts=np.vstack([interior,guards])
    vor=Voronoi(allpts)
    new=[]
    for k in range(len(interior)):
        reg=vor.regions[vor.point_region[k]]
        if not reg or -1 in reg:
            new.append(interior[k]); continue
        poly=vor.vertices[reg]
        c=poly.mean(axis=0)
        c[0]=min(max(c[0],-X_HALF),X_HALF)
        # keep cells inside the hole band (don't hard-lock theta -> preserves organic height variation)
        c[1]=min(max(c[1], W_LO_B+0.5), W_HI_B-0.5)
        new.append(c)
    interior=np.array(new)

# final voronoi
guards=make_guards()
allpts=np.vstack([interior,guards])
vor=Voronoi(allpts)

def convex_inset(poly, d):
    # poly: Nx2 convex, arbitrary orientation. Offset each edge inward by d,
    # return new vertices as intersection of consecutive offset lines.
    P=np.asarray(poly,float)
    # ensure CCW
    area=0.0
    for i in range(len(P)):
        x1,y1=P[i]; x2,y2=P[(i+1)%len(P)]
        area+=x1*y2-x2*y1
    if area<0: P=P[::-1]
    n=len(P); lines=[]
    for i in range(n):
        a=P[i]; b=P[(i+1)%n]
        e=b-a; L=np.hypot(*e)
        if L<1e-9: return None
        # inward normal for CCW polygon is (e_y, -e_x)? For CCW, left normal (-e_y,e_x) points inward.
        nrm=np.array([-e[1],e[0]])/L
        a2=a+nrm*d
        lines.append((a2,nrm))
    out=[]
    for i in range(n):
        a1,n1=lines[i]; a2,n2=lines[(i+1)%n]
        # intersect lines: point x with n1.(x-a1)=0 and n2.(x-a2)=0
        A=np.array([n1,n2]); bb=np.array([n1@a1, n2@a2])
        det=np.linalg.det(A)
        if abs(det)<1e-9: return None
        out.append(np.linalg.solve(A,bb))
    out=np.array(out)
    # reject if collapsed
    if len(out)<3: return None
    return out

def poly_area(P):
    a=0.0
    for i in range(len(P)):
        x1,y1=P[i]; x2,y2=P[(i+1)%len(P)]
        a+=x1*y2-x2*y1
    return abs(a)/2

MIN_AREA   = float(sys.argv[3]) if len(sys.argv)>3 else 60.0   # drop cells smaller than this (mm^2) - kills slivers
MIN_MINDIM = 5.0    # drop skinny cells whose smaller bbox side < this (mm)
# Drop the seam-adjacent row of small/foreshortened holes: keep only cells whose
# centroid theta is at least SEAM_DROP deg from either seam (0 / 180).
SEAM_DROP  = float(sys.argv[4]) if len(sys.argv)>4 else 38.0   # deg

cells=[]; dropped=0
for k in range(len(interior)):
    if not in_domain(interior[k]): continue
    reg=vor.regions[vor.point_region[k]]
    if not reg or -1 in reg: continue
    poly=vor.vertices[reg]
    ins=convex_inset(poly, INSET)
    if ins is None: continue
    # clip vertices to a little beyond domain (avoid spilling into seam land / ends)
    ok=True
    for p in ins:
        if p[0]<-X_HALF-2 or p[0]>X_HALF+2: ok=False;break
        if p[1]<W_LO-2 or p[1]>W_HI+2: ok=False;break
    if not ok: continue
    # ---- sliver / small-hole rejection (the cells the user circled) ----
    if poly_area(ins) < MIN_AREA: dropped+=1; continue
    bb=ins.max(axis=0)-ins.min(axis=0)
    if min(bb) < MIN_MINDIM: dropped+=1; continue
    cen_th=math.degrees(ins.mean(axis=0)[1]/R_REF)
    if cen_th < SEAM_DROP or cen_th > 180-SEAM_DROP: dropped+=1; continue
    # map back w -> theta(deg)
    cell=[(float(p[0]), math.degrees(p[1]/R_REF)) for p in ins]
    cells.append(cell)
print(f"  dropped {dropped} small/sliver cells (MIN_AREA={MIN_AREA}, MIN_MINDIM={MIN_MINDIM})")

# write SCAD data
lines=["// AUTO-GENERATED by gen_cyl_voronoi.py - voronoi cells on unrolled cylinder",
       "// each cell = list of [x_mm, theta_deg] vertices (theta: 0=+Z top seam, 90=-Y crest, 180=-Z)",
       f"// spacing={SPACING} inset={INSET} R_ref={R_REF} band th=[{TH_LO},{TH_HI}] x=+/-{X_HALF}",
       f"// {len(cells)} cells",
       "cyl_cells = ["]
for c in cells:
    verts=", ".join(f"[{x:.3f},{t:.3f}]" for x,t in c)
    lines.append(f"  [{verts}],")
lines.append("];")
open("voronoi_cells_cyl.scad","w").write("\n".join(lines)+"\n")
print(f"wrote voronoi_cells_cyl.scad : {len(cells)} cells (spacing={SPACING}, inset={INSET})")
