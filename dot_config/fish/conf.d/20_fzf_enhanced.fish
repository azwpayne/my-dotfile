# =============================================================================
# 高级 fzf 集成与自定义搜索
# =============================================================================
status is-interactive || exit

# --- fzf 默认选项优化 ---
set -gx FZF_DEFAULT_OPTS "
  --height=90%
  --layout=reverse
  --border=rounded
  --cycle
  --info=inline-right
  --multi
  --ansi
  --preview-window=right:60%:wrap
  --bind='ctrl-/:change-preview-window(down|hidden|)'
  --bind='ctrl-o:execute($EDITOR {} &> /dev/tty)'
  --bind='ctrl-e:execute(code {} &> /dev/tty)'
  --bind='ctrl-y:execute-silent(echo {} | pbcopy)+abort'
  --bind='ctrl-p:toggle-preview'
  --bind='ctrl-a:select-all'
  --bind='ctrl-d:deselect-all'
  --bind='tab:down,shift-tab:up'
  --bind='ctrl-r:toggle-sort'
  --color='fg:#bbccdd,fg+:#ddeeff,bg:#334455,preview-bg:#223344,border:#778899'
"

# --- 搜索文件内容 (增强版 frg) ---
function frg --description 'Fast content search with fzf + ripgrep'
    set -l query (string join ' ' $argv)
    
    rg --line-number --no-heading --color=always --smart-case $query | \
        fzf --ansi \
            --delimiter ':' \
            --preview "bat --style=full --color=always {1} --highlight-line={2}" \
            --preview-window 'right,60%,border-bottom,+{2}+3/3,~3' \
            --bind 'enter:become($EDITOR {1} +{2})'
end

# --- 查找并编辑文件 ---
function fedit --description 'Find and edit files with fzf'
    set -l file (fd --type f | fzf --preview "bat --style=full --color=always {}")
    if test -n "$file"
        $EDITOR $file
    end
end

# --- 查找并打开目录 ---
function fcd --description 'Find and cd into directories with fzf'
    set -l dir (fd --type d | fzf --preview "ls -la {}")
    if test -n "$dir"
        cd $dir
    end
end

# --- Git 文件搜索 ---
function gfind --description 'Search git tracked files with fzf'
    set -l file (git ls-files 2>/dev/null | fzf --preview "bat --style=full --color=always {}")
    if test -n "$file"
        $EDITOR $file
    end
end

# --- 历史记录增强搜索 ---
function fh --description 'Search history with fzf (enhanced)'
    set -l cmd (history | fzf --sort --exact)
    if test -n "$cmd"
        commandline -r "$cmd"
        commandline -f repaint
    end
end

# --- Kill 进程增强版 ---
function fkill --description 'Kill processes with fzf (enhanced)'
    # set -l signal ${1:-TERM}
    set -l signal TERM
    if test (count $argv) -gt 0
        set signal $argv[1]
    end
    
    set -l proc_list (
        ps -ef | sed 1d | fzf -m --header 'Select processes to kill' | awk '{print $2}'
    )
    
    if test -z "$proc_list"
        return 1
    end
    
    for pid in $proc_list
        echo (set_color yellow)"Killing PID $pid..."(set_color normal)
        kill -$signal $pid
    end
    
    echo (set_color green)"✓ Done"(set_color normal)
end

# function fkill --description 'Kill processes with fzf'
#     set -l signal $argv[1]
#     test -n "$signal"; or set signal TERM
#
#     set -l pids (
#         ps -ef | sed 1d | fzf -m | awk '{print $2}'
#     )
#
#     test -n "$pids"; or return 1
#
#     kill -s $signal $pids
#     echo (set_color green)"✓ Killed PIDs: $pids"(set_color normal)
# end

# --- SDKMAN 选择器 ---
function fsdk --description 'Switch SDK versions with fzf'
    if not command -q sdk
        echo (set_color red)"❌ SDKMAN not installed"(set_color normal)
        return 1
    end
    
    set -l candidate (sdk list | grep '>' | awk '{print $1}' | fzf --prompt="Candidate > ")
    if test -z "$candidate"
        return 1
    end
    
    set -l version (sdk list $candidate | grep '>' | awk '{print $1}' | fzf --prompt="Version > ")
    if test -n "$version"
        sdk use $candidate $version
    end
end

# --- Docker 容器管理 ---
function fdocker --description 'Manage Docker containers with fzf'
    if not command -q docker
        echo (set_color red)"❌ Docker not installed"(set_color normal)
        return 1
    end
    
    set -l action (echo -e "logs\nexec\nstop\nstart\nrm\ninspect" | fzf --prompt="Action > ")
    if test -z "$action"
        return 1
    end
    
    set -l container (docker ps -a --format "{{.Names}}" | fzf --preview "docker inspect {}")
    if test -z "$container"
        return 1
    end
    
    switch $action
        case logs
            docker logs -f $container
        case exec
            docker exec -it $container /bin/bash
        case stop
            docker stop $container
        case start
            docker start $container
        case rm
            docker rm $container
        case inspect
            docker inspect $container | jq .
    end
end

# --- Kubernetes 资源搜索 ---
function fkube --description 'Search Kubernetes resources with fzf'
    if not command -q kubectl
        echo (set_color red)"❌ kubectl not installed"(set_color normal)
        return 1
    end
    
    set -l resource (echo -e "pods\nservices\ndeployments\nstatefulsets\ndaemonsets\njobs" | fzf --prompt="Resource > ")
    if test -z "$resource"
        return 1
    end
    
    set -l name (kubectl get $resource -o name | fzf --preview "kubectl describe {$resource}")
    if test -n "$name"
        kubectl describe $name
    end
end
