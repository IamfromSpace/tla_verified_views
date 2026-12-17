---- MODULE hour_graph_implements_minute_clock ----

EXTENDS hour_graph

VARIABLE s

vars == graphed_hour

S == INSTANCE Stuttering

AuxInit == Init /\ s = S!top

\* Counting up to 59 makes s.val the minute.
AuxNext == S!PreStutter(Next, ENABLED Next, "Next", <<>>, 59, 1, LAMBDA minute : minute + 1)

AuxSpec == AuxInit /\ [][AuxNext]_<<vars, s>>

ASSUME S!AltStutterConstantCondition(1..59, 59, LAMBDA minute : minute + 1)

ImplementsHourGraph == Spec

Framed == INSTANCE minute_clock_with_frame WITH
    hour <- graphed_hour,
    minute <- IF s = S!top THEN 0 ELSE s.val,
    obs_graphed_hour <- graphed_hour

ImplementsMinuteClock == Framed!FramedSpec

====
