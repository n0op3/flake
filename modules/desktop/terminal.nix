{ pkgs, ... }:
let
  tui-timer = pkgs.callPackage ../nix/pkgs/tui-timer.nix { };
in
{
  environment.systemPackages = with pkgs; [
    kitty
    starship
    jj-starship
    stow
    microfetch
    onefetch
    tui-timer
  ];
}
