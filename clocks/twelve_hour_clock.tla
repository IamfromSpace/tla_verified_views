---- MODULE twelve_hour_clock ----

EXTENDS Naturals

VARIABLE hour

Init == hour \in 1..12

Next == hour' = (hour % 12) + 1

Spec == Init /\ [][Next]_hour

====
