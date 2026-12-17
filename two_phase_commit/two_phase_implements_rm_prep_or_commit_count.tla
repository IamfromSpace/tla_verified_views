---- MODULE two_phase_implements_rm_prep_or_commit_count ----

EXTENDS two_phase_with_rm_prep_or_commit_count_frame

RMPrepOrCommitCount == INSTANCE rm_prep_or_commit_count WITH
    N <- Cardinality(RM),
    state <- obs_state,
    rmPrepOrCommitCount <- obs_rmPrepOrCommitCount

ImplementsRMPrepOrCommitCount == RMPrepOrCommitCount!Spec

DecrementDisallowsCommit == RMPrepOrCommitCount!DecrementDisallowsCommit

====
