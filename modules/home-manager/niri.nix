{
  myOptions,
  pkgs,
  lib,
  ...
}:
lib.mkIf myOptions.niri.enable
{
  xdg.configFile."niri/config.kdl".source = ./dots/config.kdl;
  programs.swaylock.enable = true;
  programs.waybar.enable = true;
  services.mako.enable = true;
  services.swayidle.enable = true;
  services.polkit-gnome.enable = true;
  home.packages = with pkgs; [
    swww
  ];
}
