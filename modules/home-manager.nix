{ config, inputs, system, settings, ... }:
{
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.extraSpecialArgs = {
    inherit inputs system settings;
    nihonConfig = config.nihonConfig;
  };
  home-manager.users.${settings.username} = ../home.nix;
}
