{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    unityhub
    godot
    roslyn-ls
    dotnet-sdk_10
  ];
}
