# modules/my-options.nix
{lib, ...}: {
  options = {
    myOptions = {
      niri.enable = lib.mkEnableOption "Enable niri with all its dependencies";
    };
  };
}
