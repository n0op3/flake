{
  config,
  lib,
  modulesPath,
  pkgs,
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
    "lenovo-legion-module"
  ];
  boot.extraModulePackages = with config.boot.kernelPackages; [
    lenovo-legion-module
    v4l2loopback
  ];

  environment.systemPackages = with pkgs; [
    lenovo-legion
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
