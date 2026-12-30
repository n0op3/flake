let
  common-nix-settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    trusted-users = [
      "root"
      "@wheel"
    ];
  };
in
{
  flake.modules = {
    nixos.nix.nix = {
      daemon.enable = true;
      settings = common-nix-settings;
    };
    generic.finix-nix = {
      services.nix-daemon = {
        enable = true;
        settings = common-nix-settings;
      };
    };
  };
}
