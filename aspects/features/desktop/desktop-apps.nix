let
  tui-timer =
    { pkgs, ... }:
    (pkgs.callPackage (
      {
        rustPlatform,
        fetchFromGitHub,
        pkg-config,
      }:
      rustPlatform.buildRustPackage {
        pname = "tui-timer";
        version = "0.1.0";
        src = fetchFromGitHub {
          owner = "nicbat";
          repo = "tui-timer";
          rev = "7d2dd212bb0b064e192adb1a2194c7dc89993d5a";
          hash = "sha256-LrmihbiZiWb+AeQ5wQvpYe0ynONhMBXDOcQ3u0sBlxU=";
        };
        cargoHash = "sha256-rKwe/7vHcoE8EANLt7QnuOfxr5olj7X9tr8AtXdjBsc=";
        nativeBuildInputs = [ pkg-config ];
      }
    ) { });
  desktop-apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      xdg-utils
      anki
      libnotify
      qalculate-gtk
      russ
      tuxedo
      (tui-timer pkgs)
      (makeDesktopItem {
        name = "wifitui";
        desktopName = "WiFi TUI";
        # TODO: make this properly use the terminal module
        exec = "${kitty}/bin/kitty --class wifitui -e ${wifitui}/bin/wifitui";
        icon = "applications-network";
        terminal = false;
        categories = [ "Network" ];
      })
    ];
  };
in
{
  aspects.generic.features.desktop-apps = desktop-apps;
}
