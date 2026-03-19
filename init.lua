--[[
Neovim init file
Maintainer: Rafael HS
--]]

-- Import Packer FIRST
require('packer_init')

-- Import Lua modules

-- Global imports (these don't depend on plugins)
require('globals.mapping')
require('globals.options')
require('globals.themes')

-- Function to safely require plugin configs
local function safe_require(module)
  local ok, err = pcall(require, module)
  if not ok then
    vim.notify("Error loading " .. module .. ": " .. err, vim.log.levels.WARN)
  end
end

-- Utils (load with protection)
safe_require('plugins.utils.bufferline')
safe_require('plugins.utils.chad')
safe_require('plugins.utils.fold_text')
safe_require('plugins.utils.git_blame')
safe_require('plugins.utils.lualine')
safe_require('plugins.utils.nerd_commenter')
safe_require('plugins.utils.undotree')
safe_require('plugins.utils.vim_fugitive')
safe_require('plugins.utils.vim_signify')
safe_require('plugins.utils.vim_telescope')
safe_require('plugins.utils.devicons')

-- Programming Languages (load with protection)
safe_require('plugins.langs.ale')
safe_require('plugins.langs.treesitter')
safe_require('plugins.langs.spectre')
safe_require('plugins.langs.ultisnips')
safe_require('plugins.langs.luasnip')
safe_require('plugins.langs.vim_test')

-- LSP Config (load with protection)
safe_require('plugins.langs.elixir')
safe_require('plugins.langs.lsp')
safe_require('plugins.langs.cmp')
safe_require('plugins.langs.mason')

-- DAP's Config (load with protection)
safe_require('plugins.dap.nvim_dap_go')
