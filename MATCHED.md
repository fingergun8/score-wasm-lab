# Controlling for the LilyPond version

13 December 2026 · Windows x64 · native GNU LilyPond 2.26.0 (Guile 3.0) versus the 2.26.0 sightread build. Same fixed sources and SVG backend. [Native times](results/native226.json) · [Comparison](results/matched.json) · [Wrapper A/B](results/tempo226.json).

| Observation | Native 2.24.4 | Native 2.26.0 | WASM 2.26.0 |
|---|---:|---:|---:|
|Short example, wall seconds|4.044|3.677|6.071, 6.461|
|Johnny, wall seconds|39.520|33.590|51.927, 51.112|
|Johnny, pages / attacks|2 / 1,398|2 / 1,398|2 / 1,398|
|Euphonium|Success|Syntax error|Worker failure|
|Five injected MIDI defaults, BPM|100|60|60|
|Same five after tempo patch, BPM|100|100|100|
|Explicit tempo changes, BPM|90 → 72|90 → 72|90 → 72|

The same captured WASM outputs were compared to both native versions. These are cold observations from small samples, with uncontrolled background load. Windows sandboxed native runs could report unavailable Fontconfig cache directories. Differences in fonts, build and runtime remain. No production throughput estimate follows.

* All nine matched MIDI pairs agree as multisets of timed events excluding text and names. Eight pairs are byte-identical. For Johnny, all 2,808 compared events including track, time, event attributes and multiplicity match. Some simultaneous events have a different serialization order. No claim about every player's handling of this order is implied. Both pages retain their text multiset, dimensions and path counts. The pixel comparison in COMPATIBILITY.md uses the older baseline.
* Both 2.26 builds rejected the Moment-valued default with a type warning. The tempo regression is reproducible without WASM. In tempo226.json, `new_matches` compares patched WASM against the **old** native default. False is expected on the five affected examples. `new_matches_corresponding_native` compares patched WASM to patched native, which passes in all six cases.
* Native 2.26 reports an unknown `\text` command at line 16 of the unchanged Euphonium fixture. The worker terminates abnormally on this fixture. Syntax incompatibility and failure reporting need separate investigation. The evidence does not establish why the runtime aborts.

## Reproduce

Get the [official Mingw release](https://gitlab.com/lilypond/lilypond/-/releases/v2.26.0). Observed ZIP SHA-256 `14ddddc233b469ef60d4ffc1c7f35520f15ac6b58e38cab458c60bdcc3af650c`. Use the same isolated setup as README, preserving the existing WASM runs.

```bat
set "LY226=C:\lilypond-2.26.0\bin\lilypond.exe"
python native.py "%LY226%" native226
python compare.py runs native226 fresh226
python tempo.py "%LY226%" tempo226
```

## Linux smoke test

The [seven tests](results/linux.txt) ran with Linux 6.12.115 x86_64 in a local QEMU TCG VM, 2 virtual CPUs, 2304 MiB RAM and no virtual NIC. The guest used CPython 3.13.18, defusedxml 0.7.1, glibc and Deno 2.9.7. The engine smoke test includes a deadline rejection, a syntax error and real generation of SVG and MIDI from mediawiki.ly. The other tests check output validation, publication, fixture and recorded artifact integrity. This is a portability check. No large-book timing or native LilyPond run is claimed for Linux.
