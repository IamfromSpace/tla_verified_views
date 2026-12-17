---- MODULE twelve_hour_clock_with_frame ----

EXTENDS twelve_hour_clock

CONSTANT ThreeOrNine

VARIABLE obs_hour

ObservedHour == IF hour \in { 3, 9 } THEN ThreeOrNine ELSE hour

FramedInit == Init /\ obs_hour = ObservedHour

FramedNext == Next /\ obs_hour' = ObservedHour'

FramedSpec == FramedInit /\ [][FramedNext]_<<hour, obs_hour>>

====
