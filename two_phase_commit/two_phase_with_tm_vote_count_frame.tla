---- MODULE two_phase_with_tm_vote_count_frame ----

EXTENDS TwoPhase, FiniteSets

VARIABLE obs_count

ObservedCount == Cardinality(tmPrepared)

FramedSpec ==
    /\ TPInit /\ obs_count = ObservedCount
    /\ [][TPNext /\ obs_count' = ObservedCount']_<<rmState, tmState, tmPrepared, msgs, obs_count>>

====
