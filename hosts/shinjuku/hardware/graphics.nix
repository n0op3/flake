{
  config,
  lib,
  pkgs,
  ...
}:
{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      nvidia-vaapi-driver
    ];
  };

  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.new_feature;
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = true;
    open = true;
    nvidiaSettings = false;
    prime = {
      offload.enable = true;
      offload.enableOffloadCmd = true;
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };

  environment.sessionVariables.AQ_DRM_DEVICES = "/dev/dri/igpu:/dev/dri/dgpu";

  services.udev.extraRules = ''
    SUBSYSTEM=="drm", KERNEL=="card*", KERNELS=="0000:00:02.0", SYMLINK+="dri/igpu"
    SUBSYSTEM=="drm", KERNEL=="card*", KERNELS=="0000:01:00.0", SYMLINK+="dri/dgpu"
  '';

  boot.extraModprobeConfig = ''
    options nvidia_modeset vblank_sem_control=0
    options v4l2loopback devices=2 video_nr=1,10 card_label="OBS Cam,droidcam" exclusive_caps=1,1
  '';

  # On this hybrid Intel/NVIDIA machine udev coldplug loads the NVIDIA DRM
  # stack early in stage 2, while Plymouth is still running. If an external
  # display is attached to the dGPU, Plymouth tries to take over the freshly
  # registered NVIDIA DRM device and can wedge during the framebuffer handoff.
  # That blocks plymouth-quit and leaves the display manager unable to open the
  # card. Keep NVIDIA out of the early coldplug path, then load it explicitly
  # after Plymouth has exited but before the display manager starts.
  boot.blacklistedKernelModules = [
    "nvidia"
    "nvidia_modeset"
    "nvidia_drm"
    "nvidia_uvm"
  ];

  boot.kernelModules = {
    nvidia = lib.mkForce false;
    nvidia_modeset = lib.mkForce false;
    nvidia_drm = lib.mkForce false;
    nvidia_uvm = lib.mkForce false;
  };

  systemd.services.nvidia-late-load = {
    description = "Load the NVIDIA DRM stack after Plymouth has exited";
    wantedBy = [ "display-manager.service" ];
    before = [ "display-manager.service" ];
    after = [ "plymouth-quit-wait.service" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.kmod}/bin/modprobe -a nvidia_drm nvidia_uvm";
    };
  };

  services.xserver.videoDrivers = [
    "modesetting"
    "nvidia"
  ];
}
