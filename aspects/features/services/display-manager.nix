let
  display-manager = { pkgs, lib, ... }: {
    services.greetd = {
      enable = true;
      settings = {
        terminal.vt = 1;
        default_session = {
          command = "${lib.getExe pkgs.tuigreet} --remember";
        };
      };
    };
    services.getty.ttys = [
      "tty2"
      "tty3"
      "tty4"
      "tty5"
      "tty6"
    ];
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
      finit.runlevel = 3;
    };
  };
}
