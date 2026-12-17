---- MODULE mutex_implements_process_view ----

EXTENDS mutex_with_frame

ProcessView == INSTANCE process_view WITH state <- obs_state

ImplementsProcessView == ProcessView!Spec

====
