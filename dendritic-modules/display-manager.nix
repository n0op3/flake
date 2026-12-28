let
    greetd = { pkgs, ... }: {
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
      nixos.display-manager = greetd;
      generic.finix-display-manager = greetd;
  };
}
