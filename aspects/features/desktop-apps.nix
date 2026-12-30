let
  desktop-apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      anki
      libnotify
      qalculate-gtk
    ];
  };
in
{
  flake.modules.generic.desktop-apps = desktop-apps;
}
