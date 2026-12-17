---- MODULE fully_connected_clock ----

EXTENDS Naturals

VARIABLE hour

Init == hour \in 1..12

Next == hour' \in 1..12

Spec == Init /\ [][Next]_hour

\* False for this view, though the twelve hour clock satisfies it.
IncreasesUnlessTwelve == [][hour # 12 => hour' > hour]_hour

====
