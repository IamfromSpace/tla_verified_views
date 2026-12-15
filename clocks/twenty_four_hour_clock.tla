---- MODULE twenty_four_hour_clock ----

EXTENDS Naturals

VARIABLE hour

Init == hour \in 0..23

Next == hour' = (hour + 1) % 24

Spec == Init /\ [][Next]_hour

====
