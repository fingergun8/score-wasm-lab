# Score WASM lab

Can a server-side LilyPond WebAssembly worker preserve existing MediaWiki Score notation? This independent offline experiment for [Wikimedia T447038](https://phabricator.wikimedia.org/T447038) tests rendering, playback and cache behavior. No Wikimedia affiliation or production approval is implied.

**11 of 12 valid inputs rendered.** On the two-page *Johnny’s in Town* test, native and WASM LilyPond 2.26.0 produced matching multisets of 2,808 timed MIDI events. One real fixture failed. A default tempo change reproduced in both 2.26 builds. Cold Windows workers took 51–52 seconds for the book and about 893 MiB of job commit. This is a feasibility prototype with open security and capacity questions.

[Matched-version results](MATCHED.md) · [Example page](results/wasm-2.png) · [MIDI](results/johnny/score.midi) · [License inventory](LICENSES.md)

The standalone worker accepts complete LilyPond input. A separate SQLite experiment used precomputed results with Score execution disabled. No online compilation path has been added to MediaWiki.

* [Decision and source review](ARCHITECTURE.md) · [Security boundaries](SECURITY.md) · [Five options and planning ranges](BENCHMARKS.md)
* [Notation and MIDI comparisons](COMPATIBILITY.md) · [2.24.4 baseline](results/summary.json) · [Windows tests](results/tests.txt) · [Linux tests](results/linux.txt)
* [Wiki reproduction and review notes](GERRIT-SUBMISSION.md) · [Tempo experiment](tempo.patch) · [Cache experiment](cache.patch)

## Linux quick start

Use an isolated, RAM-limited disposable x86_64 Linux VM with /proc, CPython 3.13 and [Deno 2.9.7](https://github.com/denoland/deno/releases/tag/v2.9.7) on PATH. Prepare the dependencies before disconnecting the network. Only use the supplied reviewed fixtures. The repository root, PATH, engine files and output parent must be trusted. Read [SECURITY.md](SECURITY.md) before running.

```sh
python3 -m venv .venv
. .venv/bin/activate
python -m pip install defusedxml==0.7.1
curl -fL https://registry.npmjs.org/@sightread/lilypond-wasm/-/lilypond-wasm-0.2.0.tgz -o wasm.tgz
python prepare.py wasm.tgz
```

Disconnect the VM network before running the tests.

```sh
TEST_ENGINE=1 python -m unittest -v
python render.py demo < cases/mediawiki.ly
```

Expected output includes `demo/page-1.svg`, `demo/score.midi` and `demo/manifest.json`. The Linux smoke test used an offline initramfs with the prepared assets, Python package and interpreter already staged. The comparative corpus runs below were performed on Windows.


## Windows setup

Use a disposable Windows x64 environment. Obtain dependencies in a separate preparation step, then disconnect external networking. The archive excludes the compiler, native applications, MediaWiki checkout, caches and database. Use trusted paths, preserve exact fixture bytes and line endings. New output directories must have a writable existing parent. Commands below use cmd.exe from the extracted score-lab directory. Install Python 3.13, [Deno](https://github.com/denoland/deno/releases/tag/v2.9.7) 2.9.7 on PATH and Microsoft Edge for optional browser checks.

```bat
python -m venv env
call env\Scripts\activate.bat
python -m pip install -r requirements.txt
curl.exe -fL "https://registry.npmjs.org/@sightread/lilypond-wasm/-/lilypond-wasm-0.2.0.tgz" -o wasm.tgz
python prepare.py wasm.tgz
```

`prepare.py` checks the embedded SHA-512 before extracting five named files and making the loader import static. Review [upstream](https://github.com/sightread/lilypond-wasm/tree/c6f21637ef7e9b75f5ab64a06f2762311f564f46) and the package licenses before redistribution. No npm install scripts run. Core rendering uses only pywin32 and defusedxml in addition to Deno. Full requirements include comparison tools. Tested Pillow 10.4.0, use a maintained release. The assembled engine directory must stay under operator control.

### Run without network

```bat
set TEST_ENGINE=1
python -m unittest -v
python render.py demo < cases\johnny.ly
python render.py error-demo < cases\invalid.ly
```

The final command intentionally returns 2 without publishing. Exit 0 means success, 3 means a worker rejection and 4 covers invalid input, validation, environment or storage failure. Input is a complete LilyPond document. Add a MIDI block if playback is wanted. `demo` contains two SVGs, score.midi and a manifest. Never display raw diagnostics as HTML. [Security notes](SECURITY.md) describe restrictions.

### Compare fixed examples

Use [LilyPond 2.24.4](https://lilypond.org/download/binaries/mingw/) for the native reference. Set LY to the installed executable. Check the cases manually before running any native compiler. Only the reviewed source hashes in `trusted.json` are accepted by the native runner. Do not replace them with unreviewed content.

```bat
set "LY=C:\lilypond-2.24.4\bin\lilypond.exe"
python measure.py runs
python native.py "%LY%" native
python compare.py runs native fresh
python tempo.py "%LY%" tempo
python browser.py browser.json
python declarative.py verovio.json
```

Inspect `runs` as private quarantine, `native/native.json`, `fresh/summary.json` and `tempo/tempo.json`. The invalid fixture and Euphonium worker failure are expected for this build. Preserve the supplied `results` as the reference. Use a clean directory for subsequent runs. Browser measurements use Playwright routes fulfilled locally. Run `visual.py` after the optional wiki procedure. The supplied ABC output is already converted. To repeat the conversion of this known example only, run the bundled Python with `bin\abc2ly.py -s -o converted.ly cases\task.abc`, then `php core\extensions\Score\scripts\removeTagline.php converted.ly`.

### Audio smoke test

Used [FluidSynth 2.6.4](https://github.com/FluidSynth/fluidsynth/releases/tag/v2.6.4), [TimGM6mb 1.3-5](https://deb.debian.org/debian/pool/main/t/timgm6mb-soundfont/timgm6mb-soundfont_1.3-5_all.deb) and FFmpeg with libmp3lame. The local preview used the validated full-score MIDI. The bank and encoder invocation differ from the default production script. No in-wiki audio player or override was exercised.

```bat
fluidsynth.exe -ni -T wav -F johnny.wav -r 44100 TimGM6mb.sf2 results\johnny\score.midi
php core\extensions\Score\scripts\getWavDuration.php johnny.wav
ffmpeg.exe -v error -i johnny.wav -codec:a libmp3lame johnny.mp3
ffprobe.exe -v error -show_entries format=duration,size johnny.mp3
```

Score reported 118.340544 s. The MP3 measured 118.340499 s and 1,894,443 bytes. This verifies conversion and duration only.

See [MATCHED.md](MATCHED.md) for the additional native 2.26 run.

## Source pins

Clone the following [Gerrit](https://gerrit.wikimedia.org/r/) projects and check out the indicated commits. Use `git clone https://gerrit.wikimedia.org/r/PROJECT TARGET` and `git -C TARGET checkout --detach SHA`. A shallow checkout may need a fetch of the chosen revision.

|Project|Target|SHA|
|---|---|---|
|mediawiki/core|core|dbfa8e080435822152dc44d0987a26d93775a4cc|
|mediawiki/vendor|core/vendor|f31563b4aa6a911f9f73f467a188ca0b6ec1254a|
|mediawiki/extensions/Score|core/extensions/Score|cc8946e38755694dc2ec83e3ff4e46c946c1e96a|
|mediawiki/libs/Shellbox|Shellbox|04dda1aa780f6c97dd343c0d80eccd1dbbde2519|

The separate Shellbox checkout was for source review. The PHP experiment used core/vendor. Lab software and changes to Score use GPL-3.0-or-later (see COPYING). Original upstream terms apply to examples, soundfont and other assets. See [attribution](COMPATIBILITY.md).
