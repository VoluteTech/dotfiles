require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "ts_ls", "gopls", "lua_ls", "tailwindcss", "emmet_ls", "angularls", "zls", "vue_ls" },
})

local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config('angularls', {
  capabilities = capabilities,
  on_attach = function(client)
    client.server_capabilities.renameProvider = false
  end,
})

vim.filetype.add({
  extension = {
    html = function(path)
      if vim.fs.root(path, { 'angular.json', 'nx.json' }) then
        return 'htmlangular'
      end
      return 'html'
    end,
  },
})

vim.treesitter.language.register('angular', 'htmlangular')

vim.lsp.config('lua_ls', {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { '.luarc.json', '.luarc.jsonc', '.git' },
  capabilities = capabilities,
  settings = {
    Lua = {
      runtime = {
        version = 'LuaJIT',
      },
      diagnostics = {
        globals = { 'vim' },
      },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false,
      },
      telemetry = {
        enable = false,
      },
    },
  },
})

vim.lsp.config('gopls', {
  cmd = { 'gopls' },
  filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
  root_markers = { 'go.work', 'go.mod', '.git' },
  capabilities = capabilities,
  settings = {
    gopls = {
      analyses = { unusedparams = true },
      staticcheck = true,
    },
  },
})

vim.lsp.config('ts_ls', {
  cmd = { 'typescript-language-server', '--stdio' },
  filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'vue' },
  root_markers = { 'tsconfig.json', 'package.json', '.git' },
  capabilities = capabilities,
  init_options = {
    plugins = {
      {
        name = '@vue/typescript-plugin',
        location = vim.fn.stdpath('data') .. '/mason/packages/vue-language-server/node_modules/@vue/language-server',
        languages = { 'vue' },
      },
    },
  },
})

vim.lsp.config('tailwindcss', {
  cmd = { 'tailwindcss-language-server', '--stdio' },
  filetypes = { 'html', 'htmlangular', 'css', 'javascriptreact', 'typescriptreact' },
  root_markers = { 'tailwind.config.js', 'tailwind.config.ts', 'postcss.config.js' },
  capabilities = capabilities,
})

vim.lsp.config('sqls', {
  capabilities = capabilities,
})

vim.lsp.config('emmet_ls', {
  capabilities = capabilities,
  filetypes = { "html", "htmlangular", "css", "typescriptreact", "javascriptreact", "markdown" },
  init_options = {
    html = {
      options = {
        ["output.selfClosingStyle"] = "xhtml",
      },
    },
    showExpandedAbbreviation = "always",
    showAbbreviationSuggestions = true,
  },
})

vim.lsp.config('zls', {
  cmd = { 'zls' },
  filetypes = { 'zig', 'zir' },
  root_markers = { 'zls.json', 'build.zig', '.git' },
  capabilities = capabilities,
})

vim.lsp.enable({ 'lua_ls', 'gopls', 'ts_ls', 'tailwindcss', 'sqls', 'emmet_ls', 'angularls', 'zls', 'vue_ls' })

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local opts = { buffer = args.buf }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>vca", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "<leader>vrr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "<leader>vrn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
    vim.keymap.set("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", opts)
    vim.keymap.set("n", "[d", function()
      vim.diagnostic.jump({ count = -1, float = true })
    end, opts)
    vim.keymap.set("n", "]d", function()
      vim.diagnostic.jump({ count = 1, float = true })
    end, opts)
    vim.keymap.set("n", "<leader>lq", function()
      vim.diagnostic.setqflist({ bufnr = args.buf, severity = vim.diagnostic.severity.ERROR, open = true })
    end, opts)
  end,
})

vim.diagnostic.config({
    virtual_text = { prefix = "●" },
    update_in_insert = false,
    underline = true,
    severity_sort = true,
    float = {
        focusable = false,
        style = "minimal",
        border = "rounded",
        source = true,
        header = "",
        prefix = "",
    },
})

local signs = { Error = " ", Warn = " ", Hint = " ", Info = " " }
for type, icon in pairs(signs) do
    local name = "DiagnosticSign" .. type
    vim.fn.sign_define(name, { text = icon, texthl = name, numhl = "" })
end

vim.keymap.set("n", "<leader>lx", function()
  local current = vim.diagnostic.config().virtual_text
  vim.diagnostic.config({ virtual_text = not current })
end, { desc = "Toggle diagnostic" })

