{
  aspects.nixos.features.bluetooth = {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = false;
    };
  };
  aspects.finix.features.bluetooth =
    { inputs, ... }:
    {
      imports =
        with inputs.finix.nixosModules;
        with aspects.generic;
        [
          bluetooth
        ];
      services.bluetooth.enable = true;
    };
}
