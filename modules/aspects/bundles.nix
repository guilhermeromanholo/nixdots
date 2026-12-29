{ self, ... }:
{
  flake.modules.nixos = with self.modules.nixos; {
    base.imports = [
      nix
      locale
      network
    ];

    workstation.imports = [
      base

      # System
      boot
      audio
      firmware

      # Service
      podman
      openssh
      printing
    ];

    laptop.imports = [
      workstation

      # Service
      power
      bluetooth
    ];
  };
}
