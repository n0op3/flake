{
  pkgs,
  lib,
  nihonConfig,
  ...
}:
{
  config = lib.mkIf nihonConfig.gaming.enable {
    home.packages = with pkgs; [
      lutris-unwrapped
      heroic
      steamWithMillennium
      steam-run
      gamemode
      gamescope
      prismlauncher
      flightgear
      smassh
      protonplus
      protontricks
    ];
  };
}
