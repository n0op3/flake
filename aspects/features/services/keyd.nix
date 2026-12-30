let
  keyd = {
    services.keyd = {
      enable = true;
      keyboards = {
        laptop = {
          ids = [ ];
          settings = {
            main = {
              capslock = "overload(meta, esc)";
              esc = "capslock";
            };
            alt = {
              h = "left";
              j = "down";
              k = "up";
              l = "right";
              a = "volumeup";
              z = "volumedown";
              x = "mute";
            };
          };
        };
      };
    };
  };
in
{
  flake.modules = {
    nixos.keyd = keyd;
    generic.finix-keyd = { inputs, ... }: {
      imports = [
        inputs.finix.nixosModules.keyd
        keyd
      ];
    };
  };
}
