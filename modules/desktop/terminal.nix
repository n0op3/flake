{ inputs, pkgs, ... }:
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
    file
    vim
    wget
    fzf
    ripgrep
    inputs.kawaru.packages.${pkgs.stdenv.hostPlatform.system}.default
    lsd
    zoxide
    bat
    tmux
    unzip
    duf
    gdu
    trash-cli
    usbutils
    smartmontools
    tree
    man-pages
    man-pages-posix
    tldr
    zip
    killall
    efibootmgr
  ];
}
