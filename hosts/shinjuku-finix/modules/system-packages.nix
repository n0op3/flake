{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    (btop.override { cudaSupport = true; })
    cloudflared
    util-linux
    # v4l-utils
    # droidcam
    vial
    imagemagick
    yazi
    vulkan-tools
    vulkan-loader
    powertop
    bandwhich
    wineWow64Packages.stable
    winetricks
  ];

  # programs.obs-studio = {
  #   enable = true;
  #   enableVirtualCamera = true;
  #   package = pkgs.obs-studio.override { cudaSupport = true; };
  #   plugins = with pkgs.obs-studio-plugins; [
  #     obs-vaapi
  #     obs-vkcapture # Game capture on Wayland
  #     wlrobs # Wayland window capture
  #   ];
  # };
}
