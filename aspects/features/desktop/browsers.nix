let
  browsers = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      firefox-bin
      ungoogled-chromium
      tor-browser
    ];
  };
in
{
  aspects.generic.features.browsers = browsers;
}
