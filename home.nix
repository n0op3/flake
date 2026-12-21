{
  config,
  pkgs,
  ...
}:
{
  home.stateVersion = "25.11";

  imports = [
    ./modules/domains/home.nix
    ./modules/desktop/home.nix
  ];

  manual = {
    manpages.enable = false;
    html.enable = false;
    json.enable = false;
  };
}
