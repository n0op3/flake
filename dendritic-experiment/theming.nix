let
  common-theming = { inputs, pkgs, ... }: {
    hjem.users.n0op3.xdg.data.files."icons/Bibata-Modern-Ice".source =
      "${pkgs.bibata-cursors}/share/icons/Bibata-Modern-Ice";

    environment.systemPackages = with pkgs; [
      pywal16
      pywalfox-native
      inputs.themecord.packages.${pkgs.stdenv.hostPlatform.system}.default
      bibata-cursors
      cava
      nwg-look
      (rofi.override { plugins = [ rofi-emoji ]; })
      libsForQt5.qtstyleplugin-kvantum
      qt6Packages.qtstyleplugin-kvantum
    ];
  };
in
{
  flake.modules = {
    nixos.theming = { inputs, pkgs, ... }: {
      imports = [ common-theming ];

      qt = {
        enable = true;
        platformTheme = "qt5ct";
        style = "kvantum";
      };
    };
    generic.finix-theming = pkgs: (common-theming pkgs);
  };
}
