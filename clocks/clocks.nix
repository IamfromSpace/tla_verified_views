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

  twenty_four_hour_clock_implements_hour_graph =
    runCommand
      "twenty_four_hour_clock_implements_hour_graph"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=twenty_four_hour_clock_implements_hour_graph.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./twenty_four_hour_clock_implements_hour_graph.tla} $SPEC
      cp -L ${./twenty_four_hour_clock_with_frame.tla} twenty_four_hour_clock_with_frame.tla
      cp -L ${./twenty_four_hour_clock.tla} twenty_four_hour_clock.tla
      cp -L ${./hour_graph.tla} hour_graph.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./twenty_four_hour_clock_implements_hour_graph.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  hour_graph_implements_twenty_four_hour_clock =
    runCommand
      "hour_graph_implements_twenty_four_hour_clock"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=hour_graph_implements_twenty_four_hour_clock.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./hour_graph_implements_twenty_four_hour_clock.tla} $SPEC
      cp -L ${./hour_graph.tla} hour_graph.tla
      cp -L ${./twenty_four_hour_clock_with_frame.tla} twenty_four_hour_clock_with_frame.tla
      cp -L ${./twenty_four_hour_clock.tla} twenty_four_hour_clock.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./hour_graph_implements_twenty_four_hour_clock.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  minute_clock_implements_hour_graph =
    runCommand
      "minute_clock_implements_hour_graph"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=minute_clock_implements_hour_graph.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./minute_clock_implements_hour_graph.tla} $SPEC
      cp -L ${./minute_clock_with_frame.tla} minute_clock_with_frame.tla
      cp -L ${./minute_clock.tla} minute_clock.tla
      cp -L ${./hour_graph.tla} hour_graph.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./minute_clock_implements_hour_graph.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  hour_graph_implements_minute_clock =
    runCommand
      "hour_graph_implements_minute_clock"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=hour_graph_implements_minute_clock.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./hour_graph_implements_minute_clock.tla} $SPEC
      cp -L ${./hour_graph.tla} hour_graph.tla
      cp -L ${./minute_clock_with_frame.tla} minute_clock_with_frame.tla
      cp -L ${./minute_clock.tla} minute_clock.tla
      cp -L ${stuttering} Stuttering.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./hour_graph_implements_minute_clock.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  hour_graph_implements_figure_eight =
    runCommand
      "hour_graph_implements_figure_eight"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=hour_graph_implements_figure_eight.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./hour_graph_implements_figure_eight.tla} $SPEC
      cp -L ${./hour_graph_with_frame.tla} hour_graph_with_frame.tla
      cp -L ${./hour_graph.tla} hour_graph.tla
      cp -L ${./figure_eight.tla} figure_eight.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./hour_graph_implements_figure_eight.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  hour_graph_cannot_complete_spurious_trace =
    runCommand
      "hour_graph_cannot_complete_spurious_trace"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=hour_graph_cannot_complete_spurious_trace.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./hour_graph_cannot_complete_spurious_trace.tla} $SPEC
      cp -L ${./hour_graph_with_frame.tla} hour_graph_with_frame.tla
      cp -L ${./hour_graph.tla} hour_graph.tla
      cp -L ${./figure_eight.tla} figure_eight.tla
      cp -L ${../helpers/trace_validator.tla} trace_validator.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./hour_graph_cannot_complete_spurious_trace.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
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

in
  symlinkJoin
    { name = "all_specs";
      paths =
        [ twenty_four_hour_clock_implements_hour_graph
          hour_graph_implements_twenty_four_hour_clock
          minute_clock_implements_hour_graph
          hour_graph_implements_minute_clock
          hour_graph_implements_figure_eight
          hour_graph_cannot_complete_spurious_trace
          figure_eight_cannot_complete_spurious_trace_failure
        ];
    }
