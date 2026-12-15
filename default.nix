let
  pkgs = import ./pinned.nix;

  clocks = pkgs.callPackage ./clocks/clocks.nix {};

  two_phase_commit = pkgs.callPackage ./two_phase_commit/two_phase_commit.nix {};
in
  pkgs.linkFarm "all_projects" [
    { name = "clocks"; path = clocks; }
    { name = "two_phase_commit"; path = two_phase_commit; }
  ]
