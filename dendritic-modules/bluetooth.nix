let
  common-bluetooth = {
    services.bluetooth.enable = true;
  };
in
{
  flake.modules.nixos.bluetooth = common-bluetooth;
  flake.modules.generic.finix-bluetooth =
    { inputs, ... }:
    {
      imports =
        with inputs.finix.nixosModules;
        with inputs.self.modules.generic;
        [
          bluetooth
          common-bluetooth
        ];
    };
}
