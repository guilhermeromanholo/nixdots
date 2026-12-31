{ self, ... }:
{
  flake.modules.maid.helix =
    { pkgs, ... }:
    {
      imports = [ self.modules.maid.tinty ];

      packages = with pkgs; [
        ty
        nixd
        helix
      ];

      file.xdg_config = {
        "helix/config.toml".source = ./config.toml;
        "helix/languages.toml".source = ./languages.toml;
      };
    };
}
