let
  messaging-apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      signal-desktop
      simplex-chat-desktop
      vesktop
      element-desktop
    ];
  };
in
{
  flake.modules.generic.messaging-apps = messaging-apps;
}
