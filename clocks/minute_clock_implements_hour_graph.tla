---- MODULE minute_clock_implements_hour_graph ----

EXTENDS minute_clock_with_frame

HourGraph == INSTANCE hour_graph

ImplementsHourGraph == HourGraph!Spec

====
