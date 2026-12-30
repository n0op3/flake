let
  generic-modules = { inputs, ... }: {
    imports = with inputs.self.modules.generic; [
      browser
      terminal
      desktop-apps
      media-apps
      document-editors
      messaging-apps
    ];
  };
in
{
  flake.modules.nixos.profile-desktop =
    { inputs, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        generic-modules

        profile-base
        display-manager
        audio
        hyprland
        theming
        keyd
      ];
    };

  flake.modules.generic.finix-profile-desktop =
    { inputs, ... }:
    {
      imports = with inputs.self.modules.generic; [
        generic-modules

        finix-profile-base
        finix-display-manager
        finix-hyprland
        finix-theming
        finix-audio
        finix-keyd
      ];
    };
}
