let
  gaming = { inputs, pkgs, ... }: {
    imports = [ inputs.aagl.nixosModules.default ];

    programs.gamescope.enable = true;

    nix.settings = inputs.aagl.nixConfig;
    programs.anime-game-launcher.enable = true;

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
  };
in
{
  flake.modules.nixos.gaming = gaming;
}
