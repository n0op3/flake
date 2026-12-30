let
  common-keyring = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ seahorse ];
  };
in
{
  flake.modules = {
    nixos.keyring = {
      imports = [ common-keyring ];
      security.pam.services = {
        greetd.enableGnomeKeyring = true;
      };
      services.gnome.gnome-keyring.enable = true;
    };
    generic.finix-keyring = {
      imports = [ common-keyring ];
      programs.gnome-keyring.enable = true;
    };
  };
}
