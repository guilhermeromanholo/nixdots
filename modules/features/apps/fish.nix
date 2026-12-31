{ lib, ... }:
{
  flake.modules.maid.fish = { pkgs, ... }: {
    packages = with pkgs; [
      bat
      eza
      atuin
      zoxide
      ripgrep
    ];

    file.xdg_config."fish/config.fish".text = ''
      if status is-interactive
        set -gx BAT_THEME "ansi"

        ${lib.getExe pkgs.atuin} init fish | source
        ${lib.getExe pkgs.zoxide} init fish | source

        alias cd  "z"
        alias cat "${lib.getExe pkgs.bat}"
        alias ls  "${lib.getExe pkgs.eza} --icons --group-directories-first"
        alias ll  "${lib.getExe pkgs.eza} -l --icons --group-directories-first"
        alias la  "${lib.getExe pkgs.eza} -la --icons --group-directories-first"
      end
    '';
  };
}
