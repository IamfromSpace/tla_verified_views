---- MODULE tm_vote_count ----

EXTENDS Naturals

CONSTANT N

VARIABLES tmState, count

Init ==
    /\ tmState = "init"
    /\ count = 0

Receive ==
    /\ tmState = "init"
    /\ count < N
    /\ count' = count + 1
    /\ UNCHANGED tmState

Commit ==
    /\ tmState = "init"
    /\ count = N
    /\ tmState' = "committed"
    /\ UNCHANGED count

Abort ==
    /\ tmState = "init"
    /\ tmState' = "aborted"
    /\ UNCHANGED count

Next ==
    \/ Receive
    \/ Commit
    \/ Abort

Spec == Init /\ [][Next]_<<tmState, count>>

====
