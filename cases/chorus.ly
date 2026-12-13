
\version "2.22.0"
\header { tagline = ##f }
#(set-global-staff-size 15.6)
\paper { print-page-number = ##f top-margin = 8\mm bottom-margin = 8\mm line-width = 185\mm }
\score {
<<
\new Staff \with { midiInstrument = "clarinet" } <<
  \new Voice = "song" {
\clef treble \key bes \major \time 2/4
\autoBeamOff
\bar ".|:" \repeat volta 2 {
  bes'8^"CHORUS" d'8 f'8 bes'8~ | % 37
  bes'2 | % 38
  c''8 e'8 g'8 c''8~ | % 39
  c''4. g'8 | % 40
  a'8 r8 g'8 f'8 | % 41
  a'8 r8 g'8 a'8 | \break % 42
  bes'8 d'8 ees'8 f'8~ | % 43
  f'2 | % 44
  bes'4 bes'4 | % 45
  a'4 g'4 | % 46
  ees''!8-> r8 a'8 g'8~ | % 47
  g'4. r8 | % 48
  a'4 a'4 | % 49
  g'4 f'4 | \break % 50
  r8 d''8 a'8 f'8 | % 51
  g'8 a'8 g'8 f'8 | % 52
  bes'8 d'8 f'8 bes'8~ | % 53
  bes'2 | % 54
  c''8 e'8 g'8 c''8~ | % 55
  c''4. g'8 | % 56
  a'4 g'8 f'8 | \break % 57
  a'8 a'8 bes'8 c''8 | % 58
  d''2~ | % 59
  d''4 cis''8 d''8 | % 60
  ees''8 d''8 g'8 ees''8~ | % 61
  ees''8 d''8 b'8 g'8 | % 62
  e'8 g'8 bes'8 d''8~ | % 63
  d''8 c''4 d''8 | \break % 64
  f''4 f''4 | % 65
  ees''8 d''8 c''4 | % 66
}
\alternative { {
  bes'2~ | % 67
  bes'4. r8 | % 68
} {
  bes'2~ | % 69
  bes'4. r8 | % 70
} }
\bar "|."
  }
  \new Lyrics \lyricsto "song" { "John" -- "ny’s" "in" "town," __ "John" -- "ny’s" "in" "town," __ "And" "oh," "dear" -- "ie," "oh," "dear" -- "ie," 
   "he’s" "been" "a" -- "roun’," __ "He" "knows" "French" "and" "ev" -- "’ry" -- "thing," "You" "should" "hear" "him" 
   "when" "he" "goes" "“Oo" -- "la" -- "la" -- "la!”" "I’m" "glad" "he’s" "here," __ "he’s" "such" "a" "dear," __ "And" "I" "have" -- "n’t" 
   "seen" "him" "in" "a" "year." __ "Oh," "just" "think" "of" "it" "Clar" -- "ice," "He" "spent" "two" "months" "in" "Pa" -- "ris" "And" 
   "oh!" "oh!" "John" -- "ny’s" "in" "town!" __ "town!" __ }
  \new Lyrics \lyricsto "song" { _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
   _ _ _ _ "Ev" -- "’ry" "time" "he" "looks" "at" "me," "He" "just" "makes" "me" 
   "feel" "so" "un" -- "nec" -- "es" -- "sa" -- "ry!" _ _ _ _ _ _ _ _ _ _ _ _ 
   _ _ _ _ _ "The" "French" "maid" "I’ve" "just" "hir" -- "ed," "She" "will" "have" "to" "be" "fir" -- "ed," "’Cause" 
   }
>>
\new PianoStaff <<
\new Staff {
\clef treble \key bes \major \time 2/4
\bar ".|:" \repeat volta 2 {
  << { <d' bes'>8\f[ d'8 <d' f'>8 bes'8]~  | % 37
  bes'2 } \\ { s4. \stemUp \once \omit Flag \once \override Stem.length = #4 d'8~ \stemDown d'8[ d'16 cis'16] d'8[ f'8] } \\ { s2 \override Rest.staff-position = #7 \magnifyMusic 0.8 { r8 <d'' f''>16[ <cis'' e''>16] <d'' f''>8[ <bes' d''>8] } } >> | % 38
  << { <e' bes' c''>8[ e'8 <e' g'>8 <e' bes' c''>8]~ | % 39
  <e' bes' c''>4. <e'! g'>8 } \\ { s2 \override Rest.staff-position = #7 \stemUp \magnifyMusic 0.8 { r8 <e'' g''>16[ <d'' fis''>16] <e'' g''>8[ <c'' e''>8] } } >> | % 40
  <ees'! a'>8^> r8 <ees' g'>8[ <ees' f'>8] | % 41
  <ees' a'>8^> r8 <ees' g'>8[ <ees' a'>8] | % 42
  <d' bes'>8[ <bes d'>8 <c' ees'>8 <d' f'>8]~ | % 43
  <d' f'>2 | % 44
  << { bes'4 bes'4 } \\ { r8 <d' f'>8[ r8 <d' f'>8] } >> | % 45
  <f' a'>4 <e' g'>4 | % 46
  <ees'! ees''!>8-> r8 <ees' a'>8[ <ees' g'>8]~ | % 47
  <ees' g'>8[ <d' b'>8 <ees' c''>8 <ees' bes'!>8] | % 48
  << { a'4 a'4 } \\ { r8 <ees' f'>8[ r8 <ees' f'>8] } >> | % 49
  << { g'4 f'4 } \\ { r8 <c' ees'>8[ r8 <c' ees'>8] } >> | % 50
  r8 <f' d''>8[ <d' a'>8 <d' f'>8] | % 51
  <ees' g'>8[ <ees' a'>8 <ees' g'>8 <ees' f'>8] | % 52
  << { <d' bes'>8[ d'8 <d' f'>8 bes'8]~  | % 53
  bes'2 } \\ { s4. \stemUp \once \omit Flag \once \override Stem.length = #4 d'8~ \stemDown d'8[ d'16 cis'16] d'8[ f'8] } \\ { s2 \override Rest.staff-position = #7 \magnifyMusic 0.8 { r8 <d'' f''>16[ <cis'' e''>16] <d'' f''>8[ <bes' d''>8] } } >> | % 54
  << { <e' bes' c''>8[ e'8 <e' g'>8 <e' bes' c''>8]~ | % 55
  <e' bes' c''>4. <e'! g'>8 } \\ { s2 \override Rest.staff-position = #7 \stemUp \magnifyMusic 0.8 { r8 <e'' g''>16[ <d'' fis''>16] <e'' g''>8[ <c'' e''>8] } } >> | % 56
  <ees'! a'>4 <ees' g'>8[ <ees' f'>8] | % 57
  <ees' a'>8[ <ees' a'>8 <g' bes'>8 <g' c''>8] | % 58
  << { d''2~ } \\ { fis'8[ <d' fis'>8 <e' g'>8 <eis' gis'>8] } >> | % 59
  << { d''4 <fis' cis''>8[ <fis' d''>8] } \\ { <fis' a'>4 s4 } >> | % 60
  <g' ees''>8[ <f'! d''>8 <f' g'>8 <g' ees''>8]~ | % 61
  <g' ees''>8[ <f' d''>8 <f' b'>8 <f' g'>8] | % 62
  e'8[ <e' g'>8 <e' bes'>8 <e' bes' d''>8]~ | % 63
  <e' bes' d''>8 <e'! bes' c''>4 <e' bes' d''>8 | % 64
  <a' ees'' f''>4^> <gis' d'' f''>4^> | % 65
  <g'! a' ees''>8[ <f' a' d''>8] <ees' a' c''>4 | % 66
}
\alternative { {
  <d' bes'>8[ g'16( e'16] f'8)[ e'8] | % 67
  f'8[ <c' ees'! fis'>8 <c' ees' g'>8 <c' ees' a'>8] | % 68
} {
  <d' f' bes'>8[ g'16( e'16] f'8)[ <f' d''>8] | % 69
  <d' bes'>8 r8 <bes' d'' bes''>8-^ r8 | % 70
} }
\bar "|."
}
\new Staff {
\clef bass \key bes \major \time 2/4
\bar ".|:" \repeat volta 2 {
  <bes, bes>8[ r8 <f, f>8 r8] | % 37
  <bes, bes>8 <bes, bes>4_> <aes,! aes!>8 | % 38
  <g, g>8[ r8 <c, c>8 r8] | % 39
  <g, g>8 <a, a>4-> <g, g>8 | % 40
  << { c8-> r8 bes8[ a8] } \\ { s4 f4 } >> | % 41
  << { c8-> r8 bes8[ c'8] } \\ { s4 f4 } >> | % 42
  <bes, bes>8[ r8 <f, f>8 r8] | % 43
  <bes, bes>8[ <a, a>8 <g, g>8 <f, f>8] | % 44
  <bes, bes>8[ r8 <f, f>8 r8] | % 45
  <d a>4 <des! bes>4 | % 46
  <c a>8->[ r8 <f, f>8 r8] | % 47
  <c a>8->[ r8 <f, f>8 r8] | % 48
  <c c'>8[ r8 <f, f>8 r8] | % 49
  <g, g>4 <a, a>4 | % 50
  <bes, bes>8[ r8 <f, f>8 r8] | % 51
  <c c'>8[ r8 <f, f>8 r8] | % 52
  <bes, bes>8[ r8 <f, f>8 r8] | % 53
  <bes, bes>8 <bes, bes>4_> <aes,! aes!>8 | % 54
  <g, g>8[ r8 <c, c>8 r8] | % 55
  <g, g>8 <a, a>4-> <g, g>8 | % 56
  <f, f>4 <c, c>4 | % 57
  <f, f>4 <ees, ees>4 | % 58
  << { d8[ a8 bes8 b8] } \\ { d,2~ } >> | % 59
  << { c'4 r4 } \\ { d,4 s4 } >> | % 60
  <b, b>8[ r8 <g, g>8 r8] | % 61
  <b, b>8[ r8 <g, g>8 r8] | % 62
  <g, g>8[ r8 <c, c>8 r8] | % 63
  <g, g>4 <ges,! ges!>4 | % 64
  <f, f>4^> <b, b>4^> | % 65
  <c c'>8 r8 <f, f>8 r8 | % 66
}
\alternative { {
  <bes, f>8[ g16( e16] f8)[ e8] | % 67
  f8[ <a, a>8 <g, g>8 <f, f>8] | % 68
} {
  <bes, bes>8[ f16( e16] f8)[ f8] | % 69
  bes,8 r8 <bes,, bes,>8 r8 | % 70
} }
\bar "|."
}
>>
>>
\layout {
  ragged-right = ##f
  indent = 0\mm
  \context { \Score \omit BarNumber }
  \context { \Lyrics \override LyricText.font-size = #0.2 \override LyricSpace.minimum-distance = #0.9 }
}
}
