# ============================
# PATH
# ============================

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"

typeset -U path PATH
path=("$HOME"/Applications/*/bin(N/) $path)

# XDG application data: desktop entries, icons, MIME, etc.
: ${XDG_DATA_DIRS:=/usr/local/share:/usr/share}

typeset -U app_share_dirs
app_share_dirs=(
    "$HOME"/Applications/*/share(N/)
    "${(@s.:.)XDG_DATA_DIRS}"
)

export XDG_DATA_DIRS="${(j.:.)app_share_dirs}"

# Zsh completions
typeset -U fpath
fpath=("$HOME"/Applications/*/share/zsh/site-functions(N/) $fpath)
