"""Run only fixed local fixtures. Quarantine is not a publish directory."""
import json,sys,time
from runner import ROOT, run, Reject
def measure(folder):
    folder.mkdir(exist_ok=False)
    for case in [p.stem for p in sorted((ROOT/'cases').glob('*.ly'))]+['mediawiki','johnny']:
        t=time.perf_counter()
        try:r=run((ROOT/'cases'/f'{case}.ly').read_bytes())
        except Reject as err:r={'code':-1,'logs':str(err)[-2000:],'job_ms':round(1000*(time.perf_counter()-t))}
        path=folder/f'{case}-{len(list(folder.glob(case+"-*.json")))+1}.json'
        path.write_text(json.dumps(r))
        print(path.name,r['code'],r['job_ms'],r.get('peak_MiB',r.get('peak_rss_MiB')),flush=True)
if __name__=='__main__':
    from pathlib import Path
    measure(Path(sys.argv[1]))

