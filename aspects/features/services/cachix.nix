let
  common-cachix = { pkgs, ... }: { environment.systemPackages = with pkgs; [ cachix ]; };
  nix-settings = {
    substituters = [
      "https://ezkea.cachix.org"
      "https://hyprland.cachix.org"
      "https://cache.nixos-cuda.org"
    ];
    trusted-substituters = [ "https://hyprland.cachix.org" ];
    trusted-public-keys = [
      "ezkea.cachix.org-1:ioBmUbJTZIKsHmWWXPe1FSFbeVe+afhfgqgTSNd34eI="
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
    ];
  };
in
{
  aspects = {
    nixos.features.cachix = {
      imports = [ common-cachix ];
      nix.settings = nix-settings;
    };
    finix.features.cachix = { lib, ... }: {
      imports = [ common-cachix ];
      services.nix-daemon.settings = lib.mkMerge [
        nix-settings
        {
          substituters = [ "https://finix.cachix.org" ];
          trusted-public-keys = [ "finix.cachix.org-1:0ejikHDeCp0UErsduUUHcg9IJczY2/h2e5132Z/As/c=" ];
        }
      ];
    };
  };
}
