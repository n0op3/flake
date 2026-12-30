{
  aspects = {
    nixos.features.nh.programs.nh.enable = true;
    finix.features.nh = { inputs, ... }: {
      imports = [ inputs.finix-community-modules.nixosModules.nh ];
      programs.nh.enable = true;
    };
  };
}
