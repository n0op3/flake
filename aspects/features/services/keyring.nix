let
  common-keyring = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ seahorse ];
  };
in
{
  aspects = {
    nixos.features.keyring = {
      imports = [ common-keyring ];
      security.pam.services = {
        greetd.enableGnomeKeyring = true;
      };
      services.gnome.gnome-keyring.enable = true;
    };
    finix.features.keyring = { inputs, ... }: {
      imports = [
        inputs.finix.nixosModules.gnome-keyring
        common-keyring
      ];
      programs.gnome-keyring.enable = true;
    };
  };
}
