---- MODULE two_phase_with_tm_vote_count_frame ----

EXTENDS TwoPhase, FiniteSets

VARIABLE count

ObservedCount == Cardinality(tmPrepared)

FramedSpec ==
    /\ TPInit /\ count = ObservedCount
    /\ [][TPNext /\ count' = ObservedCount']_<<rmState, tmState, tmPrepared, msgs, count>>

====
