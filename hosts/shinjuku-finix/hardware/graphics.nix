{ config, pkgs, ... }: {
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
    kernelModule = "open";
    modesetting.enable = true;
    power.suspend.enable = true;
    prime = {
      offload.enable = true;
      offload.enableOffloadCmd = true;
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };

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
}
