export DD_SITE="datadoghq.eu"

if command -v pup &>/dev/null; then
  _pup_comp="${XDG_CACHE_HOME:-$HOME/.cache}/pup-completions.zsh"
  if [[ ! -f "$_pup_comp" || "$(command -v pup)" -nt "$_pup_comp" ]]; then
    pup completions zsh >| "$_pup_comp" 2>/dev/null
    zcompile "$_pup_comp" 2>/dev/null
  fi
  _pup() {
    unfunction _pup
    source "${XDG_CACHE_HOME:-$HOME/.cache}/pup-completions.zsh"
    _pup "$@"
  }
  compdef _pup pup
  unset _pup_comp
fi
