let
  graphics-pkgs = { inputs, pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      gimp
      darktable
      inkscape
      krita
      figma-linux
      davinci-resolve
      kdePackages.kdenlive
      (pkgs.symlinkJoin {
        name = "blender";
        paths = [
          inputs.blender-bin.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          wrapProgram $out/bin/blender \
            --set __NV_PRIME_RENDER_OFFLOAD 1 \
            --set __NV_PRIME_RENDER_OFFLOAD_PROVIDER NVIDIA-G0 \
            --set __GLX_VENDOR_LIBRARY_NAME nvidia \
            --set __VK_LAYER_NV_optimus NVIDIA_only
        '';
      })
    ];
  };
in
{
  aspects.generic.features.graphics-design = graphics-pkgs;
}
