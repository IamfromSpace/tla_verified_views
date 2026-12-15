---- MODULE resting_process_view ----

EXTENDS process_view

MayRest == state = Idle

\* Every behavior that only stops where MayRest holds.
RestingSpec == Init /\ [][Next]_state /\ WF_state(Next /\ ~MayRest)

\* NOTE: This only catches that we say all resting states may rest, it does not
\* catch if we marked too many.
ImplementsRestingSpec == RestingSpec

Label == [state |-> state, may_rest |-> MayRest]

====
