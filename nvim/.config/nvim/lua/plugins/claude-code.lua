return {
  "greggh/claude-code.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    {
      "<leader>cc",
      function()
        -- window-local cd so the global cwd stays intact
        vim.cmd("lcd " .. vim.fn.fnameescape(vim.fn.expand("%:p:h")))
        vim.cmd("ClaudeCode")
      end,
      desc = "Claude Code (current file dir)",
    },
  },
  config = function()
    require("claude-code").setup({
      git = { use_git_root = false },
      window = { position = "float", split_ratio = 0.4 },
    })
  end,
}
