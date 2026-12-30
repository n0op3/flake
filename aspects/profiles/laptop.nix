{
  aspects.nixos.profiles.laptop =
    { aspects, ... }:
    {
      imports =
        with aspects.nixos;
        with aspects.nixos.features;
        [
          profiles.desktop
          bluetooth
          tlp
        ];
    };
  aspects.finix.profiles.laptop =
    { aspects, ... }:
    {
      imports =
        with aspects.finix;
        with aspects.finix.features;
        [
          profiles.desktop
          bluetooth
          tlp
        ];
    };
}
