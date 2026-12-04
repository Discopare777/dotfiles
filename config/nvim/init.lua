-- bread's neovim config
-- keymaps are in lua/config/mappings.lua
-- install a patched font & ensure your terminal supports glyphs
-- enjoy :D

-- auto install vim-plug and plugins, if not found
local data_dir = vim.fn.stdpath('data')
if vim.fn.empty(vim.fn.glob(data_dir .. '/site/autoload/plug.vim')) == 1 then
    vim.cmd('silent !curl -fLo ' .. data_dir .. '/site/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim')
    vim.o.runtimepath = vim.o.runtimepath
    vim.cmd('autocmd VimEnter * PlugInstall --sync | source $MYVIMRC')
end

local vim = vim
local Plug = vim.fn['plug#']

vim.g.start_time = vim.fn.reltime()
vim.loader.enable() -- ⚡ SPEEEEEEEEEEED ⚡
vim.call('plug#begin')
Plug('lervag/vimtex')
Plug('MeanderingProgrammer/render-markdown.nvim')
Plug('hrsh7th/cmp-vsnip')
Plug('hrsh7th/vim-vsnip')
Plug('hrsh7th/nvim-cmp')
Plug('hrsh7th/cmp-buffer')
Plug('hrsh7th/cmp-nvim-lsp')
Plug('catppuccin/nvim', { ['as'] = 'catppuccin' }) --colorscheme
Plug('ellisonleao/gruvbox.nvim', { ['as'] = 'gruvbox' }) --colorscheme 2
Plug('uZer/pywal16.nvim', { [ 'as' ] = 'pywal16' }) --or, pywal colorscheme
Plug('nvim-lualine/lualine.nvim') --statusline
Plug('nvim-tree/nvim-web-devicons') --pretty icons
Plug('folke/which-key.nvim') --mappings popup
Plug('romgrk/barbar.nvim') --bufferline
Plug('goolord/alpha-nvim') --pretty startup
Plug('nvim-treesitter/nvim-treesitter') --improved syntax
Plug('mfussenegger/nvim-lint') --async linter
Plug('windwp/nvim-autopairs') --autopairs 
Plug('lewis6991/gitsigns.nvim') --git
Plug('numToStr/Comment.nvim') --easier comments
Plug('NvChad/nvim-colorizer.lua') --color highlight
Plug('ibhagwan/fzf-lua') --fuzzy finder and grep
Plug('numToStr/FTerm.nvim') --floating terminal
Plug('williamboman/mason.nvim')
Plug('williamboman/mason-lspconfig.nvim')
Plug('neovim/nvim-lspconfig')
vim.call('plug#end')

-- move config and plugin config to alternate files
require("config.theme")
require("config.mappings")
require("config.options")
require("config.autocmd")

require("plugins.alpha")
-- require("plugins.autopairs")
require("plugins.barbar")
require("plugins.colorizer")
require("plugins.colorscheme")
require("plugins.comment")
-- require("plugins.fterm")
-- require("plugins.fzf-lua")
require("plugins.gitsigns")
require("plugins.lualine")
require("plugins.nvim-lint")
-- require("plugins.nvim-tree")
-- require("plugins.treesitter")
-- require("plugins.twilight")
-- require("plugins.which-key")
require('render-markdown').setup({
    latex = { enabled = true },
})

vim.defer_fn(function() 
        --defer non-essential configs,
        --purely for experimental purposes:
        --this only makes a difference of +-10ms on initial startup
require("plugins.autopairs")
require("plugins.fterm")
require("plugins.fzf-lua")
require("plugins.treesitter")
require("plugins.which-key")
end, 100)

load_theme()

-- Fix Kitty 0.32 double-typing bug
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        io.stdout:write("\027[>1u")
    end,
})
vim.api.nvim_create_autocmd("VimLeavePre", {
    callback = function()
        io.stdout:write("\027[<1u")
    end,
})

-- ==========================================
-- Mason & Native LSP Config
-- ==========================================
require("mason").setup()
require("mason-lspconfig").setup({
    ensure_installed = { "arduino_language_server", "matlab_ls", "clangd", "pyright", "rust_analyzer" }
})

-- THE BRIDGE: Tells the language servers to send data to nvim-cmp
local capabilities = require('cmp_nvim_lsp').default_capabilities()

vim.lsp.config('matlab_ls', {
    capabilities = capabilities,
    settings = {
        MATLAB = {
            -- !!! CHANGE THIS PATH to your exact MATLAB installation directory if you have it !!!
            installPath = "/usr/local/MATLAB/R2026a/bin/matlab", 
            indexWorkspace = true,
            matlabConnectionTiming = "onStart",
        },
    },
})
vim.lsp.enable('matlab_ls')

-- Rust rust_analyzer
vim.lsp.config('rust_analyzer', {
    capabilities = capabilities,
})
vim.lsp.enable('rust_analyzer')

vim.lsp.config('arduino_language_server', {
    capabilities = capabilities,
    cmd = {
        "arduino-language-server",
        "-cli-config", os.getenv("HOME") .. "/.arduino15/arduino-cli.yaml",
        "-cli", "/usr/local/bin/arduino-cli",
        "-clangd", "clangd" 
    }
})
vim.lsp.enable('arduino_language_server')

vim.lsp.config('pyright', {
    capabilities = capabilities,
})
vim.lsp.enable('pyright')

-- ==========================================
-- Auto-Completion Engine (nvim-cmp)
-- ==========================================
local cmp = require('cmp')
cmp.setup({
  snippet = {
    expand = function(args)
      vim.snippet.expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-Space>'] = cmp.mapping.complete(), -- Press Ctrl+Space to manually force the menu open
    ['<Tab>'] = cmp.mapping.select_next_item(),
    ['<S-Tab>'] = cmp.mapping.select_prev_item(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' }, -- Primary: MATLAB/Arduino/Python
    { name = 'buffer' },   -- Fallback: Current file text
  })
})

-- ==========================================
-- Custom Keymaps & Commands (Actualizado)
-- ==========================================

-- F5: Standard Execution usando FTerm para Python
vim.keymap.set('n', '<F5>', function()
    vim.cmd('write') -- Automatically save the file before running
    local ft = vim.bo.filetype
    local file = vim.fn.expand('%:p') -- Obtiene la ruta completa del archivo actual

    if ft == 'matlab' then
        vim.cmd('!matlab -batch "cd(\'%:p:h\'); run(\'%:p\')"')
    elseif ft == 'python' then
        -- Usar FTerm para abrir la terminal flotante interactiva
        require('FTerm').run({'python3', file})
    else
        print("No F5 execution defined for filetype: " .. ft)
    end
end, { desc = 'Run script based on filetype (Interactive)' })

-- F6: Execution with Graphics
vim.keymap.set('n', '<F6>', function()
    vim.cmd('write')
    local ft = vim.bo.filetype

    if ft == 'matlab' then
        vim.cmd('!matlab -nodesktop -nosplash -r "cd(\'%:p:h\'); run(\'%:p\'); waitfor(gcf); quit"')
    elseif ft == 'python' then
        -- Python libraries like Matplotlib naturally pause execution when a plot is shown
        vim.cmd('!python3 "%"') 
    else
        print("No F6 execution defined for filetype: " .. ft)
    end
end, { desc = 'Run script (With Graphics / Interactive)' })

-- Custom Bookmark to jump straight to Uni files across both directories
vim.api.nvim_create_user_command('Uni', function()
  require('fzf-lua').files({
    cwd = '~/Documents/UNIVERSIDAD',
    cmd = 'find . \\( -name "*.m" -o -name "*.py" \\) -type f'
  })
end, {})

-- Smart file creation based on extension

-- Smart file creation based on extension
vim.api.nvim_create_user_command('NewUni', function(opts)
  local filename = opts.args
  local base_path = vim.fn.expand('~/Documents/UNIVERSIDAD/')
  local full_path = ""

  if filename:match('%.py$') then
    -- If it ends in .py, route to EIE200
    full_path = base_path .. 'EIE200/' .. filename
  elseif filename:match('%.m$') then
    -- If it ends in .m, route to EIE100
    full_path = base_path .. 'EIE100/' .. filename
  else
    -- Fallback: Uses exactly what you typed without appending .m
    -- Currently defaults to EIE100, change to '' if you want it in the root folder
    full_path = base_path .. 'EIE100/' .. filename
  end
  
  -- Create the destination folder if it doesn't already exist
  vim.fn.mkdir(vim.fn.fnamemodify(full_path, ':h'), 'p')

  -- Expand the path and open the file
  vim.cmd('edit ' .. full_path)
  
end, { nargs = 1, desc = 'Create a new Uni script (.m -> EIE100, .py -> EIE200)' })

vim.g.vimtex_view_method = 'zathura'
vim.g.vimtex_compiler_method = 'latexmk' -- Esto automatiza las múltiples pasadas de compilación
