{
  inputs,
  pkgs,
  ...
}:
{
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

  # programs.firefox = {
  #   enable = true;
  #   nativeMessagingHosts.packages = with pkgs; [
  #     pywalfox-native
  #   ];
  # };

  # qt = {
  #   enable = true;
  #   platformTheme = "qt5ct";
  #   style = "kvantum";
  # };

  hjem.users.n0op3.xdg.data.files."icons/Bibata-Modern-Ice".source =
    "${pkgs.bibata-cursors}/share/icons/Bibata-Modern-Ice";
}
