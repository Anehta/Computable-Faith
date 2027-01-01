"""Assemble a self-contained reading and source package using an explicit file list."""
import hashlib, json, tempfile, re
from zipfile import ZipFile, ZIP_DEFLATED
from pathlib import Path
from verify import check_old, supplemental

H=Path(__file__).resolve().parent
ROOT=H.parent
OUT=ROOT/'output'
PACKAGE=OUT/'公理核对补篇.zip'
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def inputs():
    saved=ROOT/'认出基督/verification/inputs.json'
    verified=H/'核对结果.json'
    selected={saved,verified}
    for group,items in json.loads(saved.read_text(encoding='utf-8-sig')).items():
        base=ROOT/'认出基督' if group=='local' else ROOT
        selected.update(base/x for x in items)
    selected.update(ROOT/rel for rel in json.loads(verified.read_text(encoding='utf-8-sig'))['file_hashes'])
    for rel in ('认出基督/docs/问题.json','认出基督/tools/localbrowser.py',
                '少量公理与教义/docs/候选.txt','少量公理与教义/verification/全题方案.tsv',
                '少量公理与教义/verification/位格方案.tsv'):
        selected.add(ROOT/rel)
    for path in selected:
        if not path.is_file() or not path.resolve().is_relative_to(ROOT) or path.suffix in ['.pyc','.olean'] or '.lake' in path.parts:
            raise ValueError(path)
    return {p.relative_to(ROOT).as_posix():p for p in selected}

def main():
    check_old()
    supplemental()
    files=inputs()
    for p in files.values():
        if p.suffix!='.lean':continue
        for mod in re.findall(r'^import ([a-zA-Z0-9._]+)',p.read_text(encoding='utf-8-sig'),re.M):
            if mod.split('.')[0] in ('Lean','Std','Init'):continue
            if not any(d+mod.replace('.','/')+'.lean' in files for d in ('','少量公理与教义/','认出基督/','公理核对/')):
                raise ValueError((p,mod))
    OUT.mkdir(parents=True,exist_ok=True)
    temporary=ROOT/'tmp'/'pdfs'/'axiom-list'
    temporary.mkdir(parents=True,exist_ok=True)
    welcome=('请先打开 公理核对/README.md。\n\n'
             '直接阅读　output/pdf/我们的公理清单.pdf\n'
             '逐项明细　公理核对/正文逐条版.md\n'
             '本地检索、试删和导出　公理核对/公理清单.html\n'
             '验证证明　完整解压后，双击 公理核对/复验.cmd。需要 Python 及 Lean 4.14.0。\n'
             '第一次复验将用附带的本地项目源文件构建依赖库。\n'
             '本补篇不替代原有五册的排版和总归档。\n')
    name='从这里开始.txt'
    with tempfile.TemporaryDirectory(dir=temporary,prefix='bundle-') as directory:
        tmp=Path(directory)/PACKAGE.name
        with ZipFile(tmp,'w',ZIP_DEFLATED,compresslevel=6) as z:
            z.writestr(name,welcome.encode('utf-8-sig'))
            for rel,p in sorted(files.items()):z.write(p,rel)
        with ZipFile(tmp) as z:
            if z.testzip() is not None or set(z.namelist())!={*files,name} or len(z.namelist())!=1+len(files):
                raise ValueError('压缩包结构不符')
            for rel,p in files.items():
                if z.read(rel)!=p.read_bytes():raise ValueError(rel)
        d=sha(tmp)
        tmp.replace(PACKAGE)
        if sha(PACKAGE)!=d: raise ValueError(PACKAGE)
    PACKAGE.with_suffix('.sha256').write_text(d+'  '+PACKAGE.name+'\n',encoding='utf-8')
    print('通过',len(files)+1,'个文件',PACKAGE.stat().st_size,'字节',PACKAGE)
if __name__=='__main__':main()
