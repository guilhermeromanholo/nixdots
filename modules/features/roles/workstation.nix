{ self, ... }:
{
  flake.modules.nixos.workstation = {
    imports = with self.modules.nixos; [
      # Role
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
  };
}
