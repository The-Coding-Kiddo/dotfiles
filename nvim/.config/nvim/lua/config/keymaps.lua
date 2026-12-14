-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
-- Press Ctrl + t to open a terminal split at the bottom
-- Native floating terminal-- Native floating terminal
local state = {
  buf = -1,
  win = -1,
}

local function open_float_term()
  if not vim.api.nvim_buf_is_valid(state.buf) then
    state.buf = vim.api.nvim_create_buf(false, true)
  end

  local width = math.floor(vim.o.columns * 0.85)
  local height = math.floor(vim.o.lines * 0.85)

  state.win = vim.api.nvim_open_win(state.buf, true, {
    relative = "editor",
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = math.floor((vim.o.lines - height) / 2),
    style = "minimal",
    border = "rounded",
  })

  if vim.bo[state.buf].buftype ~= "terminal" then
    vim.fn.termopen(os.getenv("SHELL"))
  end

  vim.cmd("startinsert")
end

local function toggle_float_term()
  if vim.api.nvim_win_is_valid(state.win) then
    vim.api.nvim_win_hide(state.win)
  else
    open_float_term()
  end
end

vim.keymap.set({ "n", "t" }, "<C-CR>", toggle_float_term, { desc = "Toggle floating terminal" })

-- Horizontal terminal at bottom
vim.keymap.set("n", "<leader>th", "<cmd>split | terminal<cr>", { desc = "Horizontal terminal" })

-- Vertical terminal on side
vim.keymap.set("n", "<leader>tv", "<cmd>vsplit | terminal<cr>", { desc = "Vertical terminal" })

-- kill LazyVim's buffer-local codelens map so <leader>cc reaches Claude Code
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    vim.schedule(function()
      pcall(vim.keymap.del, "n", "<leader>cc", { buffer = ev.buf })
      pcall(vim.keymap.del, "v", "<leader>cc", { buffer = ev.buf })
    end)
  end,
})
vim.keymap.set({ "n", "v", "i" }, "<LeftMouse>", "<Nop>")
