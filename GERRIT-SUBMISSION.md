# Review and local wiki test

Two independent experiments against Score cc8946e. [tempo.patch](tempo.patch) changes only the generated MIDI default. [cache.patch](cache.patch) records the writer's MIDI decision and accepts an explicit JSON false only when the current request allows omission. Unmarked legacy entries still miss. Neither change calls WASM, adds a configuration switch or changes the execution guard. Review separately. The tempo change is the smaller first proposal.

## Disposable SQLite fixture

Follow the [README](README.md) including the `runs`, `native` and `fresh` steps. Use cmd.exe with PHP CLI 8.4.28, SQLite, mbstring, intl, fileinfo and required MediaWiki extensions. Start with the pinned, unmodified repositories in the specified layout. Set LAB_PASS to a random disposable local credential. Do not run these commands in an existing installation. No HTTP listener is required.

```bat
mkdir db
php core\maintenance\run.php install --dbtype sqlite --dbpath "%CD%\db" --dbname lab --server http://127.0.0.1:18919 --scriptpath "" --pass "%LAB_PASS%" ScoreLab LabAdmin
```

Append these lines inside `core/LocalSettings.php` before any parser invocation.

```php
wfLoadExtension( 'Score' );
$wgScoreDisableExec = true;
$wgScoreLilyPondFakeVersion = '2.26.0-local-wasm-v1';
$wgScoreOfferSourceDownload = false;
$wgEnableUploads = false;
$wgJobRunRate = 0;
```

The fake version isolates fixture keys. The seeder uses LF and stripped source for the parser key. The original render inputs may differ in boundary whitespace. It directly constructs synthetic metadata and is only for this disposable test. Never treat it as a trusted cache importer. Run the following in the lab directory with no existing lilypond cache. Preserve LF in the generated wikitext.

```bat
set "S=core\extensions\Score"
python wiki_fixture.py runs staged
python wiki_fixture.py runs oldstage --legacy
xcopy staged core\images\lilypond\ /E /I /Y
php core\maintenance\run.php parse fixture.wiki > before.html
git -C "%S%" apply --check "%CD%\cache.patch" "%CD%\tempo.patch"
git -C "%S%" apply "%CD%\cache.patch" "%CD%\tempo.patch"
git -C "%S%" diff --check
php -l core\extensions\Score\includes\Score.php
pushd core
php ..\check_score.php
popd
xcopy oldstage core\images\lilypond\ /E /I /Y
php core\maintenance\run.php parse fixture.wiki > legacy.html
xcopy staged core\images\lilypond\ /E /I /Y
php core\maintenance\run.php parse fixture.wiki > after.html
php core\maintenance\run.php parse negative.wiki > negative.html
php core\maintenance\run.php edit --user LabAdmin --createonly ScoreLab < fixture.wiki
php core\maintenance\run.php getText ScoreLab > stored.wiki
php core\maintenance\run.php parse --title ScoreLab stored.wiki > stored.html
python wiki_check.py .
python visual.py . fresh
```

[Captured counts](results/wiki.json) for four raw blocks including two layout-only excerpts and the two-page book follow.

|Run|Rendered blocks|Images|Disabled messages|
|---|---:|---:|---:|
|Original reader|2|3|2|
|Patched reader, old metadata|2|3|2|
|Patched reader, marked entries|4|5|0|
|Uncached inputs and sound requiring absent MIDI|0|0|3|
|Stored revision reloaded and parsed|4|5|0|

Edge decoded five 794 × 1123 images from the stored parser output via intercepted local routes. The PHP smoke test checked eight raw/sound/override combinations and two wrapper cases. Full PHPUnit, PHPCS, Phan, real cache writes through Shellbox, live HTTP, Parsoid and VisualEditor remain untested. A syntax check and fixture read do not establish correctness of the complete writer path.

## Before proposing changes

1. Refresh [open reviews](https://gerrit.wikimedia.org/r/q/project:mediawiki/extensions/Score+status:open) and coordinate scope on [T447038](https://phabricator.wikimedia.org/T447038). Ask whether maintainers prefer separate tasks. Recheck the [2.26 comparison](MATCHED.md) and supported older versions.
2. Use a clean branch from current master per diff. Apply only one patch, inspect `git diff` and `git diff --check`. Use MediaWiki PHP conventions and the [Gerrit setup guide](https://www.mediawiki.org/wiki/Gerrit/Tutorial) for Change-Id and SSH.
3. Port the relevant checks into MediaWiki PHPUnit tests without a Wikibase dependency. For cache changes exercise the actual writer and reader with a test backend, old metadata, partial files, changed audio options and override paths. Review stale MIDI handling and metadata migration. For tempo check custom blocks, raw input, custom tempo changes and expected default. Run extension Composer tests, MediaWiki integration tests and static analysis in the development checkout.
4. Document limitations, link the reproduction and include a Bug trailer only after task scope is agreed. Stage only the relevant source and tests. Do not include generated media, private settings or the lab database. After explicit authorization, use `git review -R` on the reviewed branch and check CI. Keep the restoration proposal separate from both small changes.

Neither patch has been submitted to Gerrit.
