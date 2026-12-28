{ inputs, ... }:
let
  mkNixOSHost =
    { hostName, system }:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs system;
      };

      modules = with inputs.self.modules.nixos; [
        inputs.hjem.nixosModules.default
        nh
        nix
        cleanup
        ./${hostName}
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
      };
    in
    inputs.finix.lib.finixSystem {
      inherit (pkgs) lib;
      specialArgs = { inherit inputs system; };

      modules =
        with inputs.finix.nixosModules;
        with inputs.finix-community-modules.nixosModules;
        with inputs.self.modules.generic;
        [
          { nixpkgs.pkgs = inputs.nixpkgs.lib.mkDefault pkgs; }
          inputs.hjem.finixModules.default
          finix-nh
          finix-nix
          finix-cleanup
          ./${hostName}
          { networking.hostName = hostName; }
          nix-daemon
          chronyd
          openssh
          sysklogd
          limine
          sudo
          polkit
          getty
          bash
          dhcpcd
          iwd
          bluetooth
          eudev
        ];
    };
in
{
  flake.nixosConfigurations = {
    shinjuku = mkNixOSHost {
      hostName = "shinjuku";
      system = "x86_64-linux";
    };

    hokkaido = mkFinixHost {
      hostName = "hokkaido";
      system = "x86_64-linux";
    };
  };
}
