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
      firmware

      # Programs
      # greeter
      umbriel

      # Service
      podman
      openssh
      pipewire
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
