{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    (makeDesktopItem {
      name = "iwmenu";
      desktopName = "Networks";
      exec = "${iwmenu}/bin/iwmenu --launcher rofi";
      icon = "applications-network";
      terminal = false;
      categories = [ "Network" ];
    })
  ];
}
