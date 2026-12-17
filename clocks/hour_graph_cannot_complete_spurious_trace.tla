---- MODULE hour_graph_cannot_complete_spurious_trace ----

EXTENDS hour_graph_with_frame

VARIABLE stepIndex

FigureEight == INSTANCE figure_eight

TraceValidator == INSTANCE trace_validator WITH
    Trace <- FigureEight!SpuriousTrace,
    external <- hour,
    internal <- graphed_hour

TraceSpec ==
    /\ TraceValidator!Init(FramedInit)
    /\ [][TraceValidator!Next(FramedNext)]_<<graphed_hour, hour, stepIndex>>

CannotCompleteSpuriousTrace == ~TraceValidator!Completed

====
