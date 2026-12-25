{ inputs, ... }: {
  imports =
    with inputs.finix.nixosModules;
    with inputs.self.modules.generic;
    [
      keyd
      finix-keyd
    ];

  services.keyd.keyboards.laptop.ids = [ "k:05ac:0273:f2d1f5c2" ];

  # NOTE: this allows Hyprland to block the virtual keyd touchpad while typing
  environment.etc."libinput/local-overrides.quirks".text = ''
    [keyd virtual keyboard]
    MatchUdevType=keyboard
    MatchName=keyd virtual keyboard
    AttrKeyboardIntegration=internal
  '';
}
