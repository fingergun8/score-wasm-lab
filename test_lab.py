"""Local regression checks. No network and no native LilyPond invocation."""
import base64, hashlib, json, os, tempfile, unittest
from pathlib import Path
from render import publish
from runner import ROOT, Reject, run
from validate import svg, midi, validate

def fixture(body='<g/>'):
    return ('<svg xmlns="http://www.w3.org/2000/svg" width="12mm" height="16mm" viewBox="0 0 12 16">'+body+'</svg>').encode()

def reply(*names):
    return dict(code=0, files=[[n,base64.b64encode(fixture()).decode()] for n in names])

class Profile(unittest.TestCase):
    def test_pages(self):
        self.assertEqual(list(validate(reply('score-3.svg','score-2.svg'))),['page-1.svg','page-2.svg'])
        for bad in [('score-1.svg','score-3.svg'),('score.svg','score.svg'),('other.svg',),
                    ('score.svg','score-2.svg'),tuple(f'score-{i}.svg' for i in range(1,10))]:
            with self.assertRaises(ValueError):validate(reply(*bad))

    def test_svg(self):
        for body in ['<image/>','<g id="other"/>','<style/>','<rect width="3000"/>','<g>'*18+'</g>'*18]:
            with self.assertRaises(ValueError):svg(fixture(body))
        t='translate(1, 2) scale(1, 1)'
        self.assertIn(t.encode(),svg(fixture(f'<g transform="{t}"/>')))
        with self.assertRaises(ValueError):svg(b' '*2500001)

    def test_music(self):
        data=(ROOT/'results/johnny/score.midi').read_bytes()
        self.assertEqual(midi(data),data)
        for bad in [data[:-1],data+b'?',b'']:
            with self.assertRaises(ValueError):midi(bad)

    def test_publish(self):
        with tempfile.TemporaryDirectory() as d:
            target=Path(d)/'out'
            result=reply('score.svg')
            with self.assertRaises(ValueError):publish(b'abc',dict(result,code=1),target)
            self.assertFalse(target.exists())
            publish(b'abc',result,target)
            with self.assertRaises(FileExistsError):publish(b'abc',result,target)

    def test_evidence(self):
        sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
        manifests=list((ROOT/'results').glob('*/manifest.json'))
        self.assertEqual(len(manifests),11)
        for f in manifests:
            record=json.loads(f.read_text())
            self.assertEqual(record['source_sha256'],sha(ROOT/'cases'/(f.parent.name+'.ly')))
            for name,h in record['artifacts'].items():
                path=f.parent/name
                self.assertEqual(h,sha(path))
                (svg if name.endswith('.svg') else midi)(path.read_bytes())
        for name,h in json.loads((ROOT/'trusted.json').read_text()).items():
            self.assertEqual(sha(ROOT/'cases'/name),h)
        rows=json.loads((ROOT/'results/tempo.json').read_text())
        self.assertEqual(len(rows),6)
        self.assertTrue(all(r['native_unchanged'] and r['new_matches'] for r in rows))
        self.assertEqual(rows[-1]['new_wasm_tempi'],[666666,833333])

    def test_source(self):
        for b in (b'',b' '*65537,b'\xff'):
            with self.assertRaises(ValueError):run(b)

    @unittest.skipUnless(os.getenv('TEST_ENGINE')=='1','set TEST_ENGINE=1 after prepare')
    def test_engine(self):
        with self.assertRaisesRegex(Reject,'deadline'):run(b'{ c4 }',seconds=0.01)
        bad=run((ROOT/'cases/invalid.ly').read_bytes())
        self.assertNotEqual(bad['code'],0)
        self.assertFalse(bad['files'])
        self.assertEqual(set(validate(run((ROOT/'cases/mediawiki.ly').read_bytes()))),{'page-1.svg','score.midi'})

