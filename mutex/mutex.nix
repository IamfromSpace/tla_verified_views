{
  runCommand,
  tlaplus18,
  symlinkJoin,
}:
let
  mutex_implements_process_view =
    runCommand
      "mutex_implements_process_view"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=mutex_implements_process_view.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./mutex_implements_process_view.tla} $SPEC
      cp -L ${./mutex_with_frame.tla} mutex_with_frame.tla
      cp -L ${./mutex.tla} mutex.tla
      cp -L ${./process_view.tla} process_view.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./mutex_implements_process_view.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  process_view_implements_mutex =
    runCommand
      "process_view_implements_mutex"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=process_view_implements_mutex.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./process_view_implements_mutex.tla} $SPEC
      cp -L ${./process_view.tla} process_view.tla
      cp -L ${./mutex_with_frame.tla} mutex_with_frame.tla
      cp -L ${./mutex.tla} mutex.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./process_view_implements_mutex.cfg} -workers $WORKERS | tee $out/share/$SPEC.log
      '';

  incorrect_mutex_implements_process_view_failure =
    runCommand
      "incorrect_mutex_implements_process_view_failure"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=mutex_implements_process_view.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./mutex_implements_process_view.tla} $SPEC
      cp -L ${./mutex_with_frame.tla} mutex_with_frame.tla
      cp -L ${./mutex.tla} mutex.tla
      cp -L ${./process_view.tla} process_view.tla
      mkdir -p $out/share
      LOG=$out/share/incorrect_mutex_implements_process_view_failure.log
      EXIT=0
      tlc $SPEC -config ${./incorrect_mutex_implements_process_view_failure.cfg} -workers $WORKERS > $LOG || EXIT=$?
      cat $LOG
      if [ $EXIT -ne 13 ]; then
        echo "expected TLC to exit 13 (temporal property violated), got $EXIT"
        exit 1
      fi
      '';

  process_view_implements_resting_process_view =
    runCommand
      "process_view_implements_resting_process_view"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=resting_process_view.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./resting_process_view.tla} $SPEC
      cp -L ${./process_view.tla} process_view.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./process_view_implements_resting_process_view.cfg} -workers $WORKERS | tee $out/share/process_view_implements_resting_process_view.log
      '';

  process_view_graph =
    runCommand
      "process_view_graph"
      {
        buildInputs = [ tlaplus18 ];
      }
      ''
      set -euo pipefail

      SPEC=resting_process_view.tla
      WORKERS=$(( $(nproc) * 3 / 4 ))
      cp -L ${./resting_process_view.tla} $SPEC
      cp -L ${./process_view.tla} process_view.tla
      mkdir -p $out/share
      tlc $SPEC -config ${./process_view_graph.cfg} -workers $WORKERS -dump dot,actionlabels $out/share/process_view.dot | tee $out/share/process_view_graph.log
      '';

in
  symlinkJoin
    { name = "all_specs";
      paths =
        [ mutex_implements_process_view
          process_view_implements_mutex
          incorrect_mutex_implements_process_view_failure
          process_view_implements_resting_process_view
          process_view_graph
        ];
    }
