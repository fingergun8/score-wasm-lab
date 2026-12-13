\version "2.24.0"
% Leo Feist, Inc., plate 4142-2. Measure numbers in comments count both endings.
% Scan 2. Piano introduction, vamp and two lyric lines.
\header {
  title = "Johnny’s In Town"
  poet = "Words by JACK YELLEN"
  composer = "Music by GEO. W. MEYER & ABE OLMAN"
  tagline = ##f
}
#(set-global-staff-size 15.6)
\paper {
  #(set-paper-size "a4")
  top-margin = 10\mm
  bottom-margin = 10\mm
  left-margin = 13\mm
  right-margin = 13\mm
  first-page-number = 2
  print-first-page-number = ##t
  ragged-last-bottom = ##f
  system-system-spacing.basic-distance = #16
  oddFooterMarkup = \markup \fill-line { "4142-2" }
  evenFooterMarkup = \oddFooterMarkup
}
\score {
<<
\new PianoStaff \with { instrumentName = "PIANO" } <<
\new Staff {
\clef treble \key bes \major \time 2/4
  \tempo "Allegretto Moderato" <g' ees''>8\f[ <f' d''>8 <f' g'>8 <g' ees''>8]~ | % 1
  <f' g' ees''>8[ <f' d''>8 <f' b'>8 <f' g'>8] | % 2
  e'8[ <e' g'>8 <e' bes'>8 <e' bes' d''>8]~ | % 3
  <e' bes' d''>8 <e'! bes' c''>4 <e' bes' d''>8 | % 4
  <a' ees'' f''>4^> <gis' d'' f''>4^> | % 5
  <g'! a' ees''>8[ <f' a' d''>8] <ees' a' c''>4 | % 6
  <d' f' bes'>8[ g'16( e'16] f'8)[ <f' d''>8] | % 7
  <d' bes'>8 r8 <bes' d'' bes''>8-^ r8 | % 8
\bar "||"
}
\new Staff {
\clef bass \key bes \major \time 2/4
  <b, b>8[ r8 <g, g>8 r8] | % 1
  <b, b>8[ r8 <g, g>8 r8] | % 2
  <g, g>8[ r8 <c, c>8 r8] | % 3
  <g, g>4 <ges,! ges!>4 | % 4
  <f, f>4^> <b, b>4^> | % 5
  <c c'>8 r8 <f, f>8 r8 | % 6
  <bes, bes>8[ g16( e16] f8)[ f8] | % 7
  bes,8 r8 <bes,, bes,>8^^ r8 | % 8
\bar "||"
}
>>
>>
\layout {
  ragged-right = ##f
  indent = 18\mm
  \context { \Score \omit BarNumber }
  \context { \Lyrics \override LyricText.font-size = #0.2 \override LyricSpace.minimum-distance = #0.9 }
}
}
\score {
<<
\new Staff \with { midiInstrument = "clarinet" } <<
  \new Voice = "song" {
\once \omit Staff.TimeSignature \clef treble \key bes \major \time 2/4
\autoBeamOff
\bar ".|:" \repeat volta 2 {
  R2 | % 9
  R2 | % 10
  R2 | % 11
  R2 | % 12
}
  bes'8^"VOICE" bes'8 bes'8 bes'8~ | % 13
  bes'8 c''4 a'8 | % 14
  g'8 g'8 g'8 g'8~ | \break % 15
  g'8 a'4 f'8 | % 16
  d'8 ees'8 e'8 f'8~ | % 17
  f'2 | % 18
  d'8 ees'8 e'8 f'8~ | % 19
  f'2 | % 20
  bes'8 bes'8 bes'8 bes'8~ | % 21
  bes'8 c''4 a'8 | \break % 22
  g'8 g'8 g'8 g'8~ | % 23
  g'8 a'4 bes'8 | % 24
  c''8 b'8 c''8 bes'!8~ | % 25
  bes'8 a'8 g'4 | % 26
  f'2~ | % 27
  f'4. r8 | % 28
  c''8 b'8 c''8 g'8~ | \break % 29
  g'8 a'4 c''8 | % 30
  bes'2~ | % 31
  bes'4. r8 | % 32
  a'8 g'8 fis'8 g'8~ | % 33
  g'8 a'4 bes'8 | % 34
  c''2~ | % 35
  c''4. r8 | % 36
\bar "||"
  }
  \new Lyrics \lyricsto "song" { "Down" "in" "our" "al" -- "ley," "Each" "Su" -- "sie" "and" "Sal" -- 
   "ly," "Is" "roll" -- "ing" "her" "eyes," __ "Up" "to" "the" "skies," __ "Look" "ing" "so" "spoon" -- "ey," "I" 
   "thought" "they" "were" "loon" -- "ey," "’Till" "one" "of" "the" "girls" __ "put" "me" "wise," __ "Their" "lit" -- "tle" "se" -- 
   "cret" "is" "out," __ "Here’s" "what" "the" "fuss" __ "is" "a" -- "bout." __ 
   }
  \new Lyrics \lyricsto "song" { "Sweet" "lit" -- "tle" "cu" -- "ties" "and" "tall" "state" -- "ly" "beau" -- 
   "ties," "They" "all" "love" "him" "so;" __ "Why," "I" "don’t" "know." __ "They" "look" "so" "cheer" -- "ful," "And" 
   "I" "get" "an" "ear" -- "ful" "A" -- "bout" "him" "wher" -- "ev" -- "er" "I" "go." __ "And" "ev" -- "’ry" "girl" -- 
   "ie" "I" "see" __ "Just" "loves" "to" "whis" -- "per" "to" "me:" __ 
   }
>>
\new PianoStaff <<
\new Staff {
\once \omit Staff.TimeSignature \clef treble \key bes \major \time 2/4
\bar ".|:" \repeat volta 2 {
  <d' f' bes'>8\p^\markup \italic "Till ready"[ <d' f' bes'>8 <d' f' bes'>8 <d' f' bes'>8]~ | % 9
  <d' f' bes'>8 <d' f' c''>4 <d' f' a'>8 | % 10
  <e' g'>8[ <e' d''>8 <e' g'>8 <ees'! c''>8]~ | % 11
  <ees' c''>2 | % 12
}
  <d' f' bes'>8\p[ <d' f' bes'>8 <d' f' bes'>8 <d' f' bes'>8]~ | % 13
  <d' f' bes'>8 <d' f' c''>4 <d' f' a'>8 | % 14
  <d' g'>8[ <d' g'>8 <d' g'>8 <d' g'>8]~ | % 15
  <d' g'>8 <cis' a'>4 <cis' f'>8 | % 16
  << { <bes d'>8[ <c' ees'>8 <cis' e'>8 <d' f'>8]~ | % 17
  <d' f'>2 } \\ { s2 \override Rest.staff-position = #7 \stemUp \magnifyMusic 0.8 { r8 \acciaccatura e''8 f''8[ \acciaccatura e''8 f''8 \acciaccatura e''8 f''8] } } >> | % 18
  << { <bes d'>8[ <c' ees'>8 <cis' e'>8 <d' f'>8]~ | % 19
  <d' f'>2 } \\ { s2 \override Rest.staff-position = #7 \stemUp \magnifyMusic 0.8 { r8 \acciaccatura e''8 f''8[ \acciaccatura e''8 f''8 \acciaccatura e''8 f''8] } } >> | % 20
  <d' f' bes'>8[ <d' f' bes'>8 <d' f' bes'>8 <d' f' bes'>8]~ | % 21
  <d' f' bes'>8 <d' f' c''>4 <d' f' a'>8 | % 22
  <d' g'>8[ <d' g'>8 <d' g'>8 <d' g'>8]~ | % 23
  <d' g'>8 <f' a'>4 <g' bes'>8 | % 24
  <c' a' c''>8[ <b gis' b'>8 <c' a' c''>8 <d' e' bes'!>8]~ | % 25
  <d' e' bes'>8[ <c' e'! a'>8] <bes e' g'>4 | % 26
  << { f'2~ } \\ { <a c'>8[ a8 bes8 b8] } >> | % 27
  << { f'8[ <ees' g'>8 <ees' a'>8 <ees' bes'>8] } \\ { c'8 s4. } >> | % 28
  <c' g' c''>8[ <b g' b'>8 <c' g' b'>8 <c' g'>8]~ | % 29
  <c' g'>8 <c' f' a'>4 <c' a' c''>8 | % 30
  << { bes'2~ } \\ { r8 <bes g'>16[ <bes g'>16] <bes g'>8[ <bes f'>8] } >> | % 31
  << { bes'2 } \\ { r8 <bes g'>16[ <bes g'>16] <bes g'>8[ <bes f'>8] } >> | % 32
  <c' e' a'>8[ <bes e' g'>8 <a e' fis'>8 <bes e' g'>8]~ | % 33
  <bes e' g'>8 <c' e'! a'>4 <d' e' bes'>8 | % 34
  << { c''2~ } \\ { <ees'! a'>4 <ees' f'>4 } >> | % 35
  << { c''2 } \\ { <ees' g'>4 <ees' a'>4 } >> | % 36
\bar "||"
}
\new Staff {
\once \omit Staff.TimeSignature \clef bass \key bes \major \time 2/4
\bar ".|:" \repeat volta 2 {
  <bes, bes>8[ r8 <f, f>8 r8] | % 9
  <bes, bes>8[ r8 <f, f>8 r8] | % 10
  <c, c>2 | % 11
  <f, f>8[ <fis, fis>8 <g, g>8 <a, a>8] | % 12
}
  <bes, f>8[ r8 <f, f>8 r8] | % 13
  <bes, f>8[ r8 <f, f>8 r8] | % 14
  <bes, f>8[ r8 <f, f>8 r8] | % 15
  <bes, f>8[ r8 <f, f>8 r8] | % 16
  <bes, f>8[ r8 <f, f>8 r8] | % 17
  <bes, bes>8[ <f, f>8 <g, g>8 <a, a>8] | % 18
  <bes, f>8[ r8 <f, f>8 r8] | % 19
  <bes, bes>8[ <f, f>8 <g, g>8 <a, a>8] | % 20
  <bes, f>8[ r8 <f, f>8 r8] | % 21
  <bes, f>8[ r8 <f, f>8 r8] | % 22
  <bes, f>8[ r8 <f, f>8 r8] | % 23
  <bes,, bes,>4 <des,! des!>4 | % 24
  <c, c>4 <fis, fis>4 | % 25
  <g, g>8[ r8 <c, c>8 r8] | % 26
  << { c8[ c8 des!8 d8] } \\ { f,2~ } >> | % 27
  << { ees8 r8 <f, f>4 } \\ { f,8 s4. } >> | % 28
  <e, e>2 | % 29
  <ees,! ees!>2 | % 30
  <d, d>2 | % 31
  <des,! des!>2 | % 32
  <c, c>8[ r8 <c, c>8 r8] | % 33
  <g, g>8[ r8 <c, c>8 r8] | % 34
  <f, f>4 <a, a>4 | % 35
  <g, g>4 <f, f>4 | % 36
\bar "||"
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
\markup \vspace #0.7
\markup \fill-line {
  \box \center-column { \small "This composition may also" \small "be had for your talking" \small "Machine or Player Piano" }
  \center-column { \small "Copyright MCMXIX by LEO. FEIST, Inc. Feist Building, New York"
    \small \italic "International Copyright Secured and Reserved"
    \small "London – Herman Darewski Music Pub. Co." }
  \box \center-column { \small "Also Published for" \small "Male or Mixed Voices 15¢" \small "Band or Orchestra 25¢" }
}
\pageBreak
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
% Playback only. Two passes of the vamp. The print gives no metronome value.
\score {
\unfoldRepeats <<
\new Staff \with { midiInstrument = "clarinet" } {
s2*8
\clef treble \key bes \major \time 2/4
\autoBeamOff
\bar ".|:" \repeat volta 2 {
  R2 | % 9
  R2 | % 10
  R2 | % 11
  R2 | % 12
}
  bes'8^"VOICE" bes'8 bes'8 bes'8~ | % 13
  bes'8 c''4 a'8 | % 14
  g'8 g'8 g'8 g'8~ | \break % 15
  g'8 a'4 f'8 | % 16
  d'8 ees'8 e'8 f'8~ | % 17
  f'2 | % 18
  d'8 ees'8 e'8 f'8~ | % 19
  f'2 | % 20
  bes'8 bes'8 bes'8 bes'8~ | % 21
  bes'8 c''4 a'8 | \break % 22
  g'8 g'8 g'8 g'8~ | % 23
  g'8 a'4 bes'8 | % 24
  c''8 b'8 c''8 bes'!8~ | % 25
  bes'8 a'8 g'4 | % 26
  f'2~ | % 27
  f'4. r8 | % 28
  c''8 b'8 c''8 g'8~ | \break % 29
  g'8 a'4 c''8 | % 30
  bes'2~ | % 31
  bes'4. r8 | % 32
  a'8 g'8 fis'8 g'8~ | % 33
  g'8 a'4 bes'8 | % 34
  c''2~ | % 35
  c''4. r8 | \break % 36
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
\new Staff {
\clef treble \key bes \major \time 2/4
  \tempo "Allegretto Moderato" <g' ees''>8\f[ <f' d''>8 <f' g'>8 <g' ees''>8]~ | % 1
  <f' g' ees''>8[ <f' d''>8 <f' b'>8 <f' g'>8] | % 2
  e'8[ <e' g'>8 <e' bes'>8 <e' bes' d''>8]~ | % 3
  <e' bes' d''>8 <e'! bes' c''>4 <e' bes' d''>8 | % 4
  <a' ees'' f''>4^> <gis' d'' f''>4^> | % 5
  <g'! a' ees''>8[ <f' a' d''>8] <ees' a' c''>4 | % 6
  <d' f' bes'>8[ g'16( e'16] f'8)[ <f' d''>8] | % 7
  <d' bes'>8 r8 <bes' d'' bes''>8-^ r8 | % 8
\bar ".|:" \repeat volta 2 {
  <d' f' bes'>8\p^\markup \italic "Till ready"[ <d' f' bes'>8 <d' f' bes'>8 <d' f' bes'>8]~ | % 9
  <d' f' bes'>8 <d' f' c''>4 <d' f' a'>8 | % 10
  <e' g'>8[ <e' d''>8 <e' g'>8 <ees'! c''>8]~ | % 11
  <ees' c''>2 | % 12
}
  <d' f' bes'>8\p[ <d' f' bes'>8 <d' f' bes'>8 <d' f' bes'>8]~ | % 13
  <d' f' bes'>8 <d' f' c''>4 <d' f' a'>8 | % 14
  <d' g'>8[ <d' g'>8 <d' g'>8 <d' g'>8]~ | % 15
  <d' g'>8 <cis' a'>4 <cis' f'>8 | % 16
  << { <bes d'>8[ <c' ees'>8 <cis' e'>8 <d' f'>8]~ | % 17
  <d' f'>2 } \\ { s2 \override Rest.staff-position = #7 \stemUp \magnifyMusic 0.8 { r8 \acciaccatura e''8 f''8[ \acciaccatura e''8 f''8 \acciaccatura e''8 f''8] } } >> | % 18
  << { <bes d'>8[ <c' ees'>8 <cis' e'>8 <d' f'>8]~ | % 19
  <d' f'>2 } \\ { s2 \override Rest.staff-position = #7 \stemUp \magnifyMusic 0.8 { r8 \acciaccatura e''8 f''8[ \acciaccatura e''8 f''8 \acciaccatura e''8 f''8] } } >> | % 20
  <d' f' bes'>8[ <d' f' bes'>8 <d' f' bes'>8 <d' f' bes'>8]~ | % 21
  <d' f' bes'>8 <d' f' c''>4 <d' f' a'>8 | % 22
  <d' g'>8[ <d' g'>8 <d' g'>8 <d' g'>8]~ | % 23
  <d' g'>8 <f' a'>4 <g' bes'>8 | % 24
  <c' a' c''>8[ <b gis' b'>8 <c' a' c''>8 <d' e' bes'!>8]~ | % 25
  <d' e' bes'>8[ <c' e'! a'>8] <bes e' g'>4 | % 26
  << { f'2~ } \\ { <a c'>8[ a8 bes8 b8] } >> | % 27
  << { f'8[ <ees' g'>8 <ees' a'>8 <ees' bes'>8] } \\ { c'8 s4. } >> | % 28
  <c' g' c''>8[ <b g' b'>8 <c' g' b'>8 <c' g'>8]~ | % 29
  <c' g'>8 <c' f' a'>4 <c' a' c''>8 | % 30
  << { bes'2~ } \\ { r8 <bes g'>16[ <bes g'>16] <bes g'>8[ <bes f'>8] } >> | % 31
  << { bes'2 } \\ { r8 <bes g'>16[ <bes g'>16] <bes g'>8[ <bes f'>8] } >> | % 32
  <c' e' a'>8[ <bes e' g'>8 <a e' fis'>8 <bes e' g'>8]~ | % 33
  <bes e' g'>8 <c' e'! a'>4 <d' e' bes'>8 | % 34
  << { c''2~ } \\ { <ees'! a'>4 <ees' f'>4 } >> | % 35
  << { c''2 } \\ { <ees' g'>4 <ees' a'>4 } >> | % 36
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
  <b, b>8[ r8 <g, g>8 r8] | % 1
  <b, b>8[ r8 <g, g>8 r8] | % 2
  <g, g>8[ r8 <c, c>8 r8] | % 3
  <g, g>4 <ges,! ges!>4 | % 4
  <f, f>4^> <b, b>4^> | % 5
  <c c'>8 r8 <f, f>8 r8 | % 6
  <bes, bes>8[ g16( e16] f8)[ f8] | % 7
  bes,8 r8 <bes,, bes,>8^^ r8 | % 8
\bar ".|:" \repeat volta 2 {
  <bes, bes>8[ r8 <f, f>8 r8] | % 9
  <bes, bes>8[ r8 <f, f>8 r8] | % 10
  <c, c>2 | % 11
  <f, f>8[ <fis, fis>8 <g, g>8 <a, a>8] | % 12
}
  <bes, f>8[ r8 <f, f>8 r8] | % 13
  <bes, f>8[ r8 <f, f>8 r8] | % 14
  <bes, f>8[ r8 <f, f>8 r8] | % 15
  <bes, f>8[ r8 <f, f>8 r8] | % 16
  <bes, f>8[ r8 <f, f>8 r8] | % 17
  <bes, bes>8[ <f, f>8 <g, g>8 <a, a>8] | % 18
  <bes, f>8[ r8 <f, f>8 r8] | % 19
  <bes, bes>8[ <f, f>8 <g, g>8 <a, a>8] | % 20
  <bes, f>8[ r8 <f, f>8 r8] | % 21
  <bes, f>8[ r8 <f, f>8 r8] | % 22
  <bes, f>8[ r8 <f, f>8 r8] | % 23
  <bes,, bes,>4 <des,! des!>4 | % 24
  <c, c>4 <fis, fis>4 | % 25
  <g, g>8[ r8 <c, c>8 r8] | % 26
  << { c8[ c8 des!8 d8] } \\ { f,2~ } >> | % 27
  << { ees8 r8 <f, f>4 } \\ { f,8 s4. } >> | % 28
  <e, e>2 | % 29
  <ees,! ees!>2 | % 30
  <d, d>2 | % 31
  <des,! des!>2 | % 32
  <c, c>8[ r8 <c, c>8 r8] | % 33
  <g, g>8[ r8 <c, c>8 r8] | % 34
  <f, f>4 <a, a>4 | % 35
  <g, g>4 <f, f>4 | % 36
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
\midi { \tempo 4 = 108 }
}
