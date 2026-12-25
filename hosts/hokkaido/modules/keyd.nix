{ inputs, ... }: {
  imports =
    with inputs.finix.nixosModules;
    with inputs.self.modules.generic;
    [
      keyd
      finix-keyd
    ];

  services.keyd.keyboards.laptop.ids = [ "k:05ac:0273:f2d1f5c2" ];
}
