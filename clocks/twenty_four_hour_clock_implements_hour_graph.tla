---- MODULE twenty_four_hour_clock_implements_hour_graph ----

EXTENDS twenty_four_hour_clock_with_frame

HourGraph == INSTANCE hour_graph WITH graphed_hour <- obs_graphed_hour

ImplementsHourGraph == HourGraph!Spec

====
