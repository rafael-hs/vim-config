--local elixir = require("elixir")
--local elixirls = require("elixir.elixirls")

-- Mason Setup
require("mason").setup({
    ui = {
        icons = {
            package_installed = "",
            package_pending = "",
            package_uninstalled = "",
        },
    }
})

-- Mason LSP Config
require("mason-lspconfig").setup({
  ensure_installed = {
    "lua_ls",
    "rust_analyzer",
    "gopls",
  },
  automatic_installation = true,
})

-- Configurações compartilhadas
local lspconfig = require('lspconfig')
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)

local on_attach = function(client, bufnr)
  print('LSP started for ' .. client.name)
end

-- Setup handlers - configuração centralizada dos LSP servers
require("mason-lspconfig").setup_handlers {
  -- Handler padrão para servidores sem configuração especial
  function(server_name)
    lspconfig[server_name].setup({
      capabilities = capabilities,
      on_attach = on_attach,
    })
  end,

  -- Configurações específicas por servidor
  ["lua_ls"] = function()
    lspconfig.lua_ls.setup({
      capabilities = capabilities,
      on_attach = on_attach,
    })
  end,

  ["rust_analyzer"] = function()
    lspconfig.rust_analyzer.setup({
      capabilities = capabilities,
      on_attach = on_attach,
      settings = {
        ['rust-analyzer'] = {},
      },
    })
  end,

  ["elixirls"] = function()
    lspconfig.elixirls.setup({
      cmd = { "/Users/rafaelhs/.elixir-ls/release/language_server.sh" },
      capabilities = capabilities,
      on_attach = on_attach,
      flags = {
        debounce_text_changes = 300,
      },
      settings = {
        elixirLS = {
          dialyzerEnabled = true,
          fetchDeps = true,
          enableTestLenses = true,
          suggestSpecs = true,
        },
      },
    })
  end,

  ["erlangls"] = function()
    lspconfig.erlangls.setup({
      capabilities = capabilities,
      on_attach = on_attach,
    })
  end,

  ["gopls"] = function()
    lspconfig.gopls.setup({
      capabilities = capabilities,
      on_attach = on_attach,
      cmd = {"gopls"},
      filetypes = {"go", "gomod", "gowork", "gotmpl"},
    })
  end,
}
