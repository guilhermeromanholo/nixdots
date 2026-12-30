{
  flake.modules.nixos.greeter = {
    services.displayManager.noctalia-greeter = {
      enable = true;
      settings.appearance.scheme = "Synced";
      settings.appearance.hide_logo = true;
    };
  };
}
