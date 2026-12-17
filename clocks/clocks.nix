{
  runCommand,
  tlaplus18,
  fetchurl,
  symlinkJoin,
}:
let
  tlaplus_examples = "https://raw.githubusercontent.com/tlaplus/Examples/334c3983a2f44ac78fce89d1d20aa79ceb3e6987/specifications";

  stuttering = fetchurl {
    url = "${tlaplus_examples}/locks_auxiliary_vars/Stuttering.tla";
    hash = "sha256-RVYhlodRDUGr/rIFhyYCeDRrF/+pz/8kFC1sCJ2LqDQ=";
  };

  twenty_four_hour_clock_implements_twelve_hour_clock =
    runCommand
      "twenty_four_hour_clock_implements_twelve_hour_clock"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=twenty_four_hour_clock_implements_twelve_hour_clock.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./twenty_four_hour_clock_implements_twelve_hour_clock.tla} $SPEC
      cp -L ${./twenty_four_hour_clock_with_frame.tla} twenty_four_hour_clock_with_frame.tla
      cp -L ${./twenty_four_hour_clock.tla} twenty_four_hour_clock.tla
      cp -L ${./twelve_hour_clock.tla} twelve_hour_clock.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./twenty_four_hour_clock_implements_twelve_hour_clock.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  twelve_hour_clock_implements_twenty_four_hour_clock =
    runCommand
      "twelve_hour_clock_implements_twenty_four_hour_clock"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=twelve_hour_clock_implements_twenty_four_hour_clock.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./twelve_hour_clock_implements_twenty_four_hour_clock.tla} $SPEC
      cp -L ${./twelve_hour_clock.tla} twelve_hour_clock.tla
      cp -L ${./twenty_four_hour_clock_with_frame.tla} twenty_four_hour_clock_with_frame.tla
      cp -L ${./twenty_four_hour_clock.tla} twenty_four_hour_clock.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./twelve_hour_clock_implements_twenty_four_hour_clock.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  minute_clock_implements_twelve_hour_clock =
    runCommand
      "minute_clock_implements_twelve_hour_clock"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=minute_clock_implements_twelve_hour_clock.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./minute_clock_implements_twelve_hour_clock.tla} $SPEC
      cp -L ${./minute_clock_with_frame.tla} minute_clock_with_frame.tla
      cp -L ${./minute_clock.tla} minute_clock.tla
      cp -L ${./twelve_hour_clock.tla} twelve_hour_clock.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./minute_clock_implements_twelve_hour_clock.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  twelve_hour_clock_implements_minute_clock =
    runCommand
      "twelve_hour_clock_implements_minute_clock"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=twelve_hour_clock_implements_minute_clock.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./twelve_hour_clock_implements_minute_clock.tla} $SPEC
      cp -L ${./twelve_hour_clock.tla} twelve_hour_clock.tla
      cp -L ${./minute_clock_with_frame.tla} minute_clock_with_frame.tla
      cp -L ${./minute_clock.tla} minute_clock.tla
      cp -L ${stuttering} Stuttering.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./twelve_hour_clock_implements_minute_clock.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  twelve_hour_clock_implements_figure_eight =
    runCommand
      "twelve_hour_clock_implements_figure_eight"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=twelve_hour_clock_implements_figure_eight.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./twelve_hour_clock_implements_figure_eight.tla} $SPEC
      cp -L ${./twelve_hour_clock_with_frame.tla} twelve_hour_clock_with_frame.tla
      cp -L ${./twelve_hour_clock.tla} twelve_hour_clock.tla
      cp -L ${./figure_eight.tla} figure_eight.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./twelve_hour_clock_implements_figure_eight.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  twelve_hour_clock_cannot_complete_spurious_trace =
    runCommand
      "twelve_hour_clock_cannot_complete_spurious_trace"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=twelve_hour_clock_cannot_complete_spurious_trace.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./twelve_hour_clock_cannot_complete_spurious_trace.tla} $SPEC
      cp -L ${./twelve_hour_clock_with_frame.tla} twelve_hour_clock_with_frame.tla
      cp -L ${./twelve_hour_clock.tla} twelve_hour_clock.tla
      cp -L ${./figure_eight.tla} figure_eight.tla
      cp -L ${../helpers/trace_validator.tla} trace_validator.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./twelve_hour_clock_cannot_complete_spurious_trace.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  figure_eight_cannot_complete_spurious_trace_failure =
    runCommand
      "figure_eight_cannot_complete_spurious_trace_failure"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=figure_eight_cannot_complete_spurious_trace_failure.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./figure_eight_cannot_complete_spurious_trace_failure.tla} $SPEC
      cp -L ${./figure_eight.tla} figure_eight.tla
      cp -L ${../helpers/trace_validator.tla} trace_validator.tla
      mkdir -p $out/share
      LOG=$out/share/$SPEC.log
      EXIT=0
      tlc $SPEC -config ${./figure_eight_cannot_complete_spurious_trace_failure.cfg} -workers $WORKERS > $LOG || EXIT=$?
      cat $LOG
      if [ $EXIT -ne 12 ]; then
        echo "expected TLC to exit 12 (CannotCompleteSpuriousTrace violated), got $EXIT"
        exit 1
      fi
      '';

  twelve_hour_clock_implements_fully_connected_clock =
    runCommand
      "twelve_hour_clock_implements_fully_connected_clock"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=twelve_hour_clock_implements_fully_connected_clock.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./twelve_hour_clock_implements_fully_connected_clock.tla} $SPEC
      cp -L ${./twelve_hour_clock.tla} twelve_hour_clock.tla
      cp -L ${./fully_connected_clock.tla} fully_connected_clock.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./twelve_hour_clock_implements_fully_connected_clock.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  fully_connected_clock_implements_twelve_hour_clock_failure =
    runCommand
      "fully_connected_clock_implements_twelve_hour_clock_failure"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=fully_connected_clock_implements_twelve_hour_clock_failure.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./fully_connected_clock_implements_twelve_hour_clock_failure.tla} $SPEC
      cp -L ${./fully_connected_clock.tla} fully_connected_clock.tla
      cp -L ${./twelve_hour_clock.tla} twelve_hour_clock.tla
      mkdir -p $out/share
      LOG=$out/share/$SPEC.log
      EXIT=0
      tlc $SPEC -config ${./fully_connected_clock_implements_twelve_hour_clock_failure.cfg} -workers $WORKERS > $LOG || EXIT=$?
      cat $LOG
      if [ $EXIT -ne 13 ]; then
        echo "expected TLC to exit 13 (ImplementsTwelveHourClock violated), got $EXIT"
        exit 1
      fi
      '';

  fully_connected_clock_increases_unless_twelve_failure =
    runCommand
      "fully_connected_clock_increases_unless_twelve_failure"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=fully_connected_clock.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./fully_connected_clock.tla} $SPEC
      mkdir -p $out/share
      LOG=$out/share/fully_connected_clock_increases_unless_twelve_failure.log
      EXIT=0
      tlc $SPEC -config ${./fully_connected_clock_increases_unless_twelve_failure.cfg} -workers $WORKERS > $LOG || EXIT=$?
      cat $LOG
      if [ $EXIT -ne 13 ]; then
        echo "expected TLC to exit 13 (IncreasesUnlessTwelve violated), got $EXIT"
        exit 1
      fi
      '';

in
  symlinkJoin
    { name = "all_specs";
      paths =
        [ twenty_four_hour_clock_implements_twelve_hour_clock
          twelve_hour_clock_implements_twenty_four_hour_clock
          minute_clock_implements_twelve_hour_clock
          twelve_hour_clock_implements_minute_clock
          twelve_hour_clock_implements_figure_eight
          twelve_hour_clock_cannot_complete_spurious_trace
          figure_eight_cannot_complete_spurious_trace_failure
          twelve_hour_clock_implements_fully_connected_clock
          fully_connected_clock_implements_twelve_hour_clock_failure
          fully_connected_clock_increases_unless_twelve_failure
        ];
    }
