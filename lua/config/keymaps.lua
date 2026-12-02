local map = vim.keymap.set

-- map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
-- map("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit" })

-- Better window navigation
-- map("n", "<C-h>", "<C-w>h")
-- map("n", "<C-j>", "<C-w>j")
-- map("n", "<C-k>", "<C-w>k")
-- map("n", "<C-l>", "<C-w>l")

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<cr>")

-- Quick file explorer when needed
map("n", "-", "<cmd>Oil<cr>", { desc = "Open parent directory" })

-- Display error, helps with overflow
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "[d]iagnostics under cursor" })
