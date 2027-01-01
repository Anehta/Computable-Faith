"""Rebuild the supplement in a fresh directory and replay its proof terms."""
from pathlib import Path
import subprocess, hashlib, sys, os, tempfile, json, re, time, argparse
H=Path(__file__).resolve().parent
R=H.parent
M=['Audit','Reverse','Coming','Refine','Scope','Bridge','Cases','Minimum','Routes','Closed','Witness']
def require(x,n):
    if not x: raise SystemExit(str(n))
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def check_old():
    saved=json.loads((R/'认出基督/verification/inputs.json').read_text(encoding='utf-8-sig'))
    for group,entries in saved.items():
        base=R/'认出基督' if group=='local' else R
        for rel,expected in entries.items():
            require(sha(base/rel)==expected, '原始依据已有变化 '+rel)
    print("已核对原项目",sum(map(len,saved.values())),"个输入文件",flush=True)

def supplemental():
    report=json.loads((H/'核对结果.json').read_text(encoding='utf-8-sig'))
    entries=report['file_hashes']
    for rel,expected in entries.items():
        p=(R/rel).resolve()
        require(p.is_relative_to(R) and p.is_file() and sha(p)==expected,'文件与出具时不同 '+rel)
    print('已核对补篇',len(entries),'个文件。此项只检查内容是否改变。',flush=True)

def main():
    parser=argparse.ArgumentParser(description="核对正文和前提编号，重新编译 Lean 4 补篇。")
    parser.add_argument('--whole',action='store_true',help='还从标准库重放整个依赖链')
    parser.add_argument('--rebuild-library',action='store_true',help='先让 Lake 检查并按需构建第五册依赖库')
    parser.add_argument('--quick',action='store_true',help='只核对新旧文件指纹，不运行 Lean')
    parser.add_argument('--record',action='store_true',help='开发者选项，更新证明记录后必须重新生成正文及核对结果')
    args=parser.parse_args()
    t=time.monotonic()
    check_old()
    if args.quick:
        supplemental()
        return
    def keep(name,content):
        if args.record:
            (H/name).write_text(content,encoding='utf-8',newline='\n')
            return
        expected=(H/name).read_text(encoding='utf-8-sig')
        if name=='lean.txt':
            require(content.strip()==expected.strip(),'导出的前提编号或证明依赖与出具时不同')
        else:
            pattern=r'^(?:CHECKED_MODULE \S+ \d+|PROJECT_MODULES \d+|REPLAYED_THEOREM_CONSTANTS \d+|FOUNDATION \S+|NEW_LOGICAL_AXIOMS \d+)'
            require(sorted(re.findall(pattern,content,re.M))==sorted(re.findall(pattern,expected,re.M)),name+' 模块或证明与发布记录不同')
            print(name,'核验通过',flush=True)

    env=os.environ.copy()
    env['PATH']=str(Path.home()/'.elan/bin')+os.pathsep+env.get('PATH','')
    cache=[x/'.lake/build/lib' for x in (R,R/'少量公理与教义',R/'认出基督')]
    if args.rebuild_library or not all((cache[-1]/'Basis'/(n+'.olean')).is_file()
          for n in ['Other101','FinalCost','ReturnName','RoadExamples','Together101']):
        subprocess.run(['lake','build','Basis'],cwd=R/'认出基督',check=True,env=env)
    def lean(*args):
        run=subprocess.run(['lean','-DwarningAsError=true','-DautoImplicit=false',*map(str,args)],
                         cwd=R,capture_output=True,env=env)
        out=(run.stdout+run.stderr).decode('utf-8').replace('\r\n','\n')
        if run.returncode or 'sorryAx' in out or 'error:' in out:
            raise SystemExit(out[-6000:]+'\n退出码 '+str(run.returncode))
        return out
    version=lean('--version')
    require('4.14.0' in version,version)
    work=R/'tmp/pdfs/axiom-list'
    work.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=work,prefix='proof-') as folder:
        tmp=Path(folder)
        env['LEAN_PATH']=os.pathsep.join(map(str,[tmp,*cache]))
        for m in M:
            print('编译',m,flush=True)
            text=lean('-R',H,'-o',tmp/(m+'.olean'),H/(m+'.lean'))
            require(not text.strip(),text[-900:])
        export=lean(H/'Export.lean')
        require('Scope.literal' in export and 'Scope.positive' in export and 'Scope.exactForm' in export and 'Scope.Witness.independent' in export,export[-400:])
        require(export.count('depends on axioms:')>=37,export[-800:])
        for deps in re.findall(r'depends on axioms: \[(.*?)\]',export):
            require(set(deps.split(', '))<={'propext','Classical.choice','Quot.sound'},deps)
        print('重放补篇内核证明',flush=True)
        log=lean('--run',H/'Replay.lean')
        require(log.strip().endswith('KERNEL_REPLAY PASSED') and 'NEW_LOGICAL_AXIOMS 0' in log,log[-600:])
        require({m for m in re.findall(r'^CHECKED_MODULE (\S+)',log,re.M)}==set(M),log[-900:])
        if args.whole:
            print('从标准库开始重放实际依赖',flush=True)
            total=lean('--run',H/'Replay.lean','whole')
            require(total.strip().endswith('KERNEL_REPLAY PASSED') and 'NEW_LOGICAL_AXIOMS 0' in total,total[-800:])
            require(set(M)<={m for m in re.findall(r'^CHECKED_MODULE (\S+)',total,re.M)},'缺少补篇模块')
            keep('whole.log',total)
        keep('lean.txt',export)
        keep('kernel.log',log)
        print(log[-420:],flush=True)
    print('通过',round(time.monotonic()-t,2),'秒')
if __name__=='__main__': main()
