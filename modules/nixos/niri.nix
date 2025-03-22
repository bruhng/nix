{pkgs, ...}: {
  imports = [
    ./greeter.nix
  ];
  programs.niri.enable = true;
  greeter.session = "${pkgs.niri}";
  environment.systemPackages = with pkgs; [
    alacritty
  ];
}
