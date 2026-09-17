local lsp = require 'lspconfig'
local runtime_path = vim.split(package.path, ";")
table.insert(runtime_path, "lua/?.lua")
table.insert(runtime_path, "lua/?/init.lua")

-- Specify how the border looks like
local border = {
  { '┌', 'FloatBorder' },
  { '─', 'FloatBorder' },
  { '┐', 'FloatBorder' },
  { '│', 'FloatBorder' },
  { '┘', 'FloatBorder' },
  { '─', 'FloatBorder' },
  { '└', 'FloatBorder' },
  { '│', 'FloatBorder' },
}

local hover = vim.lsp.buf.hover
---@diagnostic disable-next-line: duplicate-set-field
vim.lsp.buf.hover = function()
  return hover({
    max_width = 100,
    max_height = 14,
    border = border,
  })
end

-- Add border to the diagnostic popup window
vim.diagnostic.config({
  virtual_text = {
    prefix = '■ ', -- Could be '●', '▎', 'x', '■', , 
  },
  float = { border = border },
})

local capabilities = require('cmp_nvim_lsp').default_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

local on_attach = function(client)
  vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end, { buffer = 0 })
  vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = 0 });
  vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, { buffer = 0 });
  vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, { buffer = 0 });
  vim.keymap.set("n", "<leader>gr", require('telescope.builtin').lsp_references, { buffer = 0 });
  vim.keymap.set("n", "<leader>ee", function() vim.diagnostic.open_float() end, { buffer = 0 });
end

vim.keymap.set("n", "<leader>ca", function()
  vim.lsp.buf.code_action()
end, { buffer = true, desc = "LSP Code Action" })

vim.lsp.enable('gleam')

-- SETUPS
-- Sumneko Lua
lsp.lua_ls.setup {
  on_attach = on_attach,
  settings = {
    Lua = {
      runtime = {
        -- Tell the language server which version of Lua you're using (most likely LuaJIT in the case of Neovim)
        version = 'LuaJIT',
      },
      diagnostics = {
        -- Get the language server to recognize the `vim` global
        globals = { 'vim' },
      },
      workspace = {
        -- Make the server aware of Neovim runtime files
        library = vim.api.nvim_get_runtime_file("", true),
      },
      -- Do not send telemetry data containing a randomized but unique identifier
      telemetry = {
        enable = false,
      },
    },
  },
}

-- Emmet
lsp.emmet_ls.setup {}

-- HTML
lsp.html.setup {
  capabilities = capabilities,
}

-- CSS
lsp.cssls.setup {
  capabilities = capabilities,
}

-- Biome
lsp.biome.setup {}

-- Javascript
lsp.eslint.setup {
  on_attach = on_attach,
}

--TypeScript
lsp.ts_ls.setup {
  on_attach = on_attach,
  single_file_support = false,
  root_dir = require("lspconfig").util.root_pattern({ "package.json", "tsconfig.json" }),
}

-- Svelte
lsp.svelte.setup {
  on_attach = on_attach,
  cmd = { 'svelteserver', '--stdio' },
  filetypes = { 'svelte' },
  settings = {
    svelte = {
      ["enable-ts-plugin"] = true,
    },
  }
}

--Astro
lsp.astro.setup {}

-- Tailwind
lsp.tailwindcss.setup {}
