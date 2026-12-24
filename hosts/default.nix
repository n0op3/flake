{ inputs, ... }:
let
  mkNixOSHost =
    { hostName, system }:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs system;
      };

      modules = [
        inputs.hjem.nixosModules.default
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

      modules = with inputs.finix.nixosModules; [
        { nixpkgs.pkgs = inputs.nixpkgs.lib.mkDefault pkgs; }
        inputs.hjem.finixModules.default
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
        regreet
        pipewire
        wireplumber
        rtkit
        mango
        eudev
        hyprland
        dconf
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
