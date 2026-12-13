"""Offline pixel comparison and image-load check of locally parsed wiki content."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import json,sys,base64,io
from PIL import Image,ImageChops
from validate import svg,require
lab=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2])
with sync_playwright() as pw:
    b=pw.chromium.launch(channel="msedge",chromium_sandbox=True)
    ctx=b.new_context(service_workers='block')
    def intercept(route):
        url=route.request.url
        if url=='https://score.invalid/':
            route.fulfill(content_type='text/html',body=(lab/'stored.html').read_text(encoding='utf8'))
        elif url.startswith('https://score.invalid/images/lilypond/') and url.endswith('.svg'):
            path=(lab/'core'/url.split('.invalid/')[1]).resolve()
            require(path.is_relative_to(lab/'core/images/lilypond'))
            route.fulfill(content_type='image/svg+xml',body=path.read_bytes())
        else:route.abort()
    ctx.route('**/*',intercept)
    page=ctx.new_page()
    page.goto('https://score.invalid/')
    sizes=page.evaluate("Array.from(document.images,i=>[i.naturalWidth,i.naturalHeight])")
    require(len(sizes)==5 and all(w*h for w,h in sizes))
    stats=dict(local_wiki_images=sizes,version=b.version)
    for i in (1,2):
        imgs=[]
        for name,data in [('native',svg((lab/f'native/johnny-{i+1}.svg').read_bytes())),
                          ('wasm',(out/f'johnny/page-{i}.svg').read_bytes())]:
            url='data:image/svg+xml;base64,'+base64.b64encode(data).decode()
            pixels=page.evaluate("""async url=>{const img=new Image; img.src=url; await img.decode();
                const c=document.createElement('canvas'); c.width=1260;c.height=1782;
                const g=c.getContext('2d');g.fillStyle='white';g.fillRect(0,0,1260,1782);
                g.drawImage(img,0,0,1260,1782);return c.toDataURL().split(',')[1]}""",url)
            im=Image.open(io.BytesIO(base64.b64decode(pixels))).convert('L')
            im.save(out/f'{name}-{i}.png')
            imgs.append(im)
        hist=ImageChops.difference(*imgs).histogram()
        stats[str(i)]={'changed_gt_32_percent':round(sum(hist[33:])*100/sum(hist),3),
                       'mean_absolute_gray_delta':round(sum(j*n for j,n in enumerate(hist))/sum(hist),3)}
    print(stats)
    (out/'visual.json').write_text(json.dumps(stats,indent=2))
    b.close()

