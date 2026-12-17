---- MODULE twelve_hour_clock_implements_twenty_four_hour_clock ----

EXTENDS twelve_hour_clock

VARIABLE pm

\* The twelve hour clock never says AM or PM, so starting in the AM will do.
AuxInit == Init /\ pm = FALSE

AuxNext == Next /\ pm' = IF hour' = 12 THEN ~pm ELSE pm

AuxSpec == AuxInit /\ [][AuxNext]_<<hour, pm>>

ImplementsTwelveHourClock == Spec

Framed == INSTANCE twenty_four_hour_clock_with_frame WITH
    hour <- (hour % 12) + (IF pm THEN 12 ELSE 0),
    obs_hour <- hour

ImplementsTwentyFourHourClock == Framed!FramedSpec

====
