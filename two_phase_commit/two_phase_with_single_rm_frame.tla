---- MODULE two_phase_with_single_rm_frame ----

EXTENDS TwoPhase

CONSTANT ViewedRM

VARIABLE obs_rmState

ObservedRMState == rmState[ViewedRM]

FramedSpec ==
    /\ TPInit /\ obs_rmState = ObservedRMState
    /\ [][TPNext /\ obs_rmState' = ObservedRMState']_<<rmState, tmState, tmPrepared, msgs, obs_rmState>>

====
