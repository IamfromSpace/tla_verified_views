---- MODULE process_view_implements_mutex ----

EXTENDS process_view, Naturals

CONSTANT ProcessCount

\* The view never shows the other processes, so they can stay idle.
Framed == INSTANCE mutex_with_frame WITH
    process_states <- [p \in 0..(ProcessCount - 1) |-> IF p = 0 THEN state ELSE Idle],
    obs_state <- state

ImplementsMutex == Framed!FramedSpec

====
