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
    finix.features.cleanup = {
      imports = [ common-cleanup ];
      finit.tmpfiles.clean.enable = true;
    };
  };
}
