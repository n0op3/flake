{ pkgs, ... }:
{
  home.packages = with pkgs; [
    mpv
    eog
    ffmpeg
    yt-dlp
    ffmpegthumbnailer
    file-roller
    scrcpy
    satty
    dragon-drop
  ];
}
