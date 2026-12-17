---- MODULE two_phase_implements_tm_vote_count ----

EXTENDS two_phase_with_tm_vote_count_frame

TMVoteCount == INSTANCE tm_vote_count WITH
    N <- Cardinality(RM),
    count <- obs_count

ImplementsTMVoteCount == TMVoteCount!Spec

====
