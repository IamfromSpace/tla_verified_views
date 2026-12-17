---- MODULE hour_graph_with_frame ----

EXTENDS hour_graph

CONSTANT ThreeOrNine

VARIABLE hour

ObservedHour == IF graphed_hour \in { 3, 9 } THEN ThreeOrNine ELSE graphed_hour

FramedInit == Init /\ hour = ObservedHour

FramedNext == Next /\ hour' = ObservedHour'

FramedSpec == FramedInit /\ [][FramedNext]_<<graphed_hour, hour>>

====
