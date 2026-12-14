-- refer to https://github.com/kdheepak/lazygit.nvim#usage
local path = require("x/path")
local _ = require('lazygit')

vim.g.lazygit_use_custom_config_file_path = 1
vim.g.lazygit_config_file_path = path.join(vim.env.DOTFILE_PATH, "lazygit", "config.yaml")

vim.g.lazygit_floating_window_winblend = 0
vim.g.lazygit_floating_window_scaling_factor = 0.9
vim.g.lazygit_floating_window_border_chars = { '╭', '─', '╮', '│', '╯', '─', '╰', '│' }
vim.g.lazygit_floating_window_use_plenary = 1

-- fallback to 0 if neovim-remote is not installed
-- vim.g.lazygit_use_neovim_remote = 0

-- enable worktree-aware cwd/buffer sync when lazygit switches worktrees
-- vim.g.lazygit_worktree_switch = 0

-- optional function callback when exiting lazygit (useful for example to refresh some UI elements after lazy git has made some changes)
-- vim.g.lazygit_on_exit_callback = nil
