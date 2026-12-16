---- MODULE rm_prep_or_commit_count ----

EXTENDS Naturals

CONSTANT N

CONSTANTS AllAborted, InProgress, AllCommitted

VARIABLES state, rmPrepOrCommitCount

Init ==
    /\ state = InProgress
    /\ rmPrepOrCommitCount = 0

Increment ==
    /\ state = InProgress
    /\ rmPrepOrCommitCount < N
    /\ rmPrepOrCommitCount' = rmPrepOrCommitCount + 1
    /\ UNCHANGED state

Decrement ==
    /\ state = InProgress
    /\ rmPrepOrCommitCount > 0
    /\ rmPrepOrCommitCount' = rmPrepOrCommitCount - 1
    /\ UNCHANGED state

\* The last RM to abort may have been prepared.
Abort ==
    /\ state = InProgress
    /\ rmPrepOrCommitCount <= 1
    /\ state' = AllAborted
    /\ rmPrepOrCommitCount' = 0

Commit ==
    /\ state = InProgress
    /\ rmPrepOrCommitCount = N
    /\ state' = AllCommitted
    /\ UNCHANGED rmPrepOrCommitCount

Next ==
    \/ Increment
    \/ Decrement
    \/ Abort
    \/ Commit

Spec == Init /\ [][Next]_<<state, rmPrepOrCommitCount>>

\* False for this view, though TwoPhase satisfies it.
DecrementDisallowsCommit ==
    \A k \in 1..N : [](rmPrepOrCommitCount = k => [](rmPrepOrCommitCount < k => [](state # AllCommitted)))

====
