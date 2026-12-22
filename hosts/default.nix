{ nixpkgs, ... }@inputs:
let
  mkHost =
    { hostName, system }:
    nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs system;
      };

      modules = [
        ./${hostName}
        {
          networking.hostName = hostName;
          nixpkgs.hostPlatform = system;
          nixpkgs.config.allowUnfree = true;
        }
      ];
    };
in
{
  nixosConfigurations = {
    shinjuku = mkHost {
      hostName = "shinjuku";
      system = "x86_64-linux";
    };
  };
}
