"""Option 4 cost probe. No real HTTP endpoints, no uploads. Fixed inputs only."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import json,sys
root=Path(__file__).resolve().parent
origin='https://score.invalid/'
def route(req):
    path=req.request.url.removeprefix(origin)
    if path=='':return req.fulfill(content_type='text/html',body='<title>Local timing only</title>')
    if path=='worker.mjs':
        return req.fulfill(content_type='text/javascript',body="""
import {compile,loadRuntime} from './runtime.mjs';
onmessage=async ({data})=>{
 try{
 const start=performance.now();
 const [assets,wasmModule]=await Promise.all([
 fetch('./runtime.data.bin').then(x=>x.arrayBuffer()).then(x=>loadRuntime(new Uint8Array(x))),
 fetch('./lilypond.wasm').then(x=>x.arrayBuffer()).then(x=>WebAssembly.compile(x))]);
 const loaded=performance.now();
 const r=await compile(data,{assets,wasmModule,format:['svg','midi']});
 postMessage({load_ms:Math.round(loaded-start),compile_ms:Math.round(performance.now()-loaded),
 code:r.exitCode,sizes:Object.fromEntries(Object.entries(r.files).map(([k,v])=>[k,v.length]))});
 }catch(e){postMessage({error:e.name})}
}""")
    if path in ['runtime.mjs','dist-files.mjs','lilypond.mjs','lilypond.wasm','runtime.data.bin']:
        return req.fulfill(content_type='text/javascript' if path.endswith('mjs') else 'application/octet-stream',
                           body=(root/'engine'/path).read_bytes())
    req.abort()
with sync_playwright() as pw:
    b=pw.chromium.launch(channel='msedge',chromium_sandbox=True)
    ctx=b.new_context(service_workers='block')
    ctx.route('**/*',route)
    page=ctx.new_page()
    page.goto(origin)
    results={'version':b.version}
    for case in ['mediawiki','johnny','euphonium']:
        results[case]=page.evaluate("""source=>new Promise(resolve=>{
        const start=performance.now();
        const w=new Worker('/worker.mjs',{type:'module'});
        const done=r=>{w.terminate();clearTimeout(t);resolve({...r,elapsed_ms:Math.round(performance.now()-start)})};
        const t=setTimeout(()=>done({error:'deadline'}),135000);
        w.onmessage=e=>done(e.data); w.onerror=e=>done({error:e.message});
        w.postMessage(source);
        })""",(root/'cases'/f'{case}.ly').read_text(encoding='utf8'))
        print(case,results[case],flush=True)
        Path(sys.argv[1]).write_text(json.dumps(results,indent=2))
    b.close()

