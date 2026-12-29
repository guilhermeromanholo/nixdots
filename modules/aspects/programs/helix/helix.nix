{
  flake.modules.maid.helix = { pkgs, ... }: {
    packages = with pkgs; [
      helix

      ty
      nixd
    ];

    file.xdg_config = {
      "helix/languages.toml" = ./languages.toml;
      "helix/config.toml" = toString ./config.toml;
    };
  };
}
