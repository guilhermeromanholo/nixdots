{ self, ... }:
{
  flake.modules.nixos.workstation = {
    imports = with self.modules.nixos; [
      # System
      core
      podman
      openssh
      pipewire
      printing

      # Programs
      greeter
      umbriel
    ];
  };
}
