{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    signal-desktop
    simplex-chat-desktop
    vesktop
    element-desktop
  ];
}
