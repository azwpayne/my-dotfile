# =============================================================================
# 环境变量与 PATH 管理
# =============================================================================
fish_add_path $HOME/.local/bin
fish_add_path $HOME/bin
fish_add_path $HOME/.opencode/bin

fish_add_path --path \
    $HOME/.cargo/bin \
    $GOPATH/bin \
    $HOME/.local/share/mise/shims

# --- 核心环境变量 ---
set -gx EDITOR nvim
set -gx VISUAL nvim
# alias v='nvim'
# alias vi='nvim'
# alias vim='nvim'
# alias nv='nvim'
# alias nvi='nvim'
# alias EDITOR='nvim'
# alias VISUAL='nvim'
set -gx LANG zh_CN.UTF-8
set -gx LC_ALL zh_CN.UTF-8

# --- Homebrew 优化 ---
set -gx HOMEBREW_NO_AUTO_UPDATE 1
set -gx HOMEBREW_NO_INSTALL_CLEANUP 0
set -gx HOMEBREW_NO_ENV_HINTS 1



if status is-interactive
    starship init fish | source
    zoxide init fish | source
    if not functions -q mise
        mise activate fish | source
    end
end


# test -x ~/.local/bin/kiro-cli; and eval (~/.local/bin/kiro-cli init fish pre --rcfile 00_fig_pre | string split0)
# test -x ~/.local/bin/kiro-cli; and eval (~/.local/bin/kiro-cli init fish post --rcfile 99_fig_post | string split0)

# set -gx CONDA_NO_PLUGINS true
# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
# if test -f /opt/miniconda3/bin/conda
#     eval /opt/miniconda3/bin/conda "shell.fish" "hook" $argv | source
# else
#     if test -f "/opt/miniconda3/etc/fish/conf.d/conda.fish"
#         . "/opt/miniconda3/etc/fish/conf.d/conda.fish"
#     else
#         set -x PATH "/opt/miniconda3/bin" $PATH
#     end
# end
# <<< conda initialize <<<

# --- Rust 开发环境 ---
if test -n $HOME/.cargo/bin
  bass $HOME/.cargo/env
end

# Go
set -gx GOPROXY https://goproxy.cn,direct
set -gx GOPATH $HOME/WorkSpace/project/individual/dev/program-party/golang
