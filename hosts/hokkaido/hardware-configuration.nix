{ config, lib, pkgs, modulesPath, ... }: {
  boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "usbhid" "usb_storage" "sd_mod" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/4fa1b0c7-8004-4da1-8bd5-4d77a04fe7f6";
      fsType = "ext4";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/9206-6925";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };

  swapDevices = [ { device = "/dev/disk/by-uuid/69c1559f-33a7-4eda-b3f0-2111649dcf76"; } ];

  hardware.firmware = [
    pkgs.linux-firmware
    pkgs.sof-firmware
  ];
}
