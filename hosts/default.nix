{ inputs, ... }:
let
  mkHost =
    { hostName, system }:
    inputs.nixpkgs.lib.nixosSystem {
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
  flake.nixosConfigurations = {
    shinjuku = mkHost {
      hostName = "shinjuku";
      system = "x86_64-linux";
    };
  };
}
