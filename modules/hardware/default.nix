{
  config,
  lib,
  modulesPath,
  ...
}:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    ./power-management.nix
    ./filesystems.nix
    ./graphics.nix
  ];

  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "nvme"
    "usbhid"
    "rtsx_pci_sdmmc"
  ];
  # The Intel GPU must be up before Plymouth starts in the initrd. Otherwise
  # Plymouth renders on simpledrm and later has to hand the framebuffer over
  # to the real GPU driver while it is still running.
  boot.initrd.kernelModules = [ "i915" ];

  boot.kernelModules = [
    "kvm-intel"
    "kvm-intel"
    "v4l2loopback"
    "snd-aloop"
    "ntsync"
  ];
  boot.extraModulePackages = with config.boot.kernelPackages; [
    v4l2loopback
  ];

  hardware.enableAllFirmware = true;
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };
  services.blueman.enable = true;

  boot.kernelParams = [ "resume_offset=20641792" ];

  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
