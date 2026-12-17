---- MODULE mutex_with_frame ----

EXTENDS mutex

VARIABLE obs_state

ObservedState == process_states[0]

FramedSpec ==
    /\ Init /\ obs_state = ObservedState
    /\ [][Next /\ obs_state' = ObservedState']_<<process_states, obs_state>>
    /\ Fairness

FramedIncorrectSpec ==
    /\ Init /\ obs_state = ObservedState
    /\ [][Next /\ obs_state' = ObservedState']_<<process_states, obs_state>>
    /\ IncorrectFairness

====
