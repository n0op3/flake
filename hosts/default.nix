{ inputs, config, ... }:
let
  mkNixOSHost =
    { hostName, system }:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs system;
        inherit (config) aspects;
      };

      modules = [
        inputs.hjem.nixosModules.default
        ./${hostName}
        { nixpkgs.overlays = config.aspects.overlays; }
        {
          networking.hostName = hostName;
          nixpkgs.hostPlatform = system;
          nixpkgs.config.allowUnfree = true;
        }
      ];
    };
  mkFinixHost =
    { hostName, system }:
    let
      pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
        overlays = config.aspects.overlays;
      };
    in
    inputs.finix.lib.finixSystem {
      inherit (pkgs) lib;
      specialArgs = {
        inherit inputs system;
        inherit (config) aspects;
      };

      modules = [
        { nixpkgs.pkgs = inputs.nixpkgs.lib.mkDefault pkgs; }
        { networking.hostName = hostName; }
        inputs.hjem.finixModules.default
        ./${hostName}
      ];
    };
in
{
  flake.nixosConfigurations = {
    shinjuku = mkNixOSHost {
      hostName = "shinjuku";
      system = "x86_64-linux";
    };

    shinjuku-finix = mkFinixHost {
      hostName = "shinjuku-finix";
      system = "x86_64-linux";
    };

    hokkaido = mkFinixHost {
      hostName = "hokkaido";
      system = "x86_64-linux";
    };
  };
}
