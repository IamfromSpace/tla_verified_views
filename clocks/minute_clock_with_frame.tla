---- MODULE minute_clock_with_frame ----

EXTENDS minute_clock

VARIABLE graphed_hour

GraphedHour == hour

FramedSpec ==
    /\ Init /\ graphed_hour = GraphedHour
    /\ [][Next /\ graphed_hour' = GraphedHour']_<<hour, minute, graphed_hour>>

====
