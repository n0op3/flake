let
  common-cleanup = {
    programs.nh.clean = {
      enable = true;
      extraArgs = "--delete-older-than 16d";
    };
  };
in
{
  aspects = {
    nixos.features.cleanup = {
      imports = [ common-cleanup ];
      boot.tmp.cleanOnBoot = true;
    };
    finix.features.cleanup = common-cleanup;
  };
}
