let
  desktop-apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      anki
      libnotify
      qalculate-gtk
      (makeDesktopItem {
        name = "iwmenu";
        desktopName = "Networks";
        exec = "${iwmenu}/bin/iwmenu --launcher rofi";
        icon = "applications-network";
        terminal = false;
        categories = [ "Network" ];
      })
    ];
  };
in
{
  flake.modules.generic.desktop-apps = desktop-apps;
}
