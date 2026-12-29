let
  generic-modules = { inputs, ... }: {
    imports = with inputs.self.modules.generic; [
      display-manager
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
        hyprland
        theming
        keyd
      ];
    };

  flake.modules.generic.finix-profile-desktop =
    { inputs, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        generic-modules

        finix-profile-base
        finix-hyprland
        finix-theming
        finix-keyd
      ];
    };
}
