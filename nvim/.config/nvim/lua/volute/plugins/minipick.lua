local MiniPick = require("mini.pick")
MiniPick.setup()

-- Use mini.pick for vim.ui.select (LSP code actions, etc.)
vim.ui.select = MiniPick.ui_select

local map = function(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { desc = desc })
end

map("<leader>pf", MiniPick.builtin.files, "Find files")
map("<leader>ps", MiniPick.builtin.grep_live, "Live grep")
map("<leader>pg", function()
  MiniPick.builtin.files({ tool = "git" })
end, "Git files")
map("<leader>fc", function()
  MiniPick.builtin.grep({ pattern = vim.fn.expand("<cword>") })
end, "Grep word under cursor")
map("<leader>pb", MiniPick.builtin.buffers, "Buffers")
map("<leader>vh", MiniPick.builtin.help, "Help tags")
map("<leader>pr", MiniPick.builtin.resume, "Resume last picker")
