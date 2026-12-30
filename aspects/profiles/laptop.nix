{
  flake.modules.nixos.profile-laptop =
    { inputs, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        profile-desktop
        bluetooth
        tlp
      ];
    };
  flake.modules.generic.finix-profile-laptop =
    { inputs, ... }:
    {
      imports = with inputs.self.modules.generic; [
        finix-profile-desktop
        finix-bluetooth
        finix-tlp
      ];
    };
}
