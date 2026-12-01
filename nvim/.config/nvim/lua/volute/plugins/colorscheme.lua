local theme_file = vim.fn.expand("~/.local/state/omarchy/current/theme/neovim.lua")
local specs = dofile(theme_file)
local plugins = {}
local colorscheme

for _, spec in ipairs(specs) do
  if spec[1] == "LazyVim/LazyVim" then
    colorscheme = spec.opts.colorscheme
  else
    for _, dependency in ipairs(spec.dependencies or {}) do
      table.insert(plugins, { src = "https://github.com/" .. dependency })
    end
    table.insert(plugins, {
      src = "https://github.com/" .. spec[1],
      name = spec.name,
      version = spec.branch,
    })
  end
end

assert(colorscheme, "Omarchy theme does not specify a Neovim colorsceme")
vim.pack.add(plugins)

for _, spec in ipairs(specs) do
  if spec.opts and spec.name == "aether" then
    require("aether").setup(spec.opts)
  elseif spec.opts and spec[1] == "catppuccin/nvim" then
    require("catppuccin").setup(spec.opts)
  end
end

vim.cmd.colorscheme(colorscheme)

