# # 将 fzf 的高级绑定从 FZF_DEFAULT_OPTS 中提取出来
# # 使配置更易维护
#
# # Git 相关绑定
# bind --mode default \cg '_fzf_search_git_log'
# bind --mode default \cs '_fzf_search_git_status'
#
# # 目录跳转
# bind --mode default \cz '_fzf_search_zoxide'
#
# # 历史记录（覆盖默认 Ctrl+R）
# bind --mode default \cr '_fzf_search_history'
#
# # 进程管理
# bind --mode default \cp '_fzf_search_processes'
#
# # 变量搜索
# bind --mode default \cv $_fzf_search_vars_command
