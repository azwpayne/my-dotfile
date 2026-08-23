# Setup fzf
# ---------

# if [[ ! "$PATH" == */opt/homebrew/opt/fzf/bin* ]]; then
#     PATH="${PATH:+${PATH}:}/opt/homebrew/opt/fzf/bin"
# fi
# eval "$(fzf --zsh)"
# export FZF_CTRL_R_OPTS="--sort --exact"
# export FZF_DEFAULT_COMMAND="rg --files --hidden --glob '!.git/*' --glob '!node_modules/*' --glob '!.venv/*'"
# # export FZF_DEFAULT_COMMAND="fd --type f --hidden --exclude .git|node_modules|.venv|.cache"
# export FZF_DEFAULT_OPTS="--height=40% --layout=reverse --border --cycle --info=inline "

# fzf - 配置

if [[ -d "/opt/homebrew/opt/fzf/bin" ]]; then
    # macOS ARM (Apple Silicon)
    FZF_PREFIX="/opt/homebrew/opt/fzf"
elif [[ -d "/usr/local/opt/fzf/bin" ]]; then
    # macOS Intel
    FZF_PREFIX="/usr/local/opt/fzf"
elif [[ -d "$HOME/.fzf/bin" ]]; then
    # 手动安装路径
    FZF_PREFIX="$HOME/.fzf"
elif [[ -d "/usr/bin/fzf" ]]; then
    # Linux 系统默认
    FZF_PREFIX="/usr"
fi

if [[ -n "$FZF_PREFIX" && ! "$PATH" == *"$FZF_PREFIX/bin"* ]]; then
    export PATH="${PATH:+$PATH:}$FZF_PREFIX/bin"
fi

eval "$(fzf --zsh)"

exclude_list='{.git,node_modules,.idea,.venv,.cache,dist,build,.pyc,.DS_Store,.gitignore,.gitmodules,.gitkeep,.gitlab,.gitlab-ci.yaml,\*.zip,\*.apk,\*.so,.keep}'

export FZF_DEFAULT_COMMAND="fd --max-depth=5 --type f --hidden --follow --exclude=${exclude_list}"
export FZF_ALT_C_COMMAND="fd --max-depth=5 --type d --follow --exclude=${exclude_list}"
# export FZF_ALT_T_COMMAND="fd --hidden --follow --strip-cwd-prefix --exclude ${exclude_list}"
export FZF_CTRL_T_COMMAND="${FZF_DEFAULT_COMMAND}"


# 备选：如果未安装 fd，回退到 rg（但效果稍差）
if ! command -v fd &> /dev/null; then
    export FZF_DEFAULT_COMMAND="rg --files --hidden --follow --glob '!.git' --glob '!node_modules' --glob '!.venv'"
    export FZF_ALT_C_COMMAND="rg --files --null | xargs -0 dirname | sort -u"
fi

# 全局默认选项（交互体验优化）
export FZF_DEFAULT_OPTS="
  --height=80%                                                # 更高视野, 40% 太小
  --layout=reverse                                            # 搜索框在顶部（更自然）
  --border=rounded                                            # 圆角边框（现代感）
  --cycle                                                     # 循环滚动
  --info=inline-right                                         # 计数器放右侧，不占用左侧空间
  --multi                                                     # 支持多选(Tab 选择,Enter 确认）
  --ansi                                                      # 支持颜色编码
  --preview-window=right:50%:wrap                             # 预览窗口默认右侧,50%宽度，自动换行
  --bind='ctrl-/:change-preview-window(down|hidden|)'         # Ctrl+/ 切换预览位置/隐藏
  --bind='ctrl-o:execute($EDITOR {} &> /dev/tty)'             # Ctrl+O 用编辑器打开
  --bind='ctrl-e:execute(code {} &> /dev/tty)'                # Ctrl+e 用vscode打开
  --bind='ctrl-y:execute-silent(echo {} | pbcopy)+abort'      # Ctrl+Y 复制路径
  --bind='ctrl-p:toggle-preview'                              # Ctrl+P 切换预览
  --bind='ctrl-a:select-all'                                  # Ctrl+A 全选
  --bind='ctrl-d:deselect-all'                                # Ctrl+D 取消全选
  --bind='tab:down,shift-tab:up'                              # Tab 下移（更符合直觉，虽然默认也是）
  --bind='ctrl-r:toggle-sort'                                 # Ctrl+R 切换排序 
  --color='fg:#bbccdd,fg+:#ddeeff,bg:#334455,preview-bg:#223344,border:#778899'
"
# 历史记录搜索(Ctrl+R)优化
# 去掉 --exact！历史记录需要模糊匹配（比如你记得 "docker build" 但不记得完整命令）
# 使用 --scheme=history（fzf 0.35+）优化历史排序算法
export FZF_CTRL_R_OPTS="
  --sort                                                      # 按相关性排序
  --scheme=history                                            # 历史记录专用匹配算法
  --prompt='history>'
"

# 文件选择（Ctrl+T）优化
export FZF_CTRL_T_OPTS="
  --preview='if [ -d {} ]; then lsd --tree --depth 5 --color=always --icon=always {} | head -50; else bat --color=always --style=header,grid --line-range :100 {}; fi'
  --prompt='files>'
  --multi
"


# 目录跳转（Alt+C）优化
export FZF_ALT_C_OPTS="
  --preview 'lsd --tree --depth 5 --color=always --icon=always {} | head -50'
  --prompt='dir>'
"

#######===============####################

# # 通过 fzf 交互式搜索文件内容并跳转到对应行
frg() {
  local result=$(rg --line-number --color=always --smart-case "$@" | fzf --ansi \
      --delimiter : \
      --preview "bat --style=full --color=always '{1}' --highlight-line={2}" \
      --bind "enter:execute(nvim '{1}' +{2})+abort" \
      --exit-0)

  if [[ -n "$result" ]]; then
    local file line
    file=$(echo "$result" | cut -d: -f1)
    line=$(echo "$result" | cut -d: -f2)
    # 文件已在上面的 bind 中打开，这里可以选择是否再次打开
  fi
}

# 通过 fzf 交互式选择并杀死进程
fkill() {
    local pid=$(ps -ef | sed 1d | fzf -m | awk '{print $2}')

    if [ "x$pid" != "x" ]; then
        echo $pid | xargs kill -${1:-9}
    fi
}


# 寻找大文件，默认100M以上, 也可以指定大小参数
# Usage: find_large_files 500M
find_large_files() {
    local size=${1:-100M}
    fd -t f -S "+$size" -X du -h {} | sort -k1hr
}

# 
# 再比如创建 Tmux session 一般都是 tmux new -s new-session 创建，
# 如果使用 tmuxinator 则可能 mux name 比较快，但是如果在 fzf 这里只需要 tm new-session
# 
# tm - create new tmux session, or switch to existing one. Works from within tmux too. (@bag-man)
# `tm` will allow you to select your tmux session via fzf.
# `tm irc` will attach to the irc session (if it exists), else it will create it.

ftm() {
  [[ -n "$TMUX" ]] && change="switch-client" || change="attach-session"
  if [ $1 ]; then
	  tmux $change -t "$1" 2>/dev/null || (tmux new-session -d -s $1 && tmux $change -t "$1"); return
  fi
  session=$(tmux list-sessions -F "#{session_name}" 2>/dev/null | fzf +m --height 60% --exit-0) &&  tmux $change -t "$session" || echo "No sessions found."
}


# 交互式查看进程打开的文件（带预览）
# 功能：列出所有打开的文件，右侧预览选中行对应进程的详细信息。
# 使用：直接运行 lf，用模糊搜索过滤，按回车选中（仅高亮），按 Ctrl-C 退出。
flf() {
  lsof 2>/dev/null | fzf --preview '
    pid=$(echo {} | awk "{print \$2}");
    if [ -n "$pid" ]; then
      ps -fp "$pid" 2>/dev/null
    else
      echo "No PID"
    fi
  ' --preview-window=right:50% --header 'Enter: select, Ctrl-C: exit'
}

# 交互式杀死进程（安全确认版）
# 功能：通过 fzf 选择一个打开文件的进程，提取 PID 并执行 kill -9（需手动确认前会有提示）。
# 使用：lfkill，选择后自动杀死，并显示结果。
flkill() {
  local pid
  pid=$(lsof 2>/dev/null | fzf --preview '
    pid=$(echo {} | awk "{print \$2}");
    if [ -n "$pid" ]; then
      ps -fp "$pid" 2>/dev/null
    else
      echo "No PID"
    fi
  ' --preview-window=right:50% --header 'Select a process to kill' | awk '{print $2}')

  if [ -n "$pid" ]; then
    echo "Killing process $pid ..."
    kill -9 "$pid" && echo "Killed." || echo "Failed to kill $pid"
  else
    echo "No process selected."
  fi
}

# 快速查看网络连接
# 功能：仅显示网络相关的文件（TCP/UDP 连接），并预览进程信息。
# 使用：lfnet
flnet() {
  lsof -i 2>/dev/null | fzf --preview '
    pid=$(echo {} | awk "{print \$2}");
    if [ -n "$pid" ]; then
      ps -fp "$pid" 2>/dev/null
    else
      echo "No PID"
    fi
  ' --preview-window=right:50% --header 'Network connections (lsof -i)'
}
# 查看特定用户的打开文件
# 功能：通过 fzf 快速查看特定用户的打开文件，并预览进程信息。
# 使用：lfuser [username]
fluser() {
  local user=${1:-$USER}
  lsof -u "$user" 2>/dev/null | fzf --preview '
    pid=$(echo {} | awk "{print \$2}");
    if [ -n "$pid" ]; then
      ps -fp "$pid" 2>/dev/null
    else
      echo "No PID"
    fi
  ' --preview-window=right:50% --header "Open files for user: $user"
}



# 添加 fzf-tab 插件
source "/opt/homebrew/opt/fzf-tab/share/fzf-tab/fzf-tab.zsh"

# disable sort when completing `git checkout`
zstyle ':completion:*:git-checkout:*' sort false
# set descriptions format to enable group support
# NOTE: don't use escape sequences (like '%F{red}%d%f') here, fzf-tab will ignore them
zstyle ':completion:*:descriptions' format '[%d]'
# set list-colors to enable filename colorizing
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
# force zsh not to show completion menu, which allows fzf-tab to capture the unambiguous prefix
zstyle ':completion:*' menu no
# preview directory's content with eza when completing cd
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'
# custom fzf flags
# NOTE: fzf-tab does not follow FZF_DEFAULT_OPTS by default
zstyle ':fzf-tab:*' fzf-flags --color=fg:1,fg+:2 --bind=tab:accept
# To make fzf-tab follow FZF_DEFAULT_OPTS.
# NOTE: This may lead to unexpected behavior since some flags break this plugin. See Aloxaf/fzf-tab#455.
zstyle ':fzf-tab:*' use-fzf-default-opts yes
# switch group using `<` and `>`
zstyle ':fzf-tab:*' switch-group '<' '>'
