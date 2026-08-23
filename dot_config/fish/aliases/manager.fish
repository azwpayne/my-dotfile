set -gx HOMEBREW_NO_INSTALL_CLEANUP 0
set -gx HOMEBREW_NO_ENV_HINTS 1



function update-all --description "一键更新所有开发环境"
    # 定义更新任务（名称 → 命令）
    onproxy
    set -l tasks brew conda sdk rust tldr uv mise
    
    # 如果没有参数，更新全部；否则只更新指定的
    set -l targets
    if test (count $argv) -eq 0
        set targets $tasks
    else
        set targets $argv
    end
    
    set -l failed 0
    set -l start_time (date +%s)
    
    for name in $targets
        echo (set_color --bold blue)"═══ Updating $name ═══"(set_color normal)
        
        switch $name
            case brew
                if command -q brew
                    brew update -f && \
                    brew upgrade -f --greedy-latest && \
                    brew cu -y -a && \
                    brew cleanup --prune=all
                    or set failed (math $failed + 1)
                else
                    echo (set_color yellow)"⚠️  brew not found"(set_color normal)
                end
                
            # case conda
            #     if command -q conda
            #         # conda 有时需要激活 base 环境
            #         if test -n "$CONDA_SHLVL"
            #             conda update -c conda-forge --all -y && \
            #             conda update -c defaults --all -y && \
            #             conda clean --all -y
            #         else
            #             eval (conda shell.fish hook)
            #             conda activate base
            #             conda update -c conda-forge --all -y && \
            #             conda update -c defaults --all -y && \
            #             conda clean --all -y
            #         end
            #         or set failed (math $failed + 1)
            #     else
            #         echo (set_color yellow)"⚠️  conda not found"(set_color normal)
            #     end
                
            case sdk
                sdk upgrade && sdk selfupdate && sdk flush
                or set failed (math $failed + 1)
            case rust
                if command -q rustup
                    rustup update && rustup upgrade
                    or set failed (math $failed + 1)
                else
                    echo (set_color yellow)"⚠️  rustup not found"(set_color normal)
                end
                
            case tldr
                if command -q tldr
                    tldr --update
                    or set failed (math $failed + 1)
                else
                    echo (set_color yellow)"⚠️  tldr not found"(set_color normal)
                end
                
            case uv
                if command -q uv
                    uv tool upgrade --all
                    or set failed (math $failed + 1)
                else
                    echo (set_color yellow)"⚠️  uv not found"(set_color normal)
                end
            case mise
                if command -q mise
                    mise update
                    or set failed (math $failed + 1)
                else
                    echo (set_color yellow)"⚠️  mise not found"(set_color normal)
                end                
            case '*'
                echo (set_color red)"❌ Unknown target: $name"(set_color normal)
                echo "Available: brew, conda, sdk, rust, tldr, uv"
                return 1
        end
        
        if test $status -eq 0
            echo (set_color green)"✓ $name updated successfully"(set_color normal)
        else
            echo (set_color red)"✗ $name update failed"(set_color normal)
        end
        echo ""
    end
    
    set -l duration (math (date +%s) - $start_time)
    set -l mins (math $duration / 60)
    set -l secs (math $duration % 60)
    
    if test $failed -eq 0
        echo (set_color --bold green)"✨ All updates completed in {$mins}m{$secs}s"(set_color normal)
    else
        echo (set_color --bold red)"⚠️  $failed update(s) failed, completed in {$mins}m{$secs}s"(set_color normal)
        return 1
    end
end
