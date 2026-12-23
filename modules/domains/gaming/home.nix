{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    lutris-unwrapped
    heroic
    steamWithMillennium
    steam-run
    gamemode
    prismlauncher
    flightgear
    smassh
    protonplus
    protontricks
  ];
}
