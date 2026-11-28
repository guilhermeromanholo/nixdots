{ self, lib, ... }:
{
  flake.wrappers.fish = self.lib.mkWrapper "fish" (
    { pkgs, ... }: {
      runtimePkgs = with pkgs; [
        bat
        eza
        atuin
        zoxide
      ];

      shellAliases = {
        cd = "z";
        cat = lib.getExe pkgs.bat;
        ls = "${lib.getExe pkgs.eza} --icons --group-directories-first";
        ll = "${lib.getExe pkgs.eza} -l --icons --group-directories-first";
        la = "${lib.getExe pkgs.eza} -la --icons --group-directories-first";
      };

      configFile.content = ''
        eval "$(${lib.getExe pkgs.atuin} init fish)"
        eval "$(${lib.getExe pkgs.zoxide} init fish)"
      '';
    }
  );
}
