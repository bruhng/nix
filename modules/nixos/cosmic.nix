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
}
