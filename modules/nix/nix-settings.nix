{ pkgs, ... }: {
  nix.settings = {
    cores = 3;
    max-jobs = 4;

    experimental-features = [
      "nix-command"
      "flakes"
    ];

    trusted-users = [
      "root"
      "@wheel"
    ];
  };

  nixpkgs.config.allowUnfree = true;

  programs.nh.enable = true;

  environment.systemPackages = with pkgs; [
    nix-output-monitor
  ];

  programs.nix-ld.enable = true;
}
