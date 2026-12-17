---- MODULE two_phase_with_rm_prep_or_commit_count_frame ----

EXTENDS TwoPhase, FiniteSets

CONSTANTS AllAborted, InProgress, AllCommitted

VARIABLES obs_state, obs_rmPrepOrCommitCount

ObservedState ==
    CASE \A rm \in RM : rmState[rm] = "aborted" -> AllAborted
      [] \A rm \in RM : rmState[rm] = "committed" -> AllCommitted
      [] OTHER -> InProgress

ObservedRMPrepOrCommitCount ==
    Cardinality({ rm \in RM : rmState[rm] \in { "prepared", "committed" } })

FramedNext ==
    /\ TPNext
    /\ obs_state' = ObservedState'
    /\ obs_rmPrepOrCommitCount' = ObservedRMPrepOrCommitCount'

FramedSpec ==
    /\ TPInit
    /\ obs_state = ObservedState
    /\ obs_rmPrepOrCommitCount = ObservedRMPrepOrCommitCount
    /\ [][FramedNext]_<<rmState, tmState, tmPrepared, msgs, obs_state, obs_rmPrepOrCommitCount>>

====
