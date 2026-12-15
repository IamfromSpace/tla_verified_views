---- MODULE mutex ----

EXTENDS Naturals

CONSTANT ProcessCount

CONSTANTS Idle, Waiting, Critical

Processes == 0..(ProcessCount - 1)

VARIABLE process_states

Init == process_states = [p \in Processes |-> Idle]

Request(p) ==
    /\ process_states[p] = Idle
    /\ process_states' = [process_states EXCEPT ![p] = Waiting]

Enter(p) ==
    /\ process_states[p] = Waiting
    /\ \A q \in Processes : process_states[q] # Critical
    /\ process_states' = [process_states EXCEPT ![p] = Critical]

Exit(p) ==
    /\ process_states[p] = Critical
    /\ process_states' = [process_states EXCEPT ![p] = Idle]

Next == \E p \in Processes : Request(p) \/ Enter(p) \/ Exit(p)

Fairness ==
    \A p \in Processes : SF_process_states(Enter(p)) /\ WF_process_states(Exit(p))

IncorrectFairness ==
    \A p \in Processes : WF_process_states(Enter(p)) /\ WF_process_states(Exit(p))

Spec == Init /\ [][Next]_process_states /\ Fairness

IncorrectSpec == Init /\ [][Next]_process_states /\ IncorrectFairness

====
