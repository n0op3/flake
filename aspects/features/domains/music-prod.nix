let
  music-pkgs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      lmms-full
      vital
      yabridge
      yabridgectl
      sfizz-ui
      audacity
      pipewire.jack
      calf
      noise-repellent
      lsp-plugins
      x42-plugins
      carla
      neural-amp-modeler-lv2
    ];
  };
in
{
  aspects = {
    nixos.features.music-prod = { inputs, pkgs, ... }: {
      imports = [
        inputs.musnix.nixosModules.musnix
        music-pkgs
      ];

      musnix.enable = true;

      services.pipewire.alsa.support32Bit = true;
    };
  };
}
