let
  display-manager = { pkgs, ... }: {
    services.greetd = {
      enable = true;
      settings = {
        terminal.vt = 1;
        default_session = {
          user = "greeter";
          command = "${pkgs.tuigreet}/bin/tuigreet --remember";
        };
      };
    };
  };
in
{
  aspects = {
    nixos.features.display-manager = display-manager;
    finix.features.display-manager = { inputs, ... }: {
      imports = [
        inputs.finix.nixosModules.greetd
        display-manager
      ];
    };
  };
}
