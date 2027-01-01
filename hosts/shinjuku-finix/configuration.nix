{
  time.timeZone = "Europe/Warsaw";
  services.getty.enable = true;
  services.greetd.settings.terminal.vt = 1;
  services.getty.ttys = [
    "tty2"
    "tty3"
    "tty4"
    "tty5"
    "tty6"
  ];
  # bootloader
  programs.limine.enable = true;
  programs.limine.efiSupport = true;
  programs.limine.settings.editor_enabled = true;
  programs.limine.settings.wallpaper = [ ];
  programs.limine.maxGenerations = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  # root shell on the console when stage 1 fails
  boot.initrd.emergencyAccess = true;
  programs.sudo.enable = true;
}
