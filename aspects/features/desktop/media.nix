let
  media-apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      sone
      mpv
      eog
      ffmpeg
      yt-dlp
      tork
      ffmpegthumbnailer
      file-roller
      scrcpy
      satty
      dragon-drop
    ];
  };
in
{
  aspects.generic.features.media-apps = media-apps;
}
