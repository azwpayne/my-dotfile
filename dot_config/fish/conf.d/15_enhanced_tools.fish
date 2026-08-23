# =============================================================================
# 增强工具与高级功能
# =============================================================================

# --- 智能 cd (自动 ls) ---
function cdd --wraps='builtin cd' --description 'cd with automatic listing'
    cd $argv
    ls -la --group-directories-first 2>/dev/null
end

# --- 智能 mkdir (自动 cd) ---
function mkcd --description 'Create directory and cd into it'
    mkdir -p $argv[1] && cd $argv[1]
end

# --- 查找大文件 ---
# function find-large --description 'Find large files in current directory'
#     # set -l size_limit ${1:-100M}
#     set -l count 100
#     if test (count $argv) -gt 0
#         set count $argv[1]
#     end
#     find . -type f -size +$size_limit -exec ls -lh {} \; | awk '{ print $9 ": " $5 }'
# end

# --- 磁盘使用分析 ---
function dus --description 'Disk usage summary (sorted)'
    du -sh */ 2>/dev/null | sort -hr
end

# --- 进程监控 ---
function psgrep --description 'Search processes'
    ps aux | grep -v grep | grep $argv[1]
end

# --- 端口占用查询 ---
function port --description 'Check what is using a port'
    lsof -i :$argv[1] 2>/dev/null
end

# --- 快速 HTTP 服务器 ---
function serve --description 'Start a simple HTTP server'
    # set -l port ${1:-8000}
    set -l count 8000
    if test (count $argv) -gt 0
        set count $argv[1]
    end
    echo (set_color green)"🚀 Server running at http://localhost:$port"(set_color normal)
    python3 -m http.server $port
end

# --- JSON 格式化 ---
function jsonfmt --description 'Format JSON'
    if test (count $argv) -eq 0
        cat /dev/stdin | python3 -m json.tool
    else
        cat $argv[1] | python3 -m json.tool
    end
end

# --- 颜色测试 ---
function colortest --description 'Display 256 color palette'
    for i in (seq 0 255)
        printf "\x1b[38;5;%dmcolor %3d\x1b[0m " $i $i
        if test (math $i % 6) -eq 5
            echo
        end
    end
    echo
end

# --- 网络诊断 ---
function netcheck --description 'Quick network diagnostics'
    echo (set_color cyan)"🌐 External IP:"(set_color normal)
    curl -s icanhazip.com

    echo (set_color cyan)"📡 DNS Test:"(set_color normal)
    dig google.com +short | head -1

    echo (set_color cyan)"⚡ Speed Test (Download):"(set_color normal)
    curl -s https://raw.githubusercontent.com/sivelabs/speedtest-cli/master/speedtest.py | python3 - --simple 2>/dev/null | head -1
end

# --- 文件类型统计 ---
function filestats --description 'Show file type statistics in current directory'
    find . -type f | sed 's/.*\.//' | sort | uniq -c | sort -rn | head -20
end

# --- 最近修改的文件 ---
function recent --description 'Show recently modified files'
    # set -l count ${1:-10}
    set -l count 10
    if test (count $argv) -gt 0
        set count $argv[1]
    end
    ls -lt | head -n (math $count + 1)
end

# --- 目录大小可视化 ---
function tree-size --description 'Visualize directory sizes'
    du -h --max-depth=1 | sort -hr | head -20
end
