{ pkgs, ... }: {
  home.packages = with pkgs; [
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
}
