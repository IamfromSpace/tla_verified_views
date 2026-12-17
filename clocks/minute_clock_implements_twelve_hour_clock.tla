---- MODULE minute_clock_implements_twelve_hour_clock ----

EXTENDS minute_clock_with_frame

TwelveHourClock == INSTANCE twelve_hour_clock WITH hour <- obs_hour

ImplementsTwelveHourClock == TwelveHourClock!Spec

====
