---- MODULE trace_validator ----

EXTENDS Naturals, Sequences

CONSTANT Trace

VARIABLES external, internal, stepIndex

Init(SpecInit) == SpecInit /\ stepIndex = 1 /\ external = Trace[1]

Advance ==
    /\ stepIndex < Len(Trace)
    /\ stepIndex' = stepIndex + 1
    /\ external' = Trace[stepIndex']

\* Stuttering is always enabled, so no stop is a deadlock and Completed alone gives the verdict.
Next(SpecNext) ==
    \/ SpecNext /\ Advance
    \/ SpecNext /\ UNCHANGED <<external, stepIndex>>
    \/ UNCHANGED <<external, internal, stepIndex>>

Completed == stepIndex = Len(Trace)

====
