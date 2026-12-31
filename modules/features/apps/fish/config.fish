if status is-interactive
  set -gx BAT_THEME "ansi"

  atuin init fish | source
  zoxide init fish | source

  alias cd  "z"
  alias cat "bat"
  alias ls  "eza --icons --group-directories-first"
  alias ll  "eza -l --icons --group-directories-first"
  alias la  "eza -la --icons --group-directories-first"
end
