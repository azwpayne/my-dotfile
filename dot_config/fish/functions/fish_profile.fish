function fish_profile --description "Profile fish startup time"
    hyperfine -w 10 'fish -i -c exit'
end

# function fish-benchmark --description 'Benchmark fish startup time'
#     echo (set_color cyan)"🏁 Fish Shell Startup Benchmark"(set_color normal)
#     echo (set_color cyan)"═══════════════════════════════════════"(set_color normal)
#
#     set -l total_time 0
#     set -l runs 10
#
#     for i in (seq 1 $runs)
#         set -l start (date +%s%N)
#         fish -c "exit" 2>/dev/null
#         set -l end_time (date +%s%N)
#         set -l duration (math "($end_time - $start) / 1000000")
#         set total_time (math $total_time + $duration)
#     end
#
#     set -l avg_time (math $total_time / $runs)
#
#     echo (set_color green)"Average startup time over $runs runs:"(set_color normal)
#
#     if test $avg_time -lt 200
#         set -l color green
#     else if test $avg_time -lt 500
#         set -l color yellow
#     else
#         set -l color red
#     end
#
#     echo (set_color $color)"  {$avg_time}ms"(set_color normal)
#
#     echo "\n💡 Tips:"
#     echo "  • < 200ms: Excellent 🚀"
#     echo "  • 200-500ms: Good 👍"
#     echo "  • > 500ms: Consider optimization ⚠️"
# end
