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
  flake.modules.generic.display-manager = display-manager;
}
