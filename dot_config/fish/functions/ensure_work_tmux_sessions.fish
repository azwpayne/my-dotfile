function ensure_work_tmux_sessions --description "Create default work tmux sessions if missing"
    command -q tmux; or return 0

    for s in dev ops tst qa rev
        set -l session_dir "$HOME/WorkSpace/project/individual/$s"

        if not test -d "$session_dir"
            echo (set_color yellow)"⚠️  Missing directory: $session_dir"(set_color normal)
            continue
        end

        tmux has-session -t "=$s" 2>/dev/null; or tmux new-session -d -s "$s" -c "$session_dir" 2>/dev/null
    end
end
