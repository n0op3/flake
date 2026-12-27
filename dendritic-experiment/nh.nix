{
  flake.modules = {
    nixos.nh.programs.nh.enable = true;
    generic.finix-nh = { inputs, ... }: {
      imports = [ inputs.finix-community-modules.nixosModules.nh ];
      programs.nh.enable = true;
    };
  };
}
