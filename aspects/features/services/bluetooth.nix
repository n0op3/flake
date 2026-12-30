{
  flake.modules.nixos.bluetooth = {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = false;
    };
  };
  flake.modules.generic.finix-bluetooth =
    { inputs, ... }:
    {
      imports =
        with inputs.finix.nixosModules;
        with inputs.self.modules.generic;
        [
          bluetooth
        ];
      services.bluetooth.enable = true;
    };
}
