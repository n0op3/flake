let
  generic-modules = { aspects, ... }: {
    imports = with aspects.generic.features; [
      browsers
      terminal
      desktop-apps
      media-apps
      document-editors
      messaging-apps
    ];
  };
in
{
  aspects.nixos.profiles.desktop =
    { aspects, ... }:
    {
      imports =
        with aspects.nixos;
        with aspects.nixos.features;
        [
          generic-modules

          profiles.base
          display-manager
          audio
          hyprland
          theming
          keyd
        ];
    };

  aspects.finix.profiles.desktop =
    { aspects, ... }:
    {
      imports =
        with aspects.finix;
        with aspects.finix.features;
        [
          generic-modules

          profiles.base
          display-manager
          hyprland
          theming
          audio
          keyd
        ];
    };
}
