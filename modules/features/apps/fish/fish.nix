{
  flake.modules.maid.fish =
    { pkgs, ... }:
    {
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
