let
  common-cleanup = {
    programs.nh.clean = {
      enable = true;
      extraArgs = "--delete-older-than 16d";
    };
  };
in
{
  flake.modules = {
    nixos.cleanup = {
      imports = [ common-cleanup ];
      boot.tmp.cleanOnBoot = true;
    };
    generic.finix-cleanup = common-cleanup;
  };
}
