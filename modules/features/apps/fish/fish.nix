{ self, ... }:
{
  flake.modules.maid.fish =
    { pkgs, ... }:
    {
      imports = [ self.modules.maid.tinty ];

      packages = with pkgs; [
        bat
        eza
        atuin
        zoxide
        ripgrep
      ];

      file.xdg_config."fish/config.fish".source = ./config.fish;
    };
}
