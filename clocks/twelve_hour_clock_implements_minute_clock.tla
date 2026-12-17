---- MODULE twelve_hour_clock_implements_minute_clock ----

EXTENDS twelve_hour_clock

VARIABLE s

vars == hour

S == INSTANCE Stuttering

AuxInit == Init /\ s = S!top

\* Counting up to 59 makes s.val the minute.
AuxNext == S!PreStutter(Next, ENABLED Next, "Next", <<>>, 59, 1, LAMBDA minute : minute + 1)

AuxSpec == AuxInit /\ [][AuxNext]_<<vars, s>>

ASSUME S!AltStutterConstantCondition(1..59, 59, LAMBDA minute : minute + 1)

ImplementsTwelveHourClock == Spec

Framed == INSTANCE minute_clock_with_frame WITH
    minute <- IF s = S!top THEN 0 ELSE s.val,
    obs_hour <- hour

ImplementsMinuteClock == Framed!FramedSpec

====
