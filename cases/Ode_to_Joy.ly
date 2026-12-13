\header {
    tagline = ##f
}
\version "2.24.4"
\language "nederlands"
\score {

\layout { line-width = #92 }
\relative c' { \key g \major
\set Staff.midiInstrument = #"acoustic guitar (nylon)"
b' b c d | d c b a | g g a b | b4. a8 a2 |
b4 b c d | d c b a | g g a b | a4. g8 g2 |
a4 a b g | a b8[c] b4 g | a b8[c] b4 a | g a d, b'~ |
b  b c d | d c b a | g g a b | a4. g8 g2 \bar"|." }

\midi {
    \context { \Score tempoWholesPerMinute = #(ly:make-moment 100 4) }
}
}
\paper { indent = 0\mm }
