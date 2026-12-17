---- MODULE minute_clock_with_frame ----

EXTENDS minute_clock

VARIABLE obs_hour

ObservedHour == hour

FramedSpec ==
    /\ Init /\ obs_hour = ObservedHour
    /\ [][Next /\ obs_hour' = ObservedHour']_<<hour, minute, obs_hour>>

====
