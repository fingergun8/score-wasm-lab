\header {
    tagline = ##f
}
\version "2.24.4"
\language "nederlands"
\score {
 {
\key c \dorian
\override Score.TimeSignature #'stencil = ##f
\relative c' {
  \clef treble \time 7/4
  c4^\markup { Modern C Dorian mode } d es f g a bes c2
} }

\layout { }
\midi {
    \context { \Score tempoWholesPerMinute = #(ly:make-moment 100 4) }
}
}
\paper { indent = 0\mm }
