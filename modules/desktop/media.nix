{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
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
}
