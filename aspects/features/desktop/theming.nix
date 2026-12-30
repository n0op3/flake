let
  common-theming = { inputs, pkgs, ... }: {
    hjem.users.rem.xdg.data.files."icons/Bibata-Modern-Ice".source =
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
  aspects = {
    nixos.features.theming = { inputs, pkgs, ... }: {
      imports = [ common-theming ];

      qt = {
        enable = true;
        platformTheme = "qt5ct";
        style = "kvantum";
      };
    };
    finix.features.theming = common-theming;
  };
}
