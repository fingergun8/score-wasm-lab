<?php
declare( strict_types = 1 );

// Standalone smoke test. Run from a disposable MediaWiki checkout with both patches.
use MediaWiki\Extension\Score\Score;
use Wikimedia\TestingAccessWrapper;

require 'vendor/autoload.php';
require 'extensions/Score/includes/Score.php';

$wgScoreLilyPondFakeVersion = '2.26.0';
$score = TestingAccessWrapper::newFromClass( Score::class );
foreach ( [ false, true ] as $raw ) {
	foreach ( [ false, true ] as $sound ) {
		foreach ( [ false, true ] as $override ) {
			$actual = $score->needsMidi( [
				'raw' => $raw,
				'generate_audio' => $sound,
				'override_midi' => $override,
			] );
			if ( $actual !== ( !$raw || ( $sound && !$override ) ) ) {
				throw new RuntimeException( 'MIDI requirement mismatch' );
			}
		}
	}
}
$source = $score->embedLilypondCode( '{ c4 d e f }', 'nederlands', '' );
if ( !str_contains( $source, '\\tempo 4 = 100' ) || str_contains( $source, 'make-moment' ) ) {
	throw new RuntimeException( 'Unexpected tempo default' );
}
$custom = '{ c4 } \midi { \tempo 4 = 89 }';
if ( str_contains( $score->embedLilypondCode( $custom, 'nederlands', '' ), '100' ) ) {
	throw new RuntimeException( 'Overwrote custom tempo' );
}
echo "8 MIDI policy combinations and 2 wrapper checks passed.\n";

