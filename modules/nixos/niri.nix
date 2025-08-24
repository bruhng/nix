{
  config,
  pkgs,
  lib,
  ...
}:
lib.mkIf config.myOptions.niri.enable
{
  services.displayManager.ly = {
    x11Support = false;
    enable = true;
  };
  programs.niri.enable = true;
  environment.systemPackages = with pkgs; [
    ghostty
    fuzzel
  ];
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.swaylock = {};
}
