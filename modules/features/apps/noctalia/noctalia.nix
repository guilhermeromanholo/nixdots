{
  flake.modules.maid.noctalia = { pkgs, ... }: {
    packages = with pkgs; [
      noctalia
    ];

    file.xdg_config."noctalia/config.toml".source = ./config.toml;
  };
}
