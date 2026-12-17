---- MODULE fully_connected_clock_implements_twelve_hour_clock_failure ----

EXTENDS fully_connected_clock

TwelveHourClock == INSTANCE twelve_hour_clock

\* False. The twelve hour clock hides nothing, so no witness could make it true.
ImplementsTwelveHourClock == TwelveHourClock!Spec

====
