---- MODULE hour_graph_cannot_complete_spurious_trace ----

EXTENDS hour_graph_with_frame

VARIABLE stepIndex

FigureEight == INSTANCE figure_eight WITH hour <- obs_hour

TraceValidator == INSTANCE trace_validator WITH
    Trace <- FigureEight!SpuriousTrace,
    external <- obs_hour,
    internal <- graphed_hour

TraceSpec ==
    /\ TraceValidator!Init(FramedInit)
    /\ [][TraceValidator!Next(FramedNext)]_<<graphed_hour, obs_hour, stepIndex>>

CannotCompleteSpuriousTrace == ~TraceValidator!Completed

====
