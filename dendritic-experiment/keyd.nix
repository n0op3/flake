let
  keyd = {
    enable = true;
    keyboards = {
      laptop = {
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
in
{
  flake.modules = {
    nixos.keyd = { ... }: {
      services.keyd = keyd;
    };
    generic.finix-keyd = { inputs, ... }: {
      imports = [ inputs.finix.nixosModules.keyd ];
      services.keyd = keyd;
    };
  };
}
