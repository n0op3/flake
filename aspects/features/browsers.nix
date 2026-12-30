let
  browser = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      firefox-bin
      ungoogled-chromium
      tor-browser
    ];
  };
in
{
  flake.modules.generic.browser = browser;
}
