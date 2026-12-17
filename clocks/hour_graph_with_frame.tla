---- MODULE hour_graph_with_frame ----

EXTENDS hour_graph

CONSTANT ThreeOrNine

VARIABLE obs_hour

ObservedHour == IF graphed_hour \in { 3, 9 } THEN ThreeOrNine ELSE graphed_hour

FramedInit == Init /\ obs_hour = ObservedHour

FramedNext == Next /\ obs_hour' = ObservedHour'

FramedSpec == FramedInit /\ [][FramedNext]_<<graphed_hour, obs_hour>>

====
