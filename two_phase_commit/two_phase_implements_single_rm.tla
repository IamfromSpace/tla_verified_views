---- MODULE two_phase_implements_single_rm ----

EXTENDS two_phase_with_single_rm_frame

SingleRM == INSTANCE single_rm WITH rmState <- obs_rmState

ImplementsSingleRM == SingleRM!Spec

====
