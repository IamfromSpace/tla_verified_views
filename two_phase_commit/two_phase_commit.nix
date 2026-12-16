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

in
  symlinkJoin
    { name = "all_specs";
      paths =
        [ two_phase_implements_tcommit
          two_phase_implements_tm_vote_count
          tm_vote_count_implements_two_phase
        ];
    }
