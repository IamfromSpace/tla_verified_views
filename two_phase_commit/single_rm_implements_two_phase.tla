---- MODULE single_rm_implements_two_phase ----

EXTENDS single_rm, Naturals

CONSTANT N

VARIABLES wasPrepared, s

vars == <<rmState, wasPrepared>>

S == INSTANCE Stuttering

bot == [ bot |-> "bot" ]

\* Aborted hides whether the RM voted first, and a voter's abort needs the TM to abort.
History == wasPrepared' = (wasPrepared \/ rmState' = "prepared")

AbortWorking == Abort /\ rmState = "working" /\ History

AbortPrepared == Abort /\ rmState = "prepared" /\ History

AuxInit == Init /\ wasPrepared = FALSE /\ s = S!top

AuxNext ==
    \/ S!NoStutter(Prepare /\ History)
    \/ S!NoStutter(AbortWorking)
    \/ S!PreStutter(AbortPrepared, ENABLED AbortPrepared, "AbortPrepared", <<>>, bot, bot, LAMBDA x : bot)
    \/ S!PreStutter(Commit /\ History, ENABLED (Commit /\ History), "Commit", <<>>, 2 * N + 1, 2, LAMBDA i : i + 1)

AuxSpec == AuxInit /\ [][AuxNext]_<<vars, s>>

ASSUME S!AltStutterConstantCondition({bot}, bot, LAMBDA x : bot)

ASSUME S!AltStutterConstantCondition(2..(2 * N + 1), 2 * N + 1, LAMBDA i : i + 1)

ImplementsSingleRM == Spec

RM == 1..N

ViewedRM == 1

\* Toward a commit, the RMs vote in order, starting with the viewed one, then the TM receives every vote and commits.
CommitProgress ==
    CASE rmState = "committed" -> 2 * N + 1
      [] s # S!top /\ s.id = "Commit" -> s.val
      [] wasPrepared -> 1
      [] OTHER -> 0

Voted == { rm \in RM : rm <= CommitProgress }

Received == { rm \in RM : N + rm <= CommitProgress }

TMState ==
    CASE CommitProgress = 2 * N + 1 -> "committed"
      [] s # S!top /\ s.id = "AbortPrepared" -> "aborted"
      [] rmState = "aborted" /\ wasPrepared -> "aborted"
      [] OTHER -> "init"

Msgs ==
    { [type |-> "Prepared", rm |-> rm] : rm \in Voted }
      \cup (IF TMState = "committed" THEN { [type |-> "Commit"] } ELSE {})
      \cup (IF TMState = "aborted" THEN { [type |-> "Abort"] } ELSE {})

Framed == INSTANCE two_phase_with_single_rm_frame WITH
    rmState <- [rm \in RM |-> IF rm = ViewedRM THEN rmState ELSE IF rm \in Voted THEN "prepared" ELSE "working"],
    tmState <- TMState,
    tmPrepared <- Received,
    msgs <- Msgs,
    obs_rmState <- rmState

ImplementsTwoPhase == Framed!FramedSpec

====
