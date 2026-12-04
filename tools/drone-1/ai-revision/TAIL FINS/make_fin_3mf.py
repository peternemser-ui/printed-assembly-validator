# Builds stl/fin_blade_std_scadtext_2colour.3mf (SCAD-lettered, legacy) from fin_blade_std.stl (white) + fin_blade_std_brand.stl (red)
# as ONE object with two parts, written by bbl3mf.py so Bambu/Orca map each part to its own
# extruder (a bare core-spec 3MF loses the colours and trips "invalid config, load geometry only").
import struct, sys, os
here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, here)
def read_stl(path):
    data = open(path,'rb').read()
    tris = []
    if data[:5] == b'solid' and b'facet' in data[:300]:
        vs=[]
        for line in data.decode('ascii','ignore').splitlines():
            p=line.split()
            if p and p[0]=='vertex': vs.append(tuple(float(x) for x in p[1:4]))
        tris=[tuple(vs[i:i+3]) for i in range(0,len(vs),3)]
    else:
        n=struct.unpack('<I',data[80:84])[0]
        for i in range(n):
            o=84+i*50; f=struct.unpack('<12f',data[o:o+48])
            tris.append(((f[3],f[4],f[5]),(f[6],f[7],f[8]),(f[9],f[10],f[11])))
    idx={}; verts=[]; faces=[]
    for t in tris:
        ids=[]
        for v in t:
            k=tuple(round(c,5) for c in v)
            if k not in idx: idx[k]=len(verts); verts.append(k)
            ids.append(idx[k])
        if len(set(ids))==3: faces.append(ids)
    return verts,faces
import bbl3mf                                   # Bambu-native 3MF writer (model_settings.config)
# colour per part: body first (extruder 1), brand second (extruder 2)
parts=[('fin_blade_std.stl','fin_body','#1A1A1A',1),('fin_blade_std_brand.stl','AuPt_brand','#FFFFFF',2)]
if len(sys.argv)>1 and sys.argv[1]=='raised':
    parts=[('fin_blade_std_raised.stl','fin_body','#1A1A1A',1),('fin_blade_std_raised_brand.stl','AuPt_brand','#FFFFFF',2)]
    outname='fin_blade_std_scadtext_raised_2colour.3mf'
else: outname='fin_blade_std_scadtext_2colour.3mf'   # SCAD-lettered legacy; the Illustrator artwork build owns fin_blade_std_2colour.3mf
spec=[]
for f,name,col,ext in parts:
    v,fc=read_stl(os.path.join(here,'stl',f))
    print(f, len(v),'verts', len(fc),'tris ->',name,'extruder',ext,col)
    spec.append(dict(name=name,verts=v,faces=fc,colour=col,extruder=ext))
out=os.path.join(here,'stl',outname)
bbl3mf.write(out, spec, title=os.path.splitext(outname)[0])
