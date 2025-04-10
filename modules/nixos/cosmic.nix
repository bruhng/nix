{
  configs,
  pkgs,
  ...
}: {
  services.desktopManager.cosmic.enable = true;
  services.displayManager.cosmic-greeter = {
    enable = true;
  };

  environment.sessionVariables.COSMIC_DATA_CONTROLL_ENABLED = 1;
  services.geoclue2.enable = true;
  systemd.packages = [pkgs.observatory];
  systemd.services.monitord.wantedBy = ["multi-user.target"];

  environment.systemPackages = with pkgs; [
    cosmic-reader
    observatory
  ];
}
