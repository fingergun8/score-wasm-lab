# Compatibility report

Native LilyPond 2.24.4 versus [sightread 0.2.0](https://github.com/sightread/lilypond-wasm) with LilyPond 2.26.0. Both use SVG backend without point-and-click. This controls some differences but changes engine version and environment together. Score's Cairo output needs a separate comparison. The sample is purposive, too small to estimate site-wide compatibility.

| Input | Native | WASM | Musical evidence |
|---|---|---|---|
|Johnny full|2 pages|2 pages|1,398 attacks on both, same compared events|
|Verse and chorus, separate raw tags|1 each|1 each|Layout only by design|
|MediaWiki and Wikisource examples|1 each|1 each|4 attacks each, compared events match|
|ABC converted offline|1|1|4 attacks, compared events match|
|C major, Dorian mode, Major scale, Ode to Joy, Time signature|1 each|1 each|0, 8, 8, 62, 3 attacks respectively. All align. Default tempo differs|
|Euphonium range|1|Worker failed|HarfBuzz hb_buffer_add_utf8 assertion in Deno, RuntimeError in Edge. Native 2.26 also rejects this source. See [the follow-up](MATCHED.md). No artifact accepted|
|Deliberate syntax error|exit 1|exit 1|No publication|

11 of 12 valid fixtures produced admitted pages. All nine paired MIDI outputs had equal note-on multisets by track, fractional beat and pitch. `compare.py` also compares timed events including velocities, releases, tempo and programs, excluding text, instrument and track names. Equal events do not require identical file bytes. C major shows clefs and skips, so silence is expected.

## Two actionable differences

* Score's injected `tempoWholesPerMinute = #(ly:make-moment 100 4)` generated a type warning under the tested 2.26 build. The property expected a positive exact rational. Default MIDI changed from 600,000 to 1,000,000 microseconds per quarter. [tempo.patch](tempo.patch) sets `\tempo 4 = 100` only when adding a MIDI block. [Six comparisons](results/tempo.json) preserved the native baseline and matched the patched WASM event projection. The sixth adds an explicit 90 → 72 change. A separate PHP test checks that an existing MIDI block is untouched. [Native 2.26 follow-up](MATCHED.md) reproduced this without WASM.
* The complete book starts at printed page 2. Both engines returned suffixes 2 and 3. The lab orders contiguous suffixes and maps them to page-1 and page-2, preserving printed numbering. Score currently looks for a single SVG or a sequence starting at 1. The cache fixture uses normalized names. Neither patch changes Score's collection loop.

## Johnny’s in Town

`cases/johnny.ly` is byte-identical to the source in `johnnys-in-town-1919.zip`. Source SHA-256 `f517f1e14f093e2e04b4296c953bbe2405d78658dc3d4443517a18e9b974c863`. The [1919 facsimile](https://archive.org/details/johnnysintown00meye) identifies the edition. This test compares the supplied transcription across engines. It does not establish the editorial accuracy of that transcription.

The book exercises voice, two lyric lines, both piano hands, simultaneous voices, ties, grace notes, dynamics, accents, repeats, alternatives, manual breaks and custom paper settings. 70 written measures and 104 in playback. The source uses `\magnifyMusic 0.8` in measures 18, 20, 38, 40, 54 and 56. In bar 38 the small upper chords keep measured sixteenths and eighths. The scale factor is an editorial approximation. Grace notes are separate in 18 and 20.

Visual inspection of both page pairs found five systems per page with visible differences in spacing, lyric placement and beams. Text spans match as multisets (124 and 112), with changed order. Both have 844 and 843 paths and matching view boxes. Geometry differs. At 1260 × 1782 with the same Edge rasterizer, 17.277% and 12.316% of pixels differed by more than 32 gray levels. Small positional changes affect many pixels. These percentages cannot measure note errors. The comparison gives no guarantee for every articulation or syllable.

[Native 1](results/native-1.png) · [WASM 1](results/wasm-1.png) · [Native 2](results/native-2.png) · [WASM 2](results/wasm-2.png) · [MIDI](results/johnny/score.midi) · [MP3](results/johnny-preview.mp3)

## Sources and reuse

Wikipedia contributors, first score excerpts retrieved 2026-12-13, wrapped locally using the Score convention with version fixed to 2.24.4. Attribution and histories via [C major](https://en.wikipedia.org/wiki/C_major), [Dorian mode](https://en.wikipedia.org/wiki/Dorian_mode), [Major scale](https://en.wikipedia.org/wiki/Major_scale), [Ode to Joy](https://en.wikipedia.org/wiki/Ode_to_Joy), [Time signature](https://en.wikipedia.org/wiki/Time_signature). The logged local hashes pin the sample. Revision IDs were not captured for these five extracts. [Euphonium](https://en.wikipedia.org/w/index.php?title=Euphonium&oldid=1388048250) comes via Score's example01 test fixture. Additional short examples adapted from [Extension:Score](https://www.mediawiki.org/wiki/Extension:Score), [Help:Sheet music](https://en.wikisource.org/wiki/Help:Sheet_music) and [T448212](https://phabricator.wikimedia.org/T448212). Retain [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) attribution for wiki adaptations and applicable upstream terms. See the [license inventory](LICENSES.md) for the scope of each license.

Expand via versioned public dumps and the proposed ListScores inventory. Deduplicate by code plus effective options. Stratify by project, revision, raw and wrapped usage, ABC, Scheme, audio, language, transclusion, multiple books and unusual fonts. Review and isolate any additional material before execution. Compare matched native/WASM versions, visual outliers and playback with human engravers.
