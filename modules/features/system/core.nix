{
  flake.modules.nixos.core = {
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    services.fwupd.enable = true;
    hardware.enableRedistributableFirmware = true;

    time.timeZone = "America/Sao_Paulo";
    i18n.defaultLocale = "pt_BR.UTF-8";

    networking = {
      networkmanager = {
        enable = true;
        dns = "none";
      };

      nameservers = [
        "9.9.9.9"
        "149.112.112.112"
      ];
    };

    nix.settings = {
      # Optimise store creating hard
      # links for identical contents
      auto-optimise-store = true;

      # Allow wheel users to access
      # nix daemon
      trusted-users = [ "@wheel" ];

      # Enable flakes
      # Enable nix-command for nix run, ...
      experimental-features = [
        "flakes"
        "nix-command"
      ];
    };

    # Automatically run the optimiser
    nix.optimise.automatic = true;

    # Garbage collector for older
    # generations
    nix.gc = {
      automatic = true;
      randomizedDelaySec = "24h";
      options = "--delete-older-than 3d";
    };
  };
}
