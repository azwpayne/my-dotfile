function onproxy --description "启用终端代理, 默认使用clash的本地代理设置(127.0.0.1:7890)"
    set -l proxy_host "127.0.0.1"
    set -l proxy_port 7890
    set -l proxy_url "http://$proxy_host:$proxy_port"
    set -l socks_url "socks5://$proxy_host:$proxy_port"

    set -gx all_proxy "$socks_url"
    set -gx http_proxy "$proxy_url"
    set -gx https_proxy "$proxy_url"
    set -gx ALL_PROXY "$socks_url"
    set -gx HTTP_PROXY "$proxy_url"
    set -gx HTTPS_PROXY "$proxy_url"

    echo -e "🚀 终端代理已开启："
    echo -e "   HTTP/HTTPS: $proxy_url"
    echo -e "   SOCKS5: $socks_url"
end

function ofproxy --description 关闭终端代理
    set -e all_proxy
    set -e http_proxy
    set -e https_proxy
    set -e ALL_PROXY
    set -e HTTP_PROXY
    set -e HTTPS_PROXY

    echo -e "⛵️ 终端代理已关闭。"
end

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
alias fishconfig="code ~/.config/fish"
alias fishsource="exec fish"

# =============================================================================
# Unix 命令增强
# =============================================================================
# ~~~ 系统信息 ~~~
alias wp="cd ~/WorkSpace/"
alias cls="clear"
alias ff="fastfetch"
alias nowdatetime='date "+%Y%m%d_%H%M%S"'
alias timestamp_seconds='date +%s%N | cut -c 1-10'
alias timestamp_millisecond='date +%s%N | cut -c 1-13'
alias timestamp_microsecond='date +%s%N | cut -c 1-16'

# ~~~ 进程与资源 ~~~
# alias k='kill'
alias top='htop'
alias df='df -kTh'
alias du='du -kh'
alias ping='ping -c 5'

alias pws="ps -p $fish_pid"

# ~~~ 终端复用 ~~~
alias tmux="tmux -2"

# ~~~ 列表与导航 ~~~
alias l="lsd --group-directories-first"
alias ls="l"
alias lt="ls --tree"
alias tree="ls --tree --depth 3"

# ~~~ 文件操作 ~~~
alias cat='bat --paging=never'
# alias rm='rm -i'
alias cp='cp -ir'
alias mv='mv -i'
alias mkdir='mkdir -p -v'
alias chown='chown --preserve-root'
alias chmod='chmod --preserve-root'
alias chgrp='chgrp --preserve-root'

# =============================================================================
# Wezterm 工作区
# =============================================================================
# alias devSpace='wezterm start --class "DevWorkspace" -- tmux new-session -A -s dev /bin/zsh'
# alias secSpace='wezterm start --class "DevWorkspace" -- tmux new-session -A -s sec /opt/homebrew/bin/fish'
# alias tstSpace='wezterm start --class "DevWorkspace" -- tmux new-session -A -s tst /opt/homebrew/bin/fish'
# alias opsSpace='wezterm start --class "OpsWorkspace" -- tmux new-session -A -s ops /opt/homebrew/bin/nu'
# alias revSpace='wezterm start --class "RevWorkspace" -- tmux new-session -A -s rev /opt/homebrew/bin/fish'
# alias tmpSpace='wezterm start --class "TmpWorkspace" -- tmux new-session -A -s tmp /opt/homebrew/bin/fish'

function bak
    set date_stamp (date +%Y%m%d_%H%M%S)
    for file in $argv
        if test -e $file
            cp -f $file $file.$date_stamp.bak
            echo "Backed up: $file -> $file.$date_stamp.bak"
        else
            echo (set_color red)"Error: $file does not exist"(set_color normal)
        end
    end
end
