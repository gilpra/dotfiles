# ============================
# Alias
# ============================

alias sudo='sudo '

alias c='clear'
alias v='nvim'
alias vi='nvim .'
alias ob='NVIM_APPNAME=nvim-obsidian nvim'
alias tmx='tmux new-session -A -s main'
alias t='tmux new-session -A -s'

alias start='sudo systemctl start'
alias stop='sudo systemctl stop'

alias ff='fastfetch'

# Parallel download for large files
alias dlp='aria2c \
  --dir="$HOME/Downloads" \
  --continue=true \
  --split=8 \
  --max-connection-per-server=8 \
  --min-split-size=10M \
  --max-tries=5 \
  --retry-wait=5 \
  --connect-timeout=20 \
  --timeout=60 \
  --check-certificate=true'

# ============================
# Sway
# ============================

alias getappid="swaymsg -t get_tree | jq '.. | select(.app_id?) | .app_id' | sort -u"
alias getapptitle="swaymsg -t get_tree | jq '.. | select(.name?) | .name' | sort -u"

# ============================
# Git
# ============================

alias gi='git init'
alias gs='git status'
alias ga='git add .'
alias gcm='git commit -m'
alias gp='git push'
alias gc='git clone'
alias gf='git fetch'
alias grh='git reset --hard'
alias grr='git remote remove'
alias gl='git log'
alias gls="git log --pretty=format:'%h | %ad | %cd | %s' --date=format:'%Y-%m-%d %H:%M:%S'"
alias gr='git rebase'

# ============================
# System
# ============================

alias grubup='sudo grub-mkconfig -o /boot/grub/grub.cfg'
alias fixpacman='sudo rm /var/lib/pacman/db.lck'
alias mirror='sudo reflector --country Indonesia,Singapore,Japan --age 12 --protocol https --sort rate --save /etc/pacman.d/mirrorlist'
alias ls='eza -al --color=always --group-directories-first --icons=always'
