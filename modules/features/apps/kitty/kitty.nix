{ self, ... }:
{
  flake.modules.maid.kitty =
    { pkgs, ... }:
    {
      imports = [ self.modules.maid.tinty ];

      packages = with pkgs; [
        kitty
      ];

      file.xdg_config."kitty/kitty.conf".source = ./kitty.conf;
    };
}
