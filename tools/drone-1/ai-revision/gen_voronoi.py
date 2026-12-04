import numpy as np
from scipy.spatial import Voronoi

PX, PY = 26.0, 48.0     # plate half-width X, half-length Y (full 52 x 96)
RIB_HALF = 1.0          # inward inset per cell -> ~2.0 mm solid ribs between cells
PITCH = 12.0
SEED = 7

rng = np.random.default_rng(SEED)
xs = np.arange(-PX-8, PX+8+1e-9, PITCH)
ys = np.arange(-PY-8, PY+8+1e-9, PITCH)
pts=[]
for x in xs:
    for y in ys:
        pts.append([x+(rng.random()-0.5)*PITCH*0.55, y+(rng.random()-0.5)*PITCH*0.55])
vor = Voronoi(np.array(pts))

def clip_rect(poly):
    def inside(p,e):
        return {'l':p[0]>=-PX,'r':p[0]<=PX,'b':p[1]>=-PY,'t':p[1]<=PY}[e]
    def isect(a,b,e):
        ax,ay=a; bx,by=b
        if e in('l','r'):
            xe=-PX if e=='l' else PX; t=(xe-ax)/(bx-ax); return [xe,ay+t*(by-ay)]
        ye=-PY if e=='b' else PY; t=(ye-ay)/(by-ay); return [ax+t*(bx-ax),ye]
    out=poly
    for e in('l','r','b','t'):
        if not out: break
        inp=out; out=[]
        for i in range(len(inp)):
            cur=inp[i]; prv=inp[i-1]; ci=inside(cur,e); pi=inside(prv,e)
            if ci:
                if not pi: out.append(isect(prv,cur,e))
                out.append(cur)
            elif pi:
                out.append(isect(prv,cur,e))
    return out

def ensure_ccw(poly):
    a=np.array(poly)
    area=0.5*(np.dot(a[:,0],np.roll(a[:,1],-1))-np.dot(a[:,1],np.roll(a[:,0],-1)))
    return poly if area>0 else poly[::-1]

def inset_convex(poly,d):
    # convex polygon inward inset = intersect half-planes pushed in by d
    poly=ensure_ccw(poly); n=len(poly); out=poly
    for i in range(n):
        a=np.array(poly[i]); b=np.array(poly[(i+1)%n])
        e=b-a; L=np.hypot(*e)
        if L<1e-9: continue
        # inward normal for CCW polygon = rotate edge +90 (left)
        nx,ny=-e[1]/L, e[0]/L
        # push line inward by d
        ax,ay=a[0]+nx*d, a[1]+ny*d
        # clip 'out' by half-plane: keep points where ((p-a')·n)>=0
        clipped=[]; m=len(out)
        for j in range(m):
            cur=np.array(out[j]); prv=np.array(out[j-1])
            dc=(cur[0]-ax)*nx+(cur[1]-ay)*ny
            dp=(prv[0]-ax)*nx+(prv[1]-ay)*ny
            if dc>=0:
                if dp<0:
                    t=dp/(dp-dc); clipped.append(list(prv+t*(cur-prv)))
                clipped.append(list(cur))
            elif dp>=0:
                t=dp/(dp-dc); clipped.append(list(prv+t*(cur-prv)))
        out=clipped
        if len(out)<3: return None
    return out

def area_of(poly):
    a=np.array(poly)
    return 0.5*abs(np.dot(a[:,0],np.roll(a[:,1],-1))-np.dot(a[:,1],np.roll(a[:,0],-1)))

cells=[]
for ri in vor.point_region:
    region=vor.regions[ri]
    if not region or -1 in region: continue
    poly=[list(vor.vertices[i]) for i in region]
    c=np.array(poly).mean(axis=0)
    if abs(c[0])>PX-0.5 or abs(c[1])>PY-0.5: continue
    cp=clip_rect(poly)
    if len(cp)<3 or area_of(cp)<10: continue
    ins=inset_convex(cp,RIB_HALF)
    if not ins or area_of(ins)<6: continue
    cells.append([[round(p[0],3),round(p[1],3)] for p in ins])

L=[]
L.append("// =====================================================================")
L.append("// radar_voronoi_cells.scad  -  AUTO-GENERATED Voronoi cell polygons (X,Y)")
L.append("// =====================================================================")
L.append("// gen_voronoi.py : scipy Voronoi, jittered grid (pitch %g, seed %d)," % (PITCH,SEED))
L.append("// each convex cell inset %g mm so ~%g mm solid ribs survive between cells." % (RIB_HALF,2*RIB_HALF))
L.append("// %d cells in the plate (X,Y) plane; plate %g x %g mm." % (len(cells),2*PX,2*PY))
L.append("// Consumed by radar_mount_voronoi_AI.scad: rounded, clipped to the safe plate")
L.append("// region (border + bolt-boss + collar-footprint keepouts), then subtracted.")
L.append("// REGENERATE: python gen_voronoi.py  (do not hand-edit).")
L.append("// =====================================================================")
L.append("module radar_voronoi_cells_2d() {")
for cp in cells:
    L.append("  polygon([%s]);"%(", ".join("[%.3f,%.3f]"%(p[0],p[1]) for p in cp)))
L.append("}")
out="\n".join(L)+"\n"
dst=r"F:\Dropbox\Client Desktop 2026\AuPt Industries LLC\drone\3d printer parts\ai-revision\radar_voronoi_cells.scad"
open(dst,"w").write(out)
print("wrote",len(cells),"cells")
