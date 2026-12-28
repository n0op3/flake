let
  common-cleanup = {
    boot.tmp.cleanOnBoot = true;
    programs.nh.clean = {
      enable = true;
      extraArgs = "--delete-older-than 16d";
    };
  };
in
{
  flake.modules = {
    nixos.cleanup = common-cleanup;
    generic.finix-cleanup = common-cleanup;
  };
}
