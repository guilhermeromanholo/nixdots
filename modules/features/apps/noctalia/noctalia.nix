{ self, ... }:
{
  flake.modules.maid.noctalia =
    { pkgs, ... }:
    {
      imports = [ self.modules.maid.tinty ];

      packages = with pkgs; [
        noctalia
      ];

      file.xdg_config."noctalia/config.toml".source = ./config.toml;
    };
}
