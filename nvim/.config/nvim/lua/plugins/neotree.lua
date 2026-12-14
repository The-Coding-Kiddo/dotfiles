return {
  "nvim-neo-tree/neo-tree.nvim",
  keys = {
    -- Hitting spacebar then 'e' will now strictly focus the sidebar, never split or toggle off
    { "<leader>e", "<cmd>Neotree focus<cr>", desc = "Focus Neo-tree" },
  },
}
-- return {
--   "nvim-neo-tree/neo-tree.nvim",
--   enabled = false,
-- }
