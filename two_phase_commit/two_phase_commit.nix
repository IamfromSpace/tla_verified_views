{
  runCommand,
  tlaplus,
  fetchurl,
  symlinkJoin,
}:
let
  tlaplus_examples = "https://raw.githubusercontent.com/tlaplus/Examples/334c3983a2f44ac78fce89d1d20aa79ceb3e6987/specifications/transaction_commit";

  t_commit = fetchurl {
    url = "${tlaplus_examples}/TCommit.tla";
    hash = "sha256-mJdNjF7gB/T2IYhzfCDH3NsFrwmcxTpZyLhlEzH9kl0=";
  };

  two_phase = fetchurl {
    url = "${tlaplus_examples}/TwoPhase.tla";
    hash = "sha256-5ucu0Al8ylXoC5evM8O8VHkqUEvL32OdbZxmb0nBeBc=";
  };

  two_phase_implements_tcommit =
    runCommand
      "two_phase_implements_tcommit"
      {
        buildInputs = [ tlaplus ];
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

in
  symlinkJoin
    { name = "all_specs";
      paths =
        [ two_phase_implements_tcommit
        ];
    }
