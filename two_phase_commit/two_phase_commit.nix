{
  runCommand,
  tlaplus18,
  fetchurl,
  symlinkJoin,
}:
let
  tlaplus_examples = "https://raw.githubusercontent.com/tlaplus/Examples/334c3983a2f44ac78fce89d1d20aa79ceb3e6987/specifications";

  t_commit = fetchurl {
    url = "${tlaplus_examples}/transaction_commit/TCommit.tla";
    hash = "sha256-mJdNjF7gB/T2IYhzfCDH3NsFrwmcxTpZyLhlEzH9kl0=";
  };

  two_phase = fetchurl {
    url = "${tlaplus_examples}/transaction_commit/TwoPhase.tla";
    hash = "sha256-5ucu0Al8ylXoC5evM8O8VHkqUEvL32OdbZxmb0nBeBc=";
  };

  stuttering = fetchurl {
    url = "${tlaplus_examples}/locks_auxiliary_vars/Stuttering.tla";
    hash = "sha256-RVYhlodRDUGr/rIFhyYCeDRrF/+pz/8kFC1sCJ2LqDQ=";
  };

  two_phase_implements_tcommit =
    runCommand
      "two_phase_implements_tcommit"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=two_phase_implements_tcommit.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./two_phase_implements_tcommit.tla} $SPEC
      cp -L ${two_phase} TwoPhase.tla
      cp -L ${t_commit} TCommit.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./two_phase_implements_tcommit.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  two_phase_implements_tm_vote_count =
    runCommand
      "two_phase_implements_tm_vote_count"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=two_phase_implements_tm_vote_count.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./two_phase_implements_tm_vote_count.tla} $SPEC
      cp -L ${./two_phase_with_tm_vote_count_frame.tla} two_phase_with_tm_vote_count_frame.tla
      cp -L ${./tm_vote_count.tla} tm_vote_count.tla
      cp -L ${two_phase} TwoPhase.tla
      cp -L ${t_commit} TCommit.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./two_phase_implements_tm_vote_count.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  tm_vote_count_implements_two_phase =
    runCommand
      "tm_vote_count_implements_two_phase"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=tm_vote_count_implements_two_phase.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./tm_vote_count_implements_two_phase.tla} $SPEC
      cp -L ${./tm_vote_count.tla} tm_vote_count.tla
      cp -L ${./two_phase_with_tm_vote_count_frame.tla} two_phase_with_tm_vote_count_frame.tla
      cp -L ${two_phase} TwoPhase.tla
      cp -L ${t_commit} TCommit.tla
      cp -L ${stuttering} Stuttering.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./tm_vote_count_implements_two_phase.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  two_phase_implements_rm_prep_or_commit_count =
    runCommand
      "two_phase_implements_rm_prep_or_commit_count"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=two_phase_implements_rm_prep_or_commit_count.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./two_phase_implements_rm_prep_or_commit_count.tla} $SPEC
      cp -L ${./two_phase_with_rm_prep_or_commit_count_frame.tla} two_phase_with_rm_prep_or_commit_count_frame.tla
      cp -L ${./rm_prep_or_commit_count.tla} rm_prep_or_commit_count.tla
      cp -L ${two_phase} TwoPhase.tla
      cp -L ${t_commit} TCommit.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./two_phase_implements_rm_prep_or_commit_count.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  rm_prep_or_commit_count_decrement_disallows_commit_failure =
    runCommand
      "rm_prep_or_commit_count_decrement_disallows_commit_failure"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=rm_prep_or_commit_count.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./rm_prep_or_commit_count.tla} $SPEC
      mkdir -p $out/share
      LOG=$out/share/rm_prep_or_commit_count_decrement_disallows_commit_failure.log
      EXIT=0
      tlc $SPEC -config ${./rm_prep_or_commit_count_decrement_disallows_commit_failure.cfg} -workers $WORKERS > $LOG || EXIT=$?
      cat $LOG
      # TLC 1.7.4 exits 13 for this violation, recent 1.8.0 builds exit 12.
      if [ $EXIT -ne 12 ] && [ $EXIT -ne 13 ]; then
        echo "expected TLC to exit 12 or 13 (DecrementDisallowsCommit violated), got $EXIT"
        exit 1
      fi
      '';

  two_phase_implements_single_rm =
    runCommand
      "two_phase_implements_single_rm"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=two_phase_implements_single_rm.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./two_phase_implements_single_rm.tla} $SPEC
      cp -L ${./two_phase_with_single_rm_frame.tla} two_phase_with_single_rm_frame.tla
      cp -L ${./single_rm.tla} single_rm.tla
      cp -L ${two_phase} TwoPhase.tla
      cp -L ${t_commit} TCommit.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./two_phase_implements_single_rm.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  single_rm_implements_two_phase =
    runCommand
      "single_rm_implements_two_phase"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=single_rm_implements_two_phase.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./single_rm_implements_two_phase.tla} $SPEC
      cp -L ${./single_rm.tla} single_rm.tla
      cp -L ${./two_phase_with_single_rm_frame.tla} two_phase_with_single_rm_frame.tla
      cp -L ${two_phase} TwoPhase.tla
      cp -L ${t_commit} TCommit.tla
      cp -L ${stuttering} Stuttering.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./single_rm_implements_two_phase.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

in
  symlinkJoin
    { name = "all_specs";
      paths =
        [ two_phase_implements_tcommit
          two_phase_implements_tm_vote_count
          tm_vote_count_implements_two_phase
          two_phase_implements_rm_prep_or_commit_count
          rm_prep_or_commit_count_decrement_disallows_commit_failure
          two_phase_implements_single_rm
          single_rm_implements_two_phase
        ];
    }
