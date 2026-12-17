---- MODULE tm_vote_count_implements_two_phase ----

EXTENDS tm_vote_count

VARIABLE s

vars == <<tmState, count>>

S == INSTANCE Stuttering

bot == [ bot |-> "bot" ]

AuxInit == Init /\ s = S!top

AuxNext ==
    \/ S!PreStutter(Receive, ENABLED Receive, "Receive", <<>>, bot, bot, LAMBDA x : bot)
    \/ S!NoStutter(Commit)
    \/ S!NoStutter(Abort)

AuxSpec == AuxInit /\ [][AuxNext]_<<vars, s>>

ASSUME S!AltStutterConstantCondition({bot}, bot, LAMBDA x : bot)

ImplementsTMVoteCount == Spec

RM == 1..N

\* The view never says who voted, so any fixed order will do.
Received == 1..count

Prepared == IF s = S!top THEN 1..count ELSE 1..(count + 1)

Msgs ==
    { [type |-> "Prepared", rm |-> rm] : rm \in Prepared }
      \cup (IF tmState = "committed" THEN { [type |-> "Commit"] } ELSE {})
      \cup (IF tmState = "aborted" THEN { [type |-> "Abort"] } ELSE {})

Framed == INSTANCE two_phase_with_tm_vote_count_frame WITH
    rmState <- [rm \in RM |-> IF rm \in Prepared THEN "prepared" ELSE "working"],
    tmPrepared <- Received,
    msgs <- Msgs,
    obs_count <- count

ImplementsTwoPhase == Framed!FramedSpec
====
