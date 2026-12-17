---- MODULE hour_graph_implements_twenty_four_hour_clock ----

EXTENDS hour_graph

VARIABLE pm

\* The graph never says AM or PM, so starting in the AM will do.
AuxInit == Init /\ pm = FALSE

AuxNext == Next /\ pm' = IF graphed_hour' = 12 THEN ~pm ELSE pm

AuxSpec == AuxInit /\ [][AuxNext]_<<graphed_hour, pm>>

ImplementsHourGraph == Spec

Framed == INSTANCE twenty_four_hour_clock_with_frame WITH
    hour <- (graphed_hour % 12) + (IF pm THEN 12 ELSE 0),
    obs_graphed_hour <- graphed_hour

ImplementsTwentyFourHourClock == Framed!FramedSpec

====
