{ self, ... }:
{
  flake.modules.nixos.laptop = {
    imports = with self.modules.nixos; [
      # Role
      workstation

      # Service
      power
      bluetooth
    ];
  };
}
