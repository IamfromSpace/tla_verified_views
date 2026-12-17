---- MODULE minute_clock_with_frame ----

EXTENDS minute_clock

VARIABLE obs_graphed_hour

GraphedHour == hour

FramedSpec ==
    /\ Init /\ obs_graphed_hour = GraphedHour
    /\ [][Next /\ obs_graphed_hour' = GraphedHour']_<<hour, minute, obs_graphed_hour>>

====
