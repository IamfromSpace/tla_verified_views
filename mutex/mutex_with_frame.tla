---- MODULE mutex_with_frame ----

EXTENDS mutex

VARIABLE state

ObservedState == process_states[0]

FramedSpec ==
    /\ Init /\ state = ObservedState
    /\ [][Next /\ state' = ObservedState']_<<process_states, state>>
    /\ Fairness

FramedIncorrectSpec ==
    /\ Init /\ state = ObservedState
    /\ [][Next /\ state' = ObservedState']_<<process_states, state>>
    /\ IncorrectFairness

====
