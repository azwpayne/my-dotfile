# =============================================================================
# 智能别名系统 - 根据上下文动态激活
# =============================================================================

# --- 通用高效别名 ---
# alias ..='cd ..'
# alias ...='cd ../..'
# alias ....='cd ../../..'
# alias .....='cd ../../../..'

# 目录导航
# alias -- -='cd -'
# alias ~='cd ~'

# 快速编辑
alias cf='code ~/.config/fish'
alias rf='source ~/.config/fish/config.fish; exec fish'

# 系统信息
alias ip='curl -4 icanhazip.com'
alias myip='ifconfig | grep "inet "'

# 快速解压
function extract --description "智能解压各种压缩包"
    switch $argv[1]
        case '*.tar.bz2'
            tar xjf $argv[1]
        case '*.tar.gz'
            tar xzf $argv[1]
        case '*.bz2'
            bunzip2 $argv[1]
        case '*.rar'
            unrar x $argv[1]
        case '*.gz'
            gunzip $argv[1]
        case '*.tar'
            tar xf $argv[1]
        case '*.tbz2'
            tar xjf $argv[1]
        case '*.tgz'
            tar xzf $argv[1]
        case '*.zip'
            unzip $argv[1]
        case '*.Z'
            uncompress $argv[1]
        case '*.7z'
            7z x $argv[1]
        case '*'
            echo (set_color red)"'$argv[1]' cannot be extracted"(set_color normal)
            return 1
    end
end

# --- Git 智能别名 (仅在 Git 仓库中激活) ---
function _git_alias_manager --on-variable PWD
    if git rev-parse --is-inside-work-tree >/dev/null 2>&1
        # 在 Git 仓库中启用缩写
        abbr -a g git
        abbr -a gs 'git status'
        abbr -a ga 'git add'
        abbr -a gc 'git commit'
        abbr -a gp 'git push'
        abbr -a gl 'git pull'
        abbr -a gd 'git diff'
        abbr -a gco 'git checkout'
        abbr -a gb 'git branch'
        abbr -a gm 'git merge'
        abbr -a gr 'git remote'
        abbr -a gt 'git tag'
        abbr -a gf 'git fetch'
        abbr -a glog 'git log --oneline --graph --decorate'
    else
        # 不在 Git 仓库中时移除缩写
        for alias in g gs ga gc gp gl gd gco gb gm gr gt gf glog
            abbr -e $alias 2>/dev/null
        end
    end
end

# 初始化调用
_git_alias_manager
