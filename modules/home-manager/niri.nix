{
  config,
  lib,
  ...
}: {
  imprts = [
    ../options.nix
  ];
  config = lib.mkIf config.niri.enable {
    xdg.configFile."niri/config.kdl".source = ./dots/config.kdl;
    progras.swaylock.enable = true;
  };
}
