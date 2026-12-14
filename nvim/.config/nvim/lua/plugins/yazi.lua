return {
  -- 1. Configure the Yazi plugin
  {
    "mikavilpas/yazi.nvim",
    event = "VeryLazy",
    keys = {
      {
        "<leader>-",
        function()
          require("yazi").yazi()
        end,
        desc = "Open Yazi at current file",
      },
      {
        "<leader>cw",
        function()
          require("yazi").toggle_cwd()
        end,
        desc = "Resume Yazi in current working directory",
      },
    },
    opts = {
      open_for_directories = true,
      keymaps = {
        show_help = "<f1>",
      },
    },
  },

  -- 2. Configure LazyVim's built-in snacks.nvim for image support
  {
    "folke/snacks.nvim",
    opts = {
      image = {
        enabled = true,
      },
    },
  },
}
