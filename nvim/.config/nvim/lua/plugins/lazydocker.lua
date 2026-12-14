return {
  -- We don't need a plugin repository, we are just registering a native keymap
  dir = vim.fn.stdpath("config"),
  keys = {
    {
      "<leader>kk",
      function()
        -- Ensure the binary is present before spawning the floating terminal
        if vim.fn.executable("lazydocker") == 1 then
          -- Uses LazyVim's integrated floating shell executor
          Snacks.terminal("lazydocker", {
            esc_esc = false,
            ctrl_hjkl = false,
          })
        else
          vim.notify("lazydocker binary not found! Run: sudo pacman -S lazydocker", vim.log.levels.ERROR)
        end
      end,
      desc = "Lazydocker Dashboard",
    },
  },
}
