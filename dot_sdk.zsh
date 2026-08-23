#!/usr/bin/env zsh
# Software Development Kit Configuration Script
# 
# Description: Multi-language SDK environment configuration script
# Usage: Source this file in your .zshrc to load all development environments
# Supported Languages: Java (SDKMAN), Android NDK, Python (Conda), Go (GVM), Rust, Ruby (RVM)
# Last Updated: 2026-03-12
# Author: Payne
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

############ Web ################

###-begin-pnpm-completion-###
if type compdef &>/dev/null; then
  _pnpm_completion () {
    local reply
    local si=$IFS

    IFS=$'\n' reply=($(COMP_CWORD="$((CURRENT-1))" COMP_LINE="$BUFFER" COMP_POINT="$CURSOR" SHELL=zsh pnpm completion-server -- "${words[@]}"))
    IFS=$si

    if [ "$reply" = "__tabtab_complete_files__" ]; then
      _files
    else
      _describe 'values' reply
    fi
  }
  # When called by the Zsh completion system, this will end with
  # "loadautofunc" when initially autoloaded and "shfunc" later on, otherwise,
  # the script was "eval"-ed so use "compdef" to register it with the
  # completion system
  if [[ $zsh_eval_context == *func ]]; then
    _pnpm_completion "$@"
  else
    compdef _pnpm_completion pnpm
  fi
fi
###-end-pnpm-completion-###

########## Java ################
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

########## Android ################
export ANDROID_NDK_HOME="/opt/homebrew/share/android-ndk"

# export PATH="$PATH:$ANDROID_NDK_HOME"

########## python ################
# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/opt/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/opt/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

# uv - Universal Version Manager
# export UV_DEFAULT_INDEX="https://mirrors.tuna.tsinghua.edu.cn/pypi/web/simple"
alias pip_tsinghua_mirror='python3 -m pip install -i https://mirrors.tuna.tsinghua.edu.cn/pypi/web/simple'
alias uv_resync='rm -rf .venv uv.lock && uv pip sync --allow-empty-requirements <(cat /dev/null) && uv sync --upgrade'

########## Golang ################
export GOPROXY='https://goproxy.cn,direct'
export GOPATH="~/WorkSpace/Development/program-party/golang"
export GOBIN="${GOPATH}/bin"
export PATH="$PATH:${GOBIN}"

########## Rust ################
source "${HOME}/.cargo/env"

########## Ruby ################
export PATH="$PATH:$HOME/.rvm/bin"
source ~/.rvm/scripts/rvm

########## container ###########
# source <(kubectl completion zsh)
# source <(helm completion zsh)


# if command -v kubectl &> /dev/null; then
#     source <(kubectl completion zsh)
#     # 禁用 fzf-tab 对 kubectl 的干扰
#     zstyle ':completion:*:*:kubectl:*' fzf-tab-force false
#     zstyle ':completion:*:*:kubectl:*' fzf-display false
# fi


############### other ###############
export PATH="$PATH:$HOME/.local/bin"

source <(mise activate zsh)

##### libpq pgcli
# export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
# export LDFLAGS="-L/opt/homebrew/opt/libpq/lib"
# export CPPFLAGS="-I/opt/homebrew/opt/libpq/include"
