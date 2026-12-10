# Ghostty
if [[ -n "$GHOSTTY_RESOURCES_DIR" ]]; then
  source "${GHOSTTY_RESOURCES_DIR}/shell-integration/zsh/ghostty-integration"
fi

# Environment
export EDITOR="nvim"
export VISUAL="nvim"
export CLICOLOR=1
WORDCHARS=${WORDCHARS//\/}

export PATH="/Library/Frameworks/Python.framework/Versions/3.11/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# Aliases
alias E='exit'
alias vim='nvim'
alias ls='ls -G'
alias c4='clang++ -std=c++20'

# Привязка Alt/Option + Backspace к удалению слова назад
bindkey '^[^?' backward-kill-word
bindkey '^[^H' backward-kill-word

# Proxy & CLI
alias ip='curl -s https://ipinfo.io'
alias ipp='curl -s --socks5-hostname 127.0.0.1:2080 https://ipinfo.io'
t3() {
  local proxy="http://127.0.0.1:2080"
  HTTP_PROXY="$proxy" \
  HTTPS_PROXY="$proxy" \
  ALL_PROXY="$proxy" \
  NO_PROXY="127.0.0.1,localhost,::1" \
  NODE_USE_ENV_PROXY=1 \
  nohup "/Applications/T3 Code (Beta).app/Contents/MacOS/T3 Code (Beta)" \
    --proxy-server="$proxy" \
    --proxy-bypass-list="localhost;127.0.0.1;[::1]" \
    >/dev/null 2>&1 &!
}

agy() {
  local proxy="socks5h://127.0.0.1:2080"
  HTTP_PROXY="$proxy" \
  HTTPS_PROXY="$proxy" \
  ALL_PROXY="$proxy" \
  http_proxy="$proxy" \
  https_proxy="$proxy" \
  all_proxy="$proxy" \
  NO_PROXY="127.0.0.1,localhost,::1" \
  no_proxy="127.0.0.1,localhost,::1" \
  command agy "$@"
}

# Yazi
y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}

# Intel CPU/GPU monitor
temp() {
  sudo powermetrics -b 1 -i 1000 -n 100000 --samplers cpu_power,smc,gpu_power | awk '
  BEGIN {
      printf "\033[H\033[J"
      cpu_util = "0.0%"
      gpu_util = "0.0%"
      pkg_w = "0.00 W"
      cpu_temp = "0.0 °C"
  }
  /^Cores Active:/ { cpu_util = $3 }
  /^GPU Active:/   { gpu_util = $3 }
  /Intel energy model derived package power/ { pkg_w = $(NF) }
  /CPU die temperature:/ { cpu_temp = $4 " °C" }
  /\*\*\* Sampled system activity/ {
      if (cpu_temp != "0.0 °C") {
          printf "\033[H"
          print  "+----------------------+----------------------+"
          print  "| Metric               | Current Value        |"
          print  "+----------------------+----------------------+"
          printf "| CPU Usage            | %-20s |\n", cpu_util
          printf "| CPU Die Temp         | %-20s |\n", cpu_temp
          printf "| GPU Usage            | %-20s |\n", gpu_util
          printf "| Package Power (Total)| %-20s |\n", pkg_w
          print  "+----------------------+----------------------+"
          print  "| Press Ctrl+C to stop monitor                |"
          print  "+----------------------+----------------------+"
          fflush()
      }
  }'
}

# ZSH Prompt
PS1='%F{cyan}%(4~|…/%3~|%~)%f %# '

# Completions & Plugins (прямой source)
fpath=(/usr/local/share/zsh-completions $fpath)
autoload -Uz compinit && compinit
source /usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
