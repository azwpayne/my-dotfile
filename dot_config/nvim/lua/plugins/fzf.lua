return {
  {
    "ibhagwan/fzf-lua",
    opts = {
      -- 界面样式
      winopts = {
        height = 0.85,
        width = 0.80,
        preview = {
          hidden = "nohidden",
          vertical = "down:45%",
        },
      },
      -- 文件搜索（使用 fd）
      files = {
        fd_opts = "--color=always --type f --hidden --follow --exclude .git --exclude node_modules",
      },
      -- 实时 grep（使用 rg）
      grep = {
        prompt = "Rg❯ ",
        rg_opts = "--column --line-number --no-heading --color=always --smart-case -g '!{.git,node_modules}/*'",
      },
    },
    -- 可选：自定义快捷键
    keys = {
      { "<leader>ff", "<cmd>FzfLua files<cr>",           desc = "Find Files" },
      { "<leader>/",  "<cmd>FzfLua live_grep<cr>",       desc = "Grep" },
      { "<leader>fr", "<cmd>FzfLua oldfiles<cr>",        desc = "Recent" },
      { "<leader>fb", "<cmd>FzfLua buffers<cr>",         desc = "Buffers" },
      { "<leader>fg", "<cmd>FzfLua git_files<cr>",       desc = "Git Files" },
      -- LSP 相关
      { "gd",         "<cmd>FzfLua lsp_definitions<cr>", desc = "Goto Definition" },
      { "gr",         "<cmd>FzfLua lsp_references<cr>",  desc = "References" },
    },
  },
}
