{configs, pkgs, ...}

{
  services.desktopManager.cosmic.enable = true;
  services.displayManager.cosmic-greeter.enable = true;

  enviroment.sessionVariable.COSMIC_DATA_CONTROLL_ENABLED = 1;
  services.geoclue2.enable = true;

  enviroment.systemPackages = with pkgs; [
    cosmic-reader
  ]
}
