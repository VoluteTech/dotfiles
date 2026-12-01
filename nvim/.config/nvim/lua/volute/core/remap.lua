vim.g.mapleader = " "

-- vim.keymap.set('n', '<leader>pv', vim.cmd.Ex)
vim.keymap.set('i', '<C-c>', '<Esc>')
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line up" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line down" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", {})
vim.keymap.set("n", "<C-u>", "<C-u>zz", {})
vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- For sourcing and executing lua files
vim.keymap.set("n", "<leader><leader>x", "<cmd>source %<CR>")
vim.keymap.set("n", "<leader>x", ":.lua<CR>")
vim.keymap.set("v", "<leader>x", ":lua<CR>")

-- Moving in the quickfix list
vim.keymap.set("n", "<M-j>", "<cmd>cnext<CR>")
vim.keymap.set("n", "<M-k>", "<cmd>cprev<CR>")

-- Diagnostics with the quickfix list
vim.keymap.set("n", "<leader>lq", function()
  vim.fn.setqflist(vim.diagnostic.toqflist(vim.diagnostic.get(0, {
    severity = vim.diagnostic.severity.ERROR
  })), "r")
  vim.cmd.copen()
end, { desc = "Open errors of the current buffer in the quickfix list" })

