# =============================================================================
# 生产力工具
# =============================================================================

# ~~~ 笔记与文档 ~~~
alias notes="code ~/Documents/notes"
alias docs="code ~/Documents/docs"

# ~~~ 快速访问 ~~~
alias dl="cd ~/Downloads"
alias dt="cd ~/Desktop"
alias doc="cd ~/Documents"
alias wp="cd ~/workspace"

# ~~~ 剪贴板 ~~~
alias cbcopy="pbcopy"
alias cbpaste="pbpaste"

# ~~~ 颜色测试 ~~~
function testcolors
    for i in (seq 0 255)
        printf "\x1b[38;5;%dmcolor %3d\x1b[0m " $i $i
        if test (math $i % 6) -eq 5
            echo
        end
    end
    echo
end

# ~~~ 倒计时器 ~~~
function timer --description "简单倒计时"
    set -l seconds $argv[1]
    if test -z "$seconds"
        echo "Usage: timer <seconds>"
        return 1
    end
    while test $seconds -gt 0
        printf "\r%02d:%02d:%02d" (math $seconds / 3600) (math ($seconds % 3600) / 60) (math $seconds % 60)
        sleep 1
        set seconds (math $seconds - 1)
    end
    echo -e "\n⏰ Time's up!"
    echo -a "\007"
end

# ~~~ 决策助手 ~~~
function decide --description "从多个选项中随机选择一个"
    if test (count $argv) -lt 2
        echo "Usage: decide <option1> <option2> ..."
        return 1
    end
    set -l idx (random (count $argv))
    echo "🎲 决定：$argv[$idx]"
end


function y
	set tmp (mktemp -t "yazi-cwd.XXXXXX")
	command yazi $argv --cwd-file="$tmp"
	if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
		builtin cd -- "$cwd"
	end
	rm -f -- "$tmp"
end



for session in main dev rev ops tst tmp sec
    /opt/homebrew/bin/tmux new-session -s "$session" -d
end
