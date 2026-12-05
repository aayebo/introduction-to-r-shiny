from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
for name in ('capstone-math','capstone-statistics','ch09-example01'):
    path=Path('downloads')/(name+'.zip')
    with ZipFile(path) as z:
        entries=[(i,z.read(i)) for i in z.infolist()]
    matches=[i.filename for i,b in entries if i.filename.rsplit('/',1)[-1]=='app.R']
    if len(matches)!=1: raise ValueError(f'{path}: expected exactly one app.R')
    tmp=path.with_suffix('.tmp')
    with ZipFile(tmp,'w',ZIP_DEFLATED) as z:
        for i,b in entries: z.writestr(i,Path('apps',name,'app.R').read_bytes() if i.filename==matches[0] else b)
    tmp.replace(path)
