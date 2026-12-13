\header {
    tagline = ##f
}
\version "2.24.4"
\language "nederlands"
\score {
 
{ \key c \major \time 3/4 \relative c' { f a c } }

\layout { }
\midi {
    \context { \Score tempoWholesPerMinute = #(ly:make-moment 100 4) }
}
}
\paper { indent = 0\mm }
