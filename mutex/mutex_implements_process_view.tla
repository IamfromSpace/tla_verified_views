---- MODULE mutex_implements_process_view ----

EXTENDS mutex_with_frame

ProcessView == INSTANCE process_view

ImplementsProcessView == ProcessView!Spec

====
