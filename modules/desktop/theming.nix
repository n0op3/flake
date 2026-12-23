{
  inputs,
  lib,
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
  ];

  programs.firefox = {
    enable = true;
    nativeMessagingHosts.packages = with pkgs; [
      pywalfox-native
    ];
  };

  qt = {
    enable = true;
    platformTheme = "qt5ct";
    style = "kvantum";
  };

  environment.variables.QT_QPA_PLATFORMTHEME = lib.mkForce "kvantum";
  environment.sessionVariables = {
    DOTNET_ROOT = "${pkgs.dotnet-sdk_10}/share/dotnet";
    DOTNET_ROOT_X64 = "${pkgs.dotnet-sdk_10}/share/dotnet";
  };

  hjem.users.n0op3.xdg.data.files."icons/default".source =
    "${pkgs.bibata-cursors}/share/icons/Bibata-Modern-Ice";
}
