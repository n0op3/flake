{ pkgs, ... }: {
  hardware.uinput.enable = true;
  boot.kernelModules = [
    "uinput"
    "vhci-hcd"
  ];

  services.udev.packages = with pkgs; [
    vial
    qmk-udev-rules
  ];
}
