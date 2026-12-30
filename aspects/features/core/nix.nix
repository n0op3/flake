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
  aspects = {
    nixos.features.nix.nix = {
      daemon.enable = true;
      settings = common-nix-settings;
    };
    finix.features.nix = {
      services.nix-daemon = {
        enable = true;
        settings = common-nix-settings;
      };
    };
  };
}
