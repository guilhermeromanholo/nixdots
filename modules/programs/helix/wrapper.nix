{ self, ... }:
{
  flake.wrappers.helix = self.lib.mkWrapper "helix" (
    { pkgs, ... }: {
      runtimePkgs = with pkgs; [
        ty
        nixd
        nixfmt
      ];

      settings = import ./_settings.nix;
      languages = import ./_languages.nix;
    }
  );
}
