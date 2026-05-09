%c This work is marked CC0 1.0. To view a copy of this mark, visit https://creativecommons.org/publicdomain/zero/1.0/

\version "2.26.0"

%\include "example-header.ily"
\header {
  copyright = "Public Domain"
  maintainer = "AmusingImpala"

  title = "Happy Birthday - All keys, Transpositions for Horn in F"
  composer = "Patty Hill"
  date = 1983
}

song = {
  \relative c' {
    \time 3/4
    \key c \major

    \partial 4*1
    g8. g16 | a4 g c | b2
    g8. g16 | a4 g d' | c2
    g8. g16 | g'4 e c | b a
    f'8. f16 | e4 c d | c2
    \fine
  }
}

makeStaff = #(define-music-function (key to-transpose) (markup? ly:pitch?)
  #{
    \new Staff \with {
      instrumentName = \markup \concat { "Concert " $key }
    } {
      \transpose c $to-transpose \song
    }
  #})

\score {
  <<
    \makeStaff \markup { F } c
    \makeStaff \markup { F \sharp } des
    \makeStaff \markup { G } d
    \makeStaff \markup { A \flat } ees
    \makeStaff \markup { A } e
    \makeStaff \markup { B \flat } f
    \makeStaff \markup { B } ges
    \makeStaff \markup { C } g
    \makeStaff \markup { D \flat } aes
    \makeStaff \markup { D } a
    \makeStaff \markup { E \flat } bes
    \makeStaff \markup { E } b
  >>
}
