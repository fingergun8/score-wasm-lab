# Score restoration decision record · 13 December 2026

[Public incident T441579](https://phabricator.wikimedia.org/T441579) describes disabled rendering, retained source and mixed reports about old renders. [T447038](https://phabricator.wikimedia.org/T447038) asks for a comparison. No private issue, production configuration or live rendering was accessed. A cache hit on one wiki would give little information about availability elsewhere.

## Current implementation

Follow [Score](https://gerrit.wikimedia.org/r/plugins/gitiles/mediawiki/extensions/Score/+/cc8946e38755694dc2ec83e3ff4e46c946c1e96a/) at the pinned commit. The [extension documentation](https://www.mediawiki.org/wiki/Extension:Score) describes authoring. For file formats and audio follow the scripts at this revision.

1. `includes/Hooks.php` registers the parser hook. `Score::renderScore` takes tag content and options. Preserve raw attribute presence, note language (default nederlands), ABC, width, sound/vorbis and override semantics. Normal fragments receive version, language, score, paper and missing layout/MIDI directives. Raw input can include entire books and intentionally omit MIDI.
2. The FileBackend lookup uses a padded base-36 SHA-1 of serialized code, lang, note-language, raw, extension version and LilyPond version. It uses two directory shards, an eight-character file prefix and JSON size and duration metadata. Width is absent from this tuple. A miss can attempt generation subject to the execution switch. Current reads require MIDI even for some raw writes that omit it.
3. Boxed commands use group `score`, network denial and default Firejail seccomp settings. [Shellbox](https://gerrit.wikimedia.org/r/plugins/gitiles/mediawiki/libs/Shellbox/+/04dda1aa780f6c97dd343c0d80eccd1dbbde2519/) handles command assembly and local or remote execution, including staged input and requested return files. These source settings do not establish the deployed containment policy.
4. Route `score-lilypond` runs `scripts/generateSvgAndMidi.sh`. ABC goes through `abc2ly -s` and `removeTagline.php` first. LilyPond uses Cairo SVG, no paper-size-for-page and MIDI extension midi. PHP collects images, checks SVG via `assertSvgIsSafe` and XmlTypeCheck, stores source and selected artifacts. Single-page file.svg and a sequence from file-1.svg are expected.
5. `score-fluidsynth` runs `scripts/synth.sh` with a soundfont, 44.1 kHz WAV, PHP duration extraction and LAME MP3. Preserve reader controls and override resolution. Transcoding and ABC conversion remain independent native workloads even if engraving moves to WASM.

## Decision

Advance option 2 to a bounded Linux feasibility study alongside an SRE review of option 1. The [sightread port](https://github.com/sightread/lilypond-wasm) preserves familiar notation and allows an explicit guest capability boundary. Its high cold cost, one valid failing example and incomplete output profile block a deployment recommendation. See [measurements](BENCHMARKS.md). Old-version native fallback on a failed job would undermine the choice of boundary.

### Proposed service path

* Keep tag handling in PHP. On a miss, coalesce work by an immutable key. Put a bounded job on a separate queue outside synchronous parse, with cancellation, per-wiki limits, revision-aware purge and short negative caching. Return a localized pending message with accessible source and retry state. Avoid reader-triggered job storms. Private previews stay private.
* A dedicated controller would submit one fixed worker image per request through a new isolated route. Input consists of bytes and a closed option schema. Resolve approved includes from a pinned read-only virtual distribution only. Apply equivalent isolation to ABC before wrapping. No production credential in the worker.
* Return length-limited pages and optional MIDI through a broker. Require MIDI wherever Score needs it. Normalize contiguous page numbers independently of printed page numbers. Validate in another limited process. Pre-render PNG as a conservative display option until an SVG profile passes review. Synthesize audio from admitted MIDI in a separate sandbox.
* Key new entries on length-delimited canonical source, visibility scope, all effective options including width, wrapper version, converter, engine, backend, assets, fonts and validation profile. Derive audio keys from MIDI digest, synth, soundfont and encoder. Verify digests, sign the manifest at the trusted broker, write immutable blobs first and conditionally commit the manifest last. Support quarantine, deletion, expiry, audit and rollback by namespace. Keep legacy entries separate under existing policy.
* Pilot on an offline corpus with no publication. Ask editors to compare previews before an opt-in trial. Track rejected features, p95 latency, memory, queue depth and mismatches by engine. Gate expansion on Security, SRE, release engineering, licensing and community decisions. Rollback stops submissions and preserves approved prior artifacts and source.

### Other routes

[Editor-side T448210](https://phabricator.wikimedia.org/T448210) could provide an optional preview on an isolated origin with a disposable worker. Never accept an editor's claim that an SVG corresponds to the source. A client-computed digest proves no such thing. Require independent authoritative rendering or a separately moderated upload workflow. Include VisualEditor, wikitext preview, mobile, API, template expansion, bots, transclusion and non-JS readers.

[Declarative T448212](https://phabricator.wikimedia.org/T448212) could add opt-in MEI or MusicXML plus Verovio. Preserve LilyPond sources, version the schema, disable external resources and budget manual review for Scheme, lyrics, page breaks and overrides. The ticket's approximately 12,300 snippets are a planning input. No automated conversion rate was measured. An off-production service needs explicit infrastructure and privacy approval under [production/cloud guidance](https://wikitech.wikimedia.org/wiki/Wikimedia_Cloud_Services_team/EnhancementProposals/Production_Cloud_services_relationship). Moving the job alone leaves the output boundary unchanged.

## Gerrit overlap

[Open changes](https://gerrit.wikimedia.org/r/q/project:mediawiki/extensions/Score+status:open) returned nine subjects. [Snapshot](results/gerrit.json) includes revision IDs. 1382696 concerns Scheme restrictions, 1385644 hook cleanup, 1313973 inline rendering, 1382248 and 1380059 cleanup, 1379125 inventory, 1248423 save validation, 524004 audio removal and 511146 refactoring. Coordinate with the inventory and Scheme proposals before testing a wider corpus. Check audio and refactoring conflicts before rebasing. No matching WASM, tempo-default or missing-MIDI change was apparent from the subjects. This was a public index check, not a line-by-line review of pending diffs.
