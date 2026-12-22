{ inputs, ... }: {
  imports = [ inputs.musnix.nixosModules.musnix ];

  services.pipewire = {
    alsa.enable = true;
    pulse.enable = true;
  };
  musnix.enable = true;
  services.pipewire = {
    alsa.support32Bit = true;
  };
}
