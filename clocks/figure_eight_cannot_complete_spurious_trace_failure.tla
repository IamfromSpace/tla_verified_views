---- MODULE figure_eight_cannot_complete_spurious_trace_failure ----

EXTENDS figure_eight

VARIABLE stepIndex

TraceValidator == INSTANCE trace_validator WITH
    Trace <- SpuriousTrace,
    external <- hour,
    internal <- <<>>

TraceSpec ==
    /\ TraceValidator!Init(Init)
    /\ [][TraceValidator!Next(Next)]_<<hour, stepIndex>>

\* False for the figure eight, though the twelve hour clock satisfies it.
CannotCompleteSpuriousTrace == ~TraceValidator!Completed

====
