---- MODULE hour_graph ----

EXTENDS Naturals

VARIABLE graphed_hour

Init == graphed_hour \in 1..12

Next == graphed_hour' = (graphed_hour % 12) + 1

Spec == Init /\ [][Next]_graphed_hour

====
