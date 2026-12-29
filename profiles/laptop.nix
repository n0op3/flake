{
  flake.modules.nixos.profile-laptop =
    { inputs, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        profile-desktop
        tlp
      ];
    };
  flake.modules.generic.finix-profile-laptop =
    { inputs, ... }:
    {
      imports = with inputs.self.modules.generic; [
        finix-profile-desktop
        finix-tlp
      ];
    };
}
