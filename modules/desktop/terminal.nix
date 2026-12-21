{ pkgs, ... }:
let
  tui-timer = pkgs.callPackage ../nix/pkgs/tui-timer.nix { };
in
{
  home.packages = with pkgs; [
    kitty
    starship
    jj-starship
    stow
    microfetch
    onefetch
    tui-timer
  ];
}
