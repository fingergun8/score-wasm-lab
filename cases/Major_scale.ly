\header {
    tagline = ##f
}
\version "2.24.4"
\language "nederlands"
\score {
 {
\override Score.TimeSignature #'stencil = ##f
\relative c' { 
  \clef treble \time 7/4
  c4 d e f g a b c
} }

\layout { }
\midi {
    \context { \Score tempoWholesPerMinute = #(ly:make-moment 100 4) }
}
}
\paper { indent = 0\mm }
