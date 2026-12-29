# zmodload zsh/zprof

# Path to your oh-my-zsh configuration.
export ZSH=$HOME/.oh-my-zsh
export ZSH_CUSTOM=$HOME/.oh-my-zsh-custom
export ZSH_THEME="powerlevel10k/powerlevel10k"

setopt EXTENDED_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_BEEP

fpath=(/usr/local/share/zsh-completions $fpath)
fpath=($HOME/.oh-my-zsh-custom/completion $fpath)

# Set to this to use case-sensitive completion
# export CASE_SENSITIVE="true"

# Comment this out to disable weekly auto-update checks
export DISABLE_AUTO_UPDATE="true"

# Uncomment following line if you want to disable colors in ls
# export DISABLE_LS_COLORS="true"

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Example format: plugins=(rails git textmate ruby lighthouse)
# plugins=(git gitfast svn cap gem bundler rails git-flow node zsh-autosuggestions)
plugins=(gitfast zsh-autosuggestions)

source $ZSH/oh-my-zsh.sh
source ~/bin/tmuxinator.zsh

setopt auto_cd
cdpath=($HOME/workspace)

# Customize to your needs...
unsetopt auto_name_dirs

DEFAULT_NODE_VERSION='13.9.0'

TERM=xterm-ghostty
export TERM

EDITOR=nvim
export EDITOR
alias e=$EDITOR

export PATH="$HOME/.cargo/bin:$PATH" # Add Rust to PATH
export PATH="./bin:$HOME/.local/bin/:$HOMEBREW_PREFIX/opt/coreutils/libexec/gnubin:$HOME/go/bin:$HOME/bin:./node_modules/.bin:$PATH"

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"

if ! { [ "$TERM" = "screen" ] && [ -n "$TMUX" ]; } then
  export DISABLE_AUTO_TITLE=true
fi

test -e ${HOME}/.zshrc.local && source ${HOME}/.zshrc.local

# [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

export FZF_DEFAULT_COMMAND='rg --files --ignore-vcs --hidden'

export GPG_TTY=$(tty)

eval "$(gh completion -s zsh)"

export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES


# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Add RVM to PATH for scripting. Make sure this is the last PATH variable change.
# export PATH="$PATH:$HOME/.rvm/bin"
# Load .gem binaries
# PATH=/Users/rlisowski/.gem/bin:$PATH
# . $(brew --prefix)/opt/asdf/libexec/asdf.sh
# unset GEM_HOME

. "$HOME/.cargo/env" 
# zprof > /tmp/zprof_output
eval "$(~/.local/bin/mise activate zsh)"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/rafallisowski/.lmstudio/bin"
# End of LM Studio CLI section

eval "$(zoxide init zsh)"
eval "$(direnv hook zsh)"
eval "$(tv init zsh)"
# source "$HOME/.config/television/shell/integration.zsh"

# Added by Kiri: its docker and kiri commands (kiri setup --uninstall removes this)
case ":$PATH:" in *":$HOME/.kiri/bin:"*) ;; *) export PATH="$PATH:$HOME/.kiri/bin" ;; esac
