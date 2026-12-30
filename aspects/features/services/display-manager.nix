let
  display-manager = { pkgs, ... }: {
    services.greetd = {
      enable = true;
      settings = {
        default_session = {
          user = "greeter";
          command = "${pkgs.tuigreet}/bin/tuigreet --remember";
        };
      };
    };
  };
in
{
  flake.modules = {
    nixos.display-manager = display-manager;
    generic.finix-display-manager = { inputs, ... }: {
      imports = [
        inputs.finix.nixosModules.greetd
        display-manager
      ];
    };
  };
}
