# about zsh
# ~~~~~~~~~

# =============================================================================
# 系统与环境配置
# =============================================================================

# ~~~ macOS 系统 ~~~
alias finder="open ."
alias iterm_ghostty="open -a ghostty $(PWD)"
alias iterm="open -a iTerm $(PWD)"

# ~~~ Zsh 配置 ~~~
alias zshconfig="code ~/.zshrc"
alias zshsource="source ~/.zshrc"

# =============================================================================
# 包管理器更新
# =============================================================================

# about package manager
alias brew_update="brew update -f && brew upgrade -f --greedy-latest && brew cu -y -a && brew cleanup --prune=all"
alias conda_update="conda update -c conda-forge --all -y && conda update -c default --all -y && conda clean --all -y"
alias sdk_update="sdk upgrade && sdk selfupdate && sdk flush"
alias rust_update="rustup update && rustup upgrade"
alias tldr_update="tldr --update"
alias uv_update="uv tool upgrade --all"
# alias auto_update="brew_update && conda_update && sdk_update && rust_update && tldr_update && uv_update && auto_update_tool"
auto_update() {
    echo "🚀 ..."
    # [[ -n "${onproxy:-}" ]] && onproxy && echo "⚠️  代理环境下，跳过更新以避免网络问题。" && return 1
    onproxy
    uv_update
    conda_update
    sdk_update
    rust_update
    tldr_update
    brew_update

    echo ""
    echo "✅ 所有更新完成！"
}

# =============================================================================
# Unix 命令增强
# =============================================================================
alias dl="cd ~/Downloads"
alias dt="cd ~/Desktop"
alias doc="cd ~/Documents"
alias wp="cd ~/workspace"

# ~~~ 系统信息 ~~~
alias cls="clear"
alias ff="fastfetch"
alias h='history'
alias nowdatetime='date "+%Y%m%d_%H%M%S"'
alias timestamp_seconds='date +%s%N | cut -c 1-10'
alias timestamp_millisecond='date +%s%N | cut -c 1-13'
alias timestamp_microsecond='date +%s%N | cut -c 1-16'

# ~~~ 进程与资源 ~~~
alias k='kill'
alias top='htop'
alias df='df -kTh'
alias du='du -kh'
alias ping='ping -c 5'

alias pws="ps -p $$"

# ~~~ 终端复用 ~~~
alias tmux="tmux -2"


# ~~~ 基础命令 ~~~
alias cls="clear"
alias ff="fastfetch"
alias tmux="tmux -2" # 24bit color

alias h='history'
alias k='kill'
alias top='htop'
alias df='df -h'
alias du='du -h -d 2'
alias ping='ping -c 5'
alias wget='wget -c'
alias nowdatetime='date "+%Y%m%d_%H%M%S"'
alias timestamp_seconds='date +%s%N | cut -c 1-10'
alias timestamp_millisecond='date +%s%N | cut -c 1-13'
alias timestamp_microsecond='date +%s%N | cut -c 1-16'

# ~~~ 列表与导航 ~~~
alias l="lsd --group-directories-first"
alias ls="l"
alias lt="ls --tree"
alias tree="ls --tree"

# ~~~ 文件操作 ~~~
alias cat='bat --paging=never'
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
alias mkdir='mkdir -p -v'
alias chown='chown --preserve-root'
alias chmod='chmod --preserve-root'
alias chgrp='chgrp --preserve-root'

# =============================================================================
# container manager
# - docker
# - podman
# - docker-compose
# - kubernetes
# =============================================================================
alias kubectl="kubecolor"
alias k="kubectl"
alias kg="kubectl get"
alias kl="kubectl logs"
alias kd="kubectl describe"
alias kdel="kubectl delete"
alias ka="kubectl apply -f"

alias kgp="kubectl get pods -o wide"
alias kgn="kubectl get nodes -o wide"
alias kgs="kubectl get svc -o wide"
alias kgd="kubectl get deployment -o wide"

alias ksys="kubectl -n kube-system"

alias kctx="kubectl config current-context"
alias kctxs="kubectl config get-contexts"
alias krew='kubectl krew'

# =============================================================================
# 编辑器 (Neovim)
# =============================================================================
alias v='nvim'
alias vi='nvim'
alias vim='nvim'
alias nv='nvim'
alias nvi='nvim'
alias EDITOR='nvim'

# =============================================================================
# AI 助手
# Agent-Native
# =============================================================================
alias cla="claude --dangerously-skip-permissions"
alias clp="opencode"
alias clp_cfg="code ~/.config/opencode"
alias cla_cfg="code ~/.claude"

# =============================================================================
# 开发与构建
# =============================================================================

# ~~~ 编译构建 ~~~
alias makes='make -j $(( $(nproc) / 2 ))'
alias xargsp='xargs -P $(( $(nproc) / 2 ))'

# ~~~ Python 工具 ~~~
alias ruff_auto='ruff check --fix --exit-zero ${1:-.} && ruff format ${1:-.}'

# ~~~ Git 相关 ~~~
alias gopen='gh browse'
alias lg="lazygit"
# =============================================================================
# Wezterm 工作区
# =============================================================================
alias devSpace='wezterm start --class "DevWorkspace" -- tmux new-session -A -s dev /bin/zsh'
alias secSpace='wezterm start --class "DevWorkspace" -- tmux new-session -A -s sec /opt/homebrew/bin/fish'
alias tstSpace='wezterm start --class "DevWorkspace" -- tmux new-session -A -s tst /opt/homebrew/bin/fish'
alias opsSpace='wezterm start --class "OpsWorkspace" -- tmux new-session -A -s ops /opt/homebrew/bin/nu'
alias revSpace='wezterm start --class "RevWorkspace" -- tmux new-session -A -s rev /opt/homebrew/bin/fish'
alias tmpSpace='wezterm start --class "TmpWorkspace" -- tmux new-session -A -s tmp /opt/homebrew/bin/fish'

# =============================================================================
# Android 逆向工程
# =============================================================================
# about android reverse engineering
alias pkid='java -jar ${HOME}/Downloads/ApkScan-PKID.jar'
alias jdx='nohup jadx-gui "$@"> /dev/null 2>&1 &'
alias scr='nohup scrcpy "$@"> /dev/null 2>&1 &'
alias jeb='cd ${HOME}/Documents/crack/JEB-5.28.0.202504061650_by_CXV && nohup sh jeb_macos.sh "$@"> /dev/null 2>&1 &'


function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}


