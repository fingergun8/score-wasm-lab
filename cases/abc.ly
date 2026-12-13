\version "2.7.40"
\header {
	crossRefNumber = "1"
	footnotes = ""
	tagline = ##f
}
voicedefault =  {
\set Score.measureBarType = ""

\key c \major   c'4    d'4    e'4    f'4    
}

\score{
    <<

	\context Staff="default"
	{
	    \voicedefault 
	}

    >>
	\layout {
	}
	\midi {}
}
