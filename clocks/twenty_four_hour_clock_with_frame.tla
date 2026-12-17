---- MODULE twenty_four_hour_clock_with_frame ----

EXTENDS twenty_four_hour_clock

VARIABLE obs_hour

\* Equivalence can't tell this from hour \div 2 + 1, a hand that turns once a day.
ObservedHour == IF hour % 12 = 0 THEN 12 ELSE hour % 12

FramedSpec ==
    /\ Init /\ obs_hour = ObservedHour
    /\ [][Next /\ obs_hour' = ObservedHour']_<<hour, obs_hour>>

====
