{ pkgs, ... }: {
  hardware.uinput.enable = true;
  boot.kernelModules = [
    "uinput"
    "vhci-hcd"
  ];

  hardware.opentabletdriver.enable = true;

  services.udev.packages = with pkgs; [
    vial
    qmk-udev-rules
  ];

  i18n.inputMethod = {
    type = "fcitx5";
    enable = true;
    fcitx5.addons = with pkgs; [
      fcitx5-mozc
      fcitx5-gtk
    ];
  };
}
