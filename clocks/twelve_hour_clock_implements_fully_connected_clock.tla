---- MODULE twelve_hour_clock_implements_fully_connected_clock ----

EXTENDS twelve_hour_clock

FullyConnectedClock == INSTANCE fully_connected_clock

ImplementsFullyConnectedClock == FullyConnectedClock!Spec

IncreasesUnlessTwelve == FullyConnectedClock!IncreasesUnlessTwelve

====
