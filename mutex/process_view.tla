---- MODULE process_view ----

CONSTANTS Idle, Waiting, Critical

VARIABLE state

Init == state = Idle

Request == state = Idle /\ state' = Waiting

Enter == state = Waiting /\ state' = Critical

Exit == state = Critical /\ state' = Idle

Next == Request \/ Enter \/ Exit

Spec == Init /\ [][Next]_state /\ WF_state(Enter) /\ WF_state(Exit)

====
