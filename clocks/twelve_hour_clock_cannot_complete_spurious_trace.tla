---- MODULE twelve_hour_clock_cannot_complete_spurious_trace ----

EXTENDS twelve_hour_clock_with_frame

VARIABLE stepIndex

FigureEight == INSTANCE figure_eight WITH hour <- obs_hour

TraceValidator == INSTANCE trace_validator WITH
    Trace <- FigureEight!SpuriousTrace,
    external <- obs_hour,
    internal <- hour

TraceSpec ==
    /\ TraceValidator!Init(FramedInit)
    /\ [][TraceValidator!Next(FramedNext)]_<<hour, obs_hour, stepIndex>>

CannotCompleteSpuriousTrace == ~TraceValidator!Completed

====
