---- MODULE minute_clock ----

EXTENDS Naturals

VARIABLES hour, minute

Init ==
    /\ hour \in 1..12
    /\ minute \in 0..59

Next ==
    /\ minute' = (minute + 1) % 60
    /\ hour' = IF minute = 59 THEN (hour % 12) + 1 ELSE hour

Spec == Init /\ [][Next]_<<hour, minute>>

====
