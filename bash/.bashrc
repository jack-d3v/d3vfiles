case $- in
    *i*) ;;
      *) return ;;
esac

# --- shell options ------------------------------------------------------------
HISTCONTROL=ignoreboth
HISTSIZE=1000
HISTFILESIZE=2000
shopt -s histappend
shopt -s checkwinsize

# --- PATH ---------------------------------------------------------------------
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) PATH="$HOME/.local/bin:$PATH" ;;
esac

# --- tools --------------------------------------------------------------------
has() { command -v "$1" >/dev/null 2>&1; }

has mise   && eval "$(mise activate bash)"
has zoxide && eval "$(zoxide init bash)"
has starship && eval "$(starship init bash)"

export EDITOR=nvim VISUAL=nvim
export NVIM_NOTTYFAST=1

# --- other bash files ---------------------------------------------------------
if [ -f "$HOME/.bash_aliases" ]; then . "$HOME/.bash_aliases"; fi
if [ -f "$HOME/.bashrc.local" ]; then . "$HOME/.bashrc.local"; fi
