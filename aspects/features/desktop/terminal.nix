{
  aspects.generic.features.terminal = { inputs, pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      kitty
    ];
  };
}
