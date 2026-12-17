---- MODULE single_rm ----

VARIABLE rmState

Init == rmState = "working"

Prepare ==
    /\ rmState = "working"
    /\ rmState' = "prepared"

Commit ==
    /\ rmState = "prepared"
    /\ rmState' = "committed"

Abort ==
    /\ rmState \in { "working", "prepared" }
    /\ rmState' = "aborted"

Next ==
    \/ Prepare
    \/ Commit
    \/ Abort

Spec == Init /\ [][Next]_rmState

====
