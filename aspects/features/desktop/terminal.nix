{
  flake.modules.generic.terminal = { inputs, pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      kitty
    ];
  };
}
