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
  aspects.generic.features.messaging-apps = messaging-apps;
}
