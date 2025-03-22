{pkgs, ...}: {
  imports = [
    ./greeter.nix
  ];
  greeter.session = "${pkgs.niri}/bin/niri-session";
  programs.niri.enable = true;
}
