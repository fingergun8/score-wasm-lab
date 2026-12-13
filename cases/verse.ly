
\version "2.22.0"
\header { tagline = ##f }
#(set-global-staff-size 15.6)
\paper { print-page-number = ##f top-margin = 8\mm bottom-margin = 8\mm line-width = 185\mm }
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
