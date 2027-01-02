{
  aspects.finix.features.bootloader = { inputs, ... }: {
    imports = [ inputs.finix.nixosModules.limine ];
    programs.limine = {
      enable = true;
      efiSupport = true;
      settings = {
        timeout = 0;
        editor_enabled = true;
      };
      maxGenerations = 10;
    };
    boot.loader.efi.canTouchEfiVariables = true;
  };
}
