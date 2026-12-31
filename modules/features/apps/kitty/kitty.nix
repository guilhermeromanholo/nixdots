{
  flake.modules.maid.kitty =
    { pkgs, ... }:
    {
      packages = with pkgs; [
        kitty
      ];

      file.xdg_config."kitty/kitty.conf".source = ./kitty.conf;
    };
}
