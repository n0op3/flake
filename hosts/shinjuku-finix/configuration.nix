{
  time.timeZone = "Europe/Warsaw";

  # bootloader (TODO: move to 'profiles.base')
  programs.limine.enable = true;
  programs.limine.efiSupport = true;
  programs.limine.settings.editor_enabled = true;
  programs.limine.settings.wallpaper = [ ];
  programs.limine.maxGenerations = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  # root shell on the console when stage 1 fails
  # TODO: remove once stable
  boot.initrd.emergencyAccess = true;
}
