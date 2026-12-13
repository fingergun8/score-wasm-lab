\header {
    tagline = ##f
}
\version "2.24.4"
\language "nederlands"
\score {
{ \magnifyStaff #3/2 \omit Score.TimeSignature \key c \major s2 \clef F \key c \major s }
\layout { }
\midi {
    \context { \Score tempoWholesPerMinute = #(ly:make-moment 100 4) }
}
}
\paper { indent = 0\mm }
