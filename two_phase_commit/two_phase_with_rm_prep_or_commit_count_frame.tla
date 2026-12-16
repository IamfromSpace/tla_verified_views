---- MODULE two_phase_with_rm_prep_or_commit_count_frame ----

EXTENDS TwoPhase, FiniteSets

CONSTANTS AllAborted, InProgress, AllCommitted

VARIABLES state, rmPrepOrCommitCount

ObservedState ==
    CASE \A rm \in RM : rmState[rm] = "aborted" -> AllAborted
      [] \A rm \in RM : rmState[rm] = "committed" -> AllCommitted
      [] OTHER -> InProgress

ObservedRMPrepOrCommitCount ==
    Cardinality({ rm \in RM : rmState[rm] \in { "prepared", "committed" } })

FramedNext ==
    /\ TPNext
    /\ state' = ObservedState'
    /\ rmPrepOrCommitCount' = ObservedRMPrepOrCommitCount'

FramedSpec ==
    /\ TPInit
    /\ state = ObservedState
    /\ rmPrepOrCommitCount = ObservedRMPrepOrCommitCount
    /\ [][FramedNext]_<<rmState, tmState, tmPrepared, msgs, state, rmPrepOrCommitCount>>

====
