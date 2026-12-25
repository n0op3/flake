{
  config,
  lib,
  utils,
  pkgs,
  ...
}:
{
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "usbhid"
    "usb_storage"
    "sd_mod"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];
  boot.kernelParams = [
    "hid_apple.swap_fn_leftctrl=1"
    "hid_apple.swap_opt_cmd=1"
  ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/4fa1b0c7-8004-4da1-8bd5-4d77a04fe7f6";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/9206-6925";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };

  boot.resumeDevice = "PARTUUID=f3e7764b-cfee-4057-b80b-3096d9c43880";
  swapDevices = [ { device = "/dev/disk/by-uuid/69c1559f-33a7-4eda-b3f0-2111649dcf76"; } ];

  boot.initrd.finit.tasks.resume = {
    conditions = config.providers.devices.settled;
    script = ''
      spec="${config.boot.resumeDevice}"
      i=0
      while [ "$i" -lt 100 ]; do
        if dev=$(findfs "$spec"); then
          cat "/sys/class/block/$(basename "$dev")/dev" > /sys/power/resume || true
          exit 0
        fi
        i=$((i + 1))
        sleep 0.1
      done
      echo "resume device $spec not found" >&2
      exit 0
    '';
  };

  boot.initrd.finit.tasks."mount-${utils.escapePath "/"}".conditions = lib.mkAfter [
    "task/resume/success"
  ];

  hardware.firmware = [
    pkgs.linux-firmware
    pkgs.sof-firmware
  ];
}
