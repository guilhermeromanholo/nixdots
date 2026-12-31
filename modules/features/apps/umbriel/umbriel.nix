{ self, ... }:
{
  flake.modules.nixos.umbriel = {
    programs.umbriel.enable = true;
    hardware.graphics.enable = true;

    maid.sharedModules = [ self.modules.maid.umbriel ];
  };

  flake.modules.maid.umbriel = {
    imports = with self.modules.maid; [
      kitty
      noctalia
      tinty
    ];

    file.xdg_config."umbriel/config.toml".source = ./config.toml;
  };
}
