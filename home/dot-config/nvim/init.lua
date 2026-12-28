vim.cmd([[
  set number relativenumber
  set ignorecase smartcase
  set notermguicolors
  set clipboard=unnamedplus
  set nofoldenable

  set colorcolumn=80
  highlight ColorColumn cterm=NONE ctermbg=236
  color slate

  augroup language_dependant_settings
          autocmd!
          autocmd Filetype c\|cpp setlocal sw=2 sts=2 et fdm=syntax
          autocmd Filetype python setlocal sw=4 sts=4 et fdm=indent
          autocmd Filetype java\|javascript\|typescript setlocal sw=2 sts=2 et fdm=syntax
          autocmd Filetype toml setlocal sw=2 sts=2 et
  augroup END
  
  " this should be adjusted depending on the project: c -> 1, cpp -> 0
  let g:c_syntax_for_h = 1
]])

-- toogle diagnostics using <space>ud
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.keymap.set("n", "<leader>ud", function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Toggle diagnostics" })

-- plugins
vim.pack.add({
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/lewis6991/gitsigns.nvim',
  'https://github.com/nvim-mini/mini.diff',
  'https://github.com/preservim/tagbar',
  'https://github.com/tpope/vim-fugitive',
  'https://github.com/pechorin/any-jump.vim',

  'https://github.com/robertmeta/nofrils',
  {
    src = 'https://github.com/junegunn/fzf',
    build = function()
      vim.fn['fzf#install']()
    end,
  },
  'https://github.com/junegunn/fzf.vim',

  --'https://github.com/esmuellert/codediff.nvim',
  'https://github.com/dlyongemallo/diffview-plus.nvim',

  'https://github.com/iamcco/markdown-preview.nvim', -- run :call mkdp#util#install() to complete installation process
  -- 'https://github.com/MeanderingProgrammer/render-markdown.nvim',
})

vim.pack.add({
  {
    src = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
    version = vim.version.range('3')
  },
  -- dependencies
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/MunifTanjim/nui.nvim",
  -- optional, but recommended
  "https://github.com/nvim-tree/nvim-web-devicons",
})

-- tagbar dependency
-- in openbsd install uctags and uncomment following line
--let g:tagbar_ctags_bin="uctags"
--vim.g.tagbar_ctags_bin="uctags"
-- in debian: sudo apt install universal-ctags
if vim.uv.os_uname().sysname == "Darwin" then
	vim.g.tagbar_ctags_bin="/opt/homebrew/bin/ctags"
elseif vim.uv.os_uname().sysname == "OpenBSD" then
	vim.g.tagbar_ctags_bin="uctags"
end

-- apt install clangd
vim.lsp.enable('clangd')

-- https://github.com/eclipse-jdtls/eclipse.jdt.ls
vim.lsp.enable('jdtls')

-- npm install -g pyright
-- pip install pyright
vim.lsp.enable('pyright')
-- pip install "python-lsp-server[all]" && pip install pylsp-mypy
-- vim.lsp.enable('pylsp')

-- npm install -g typescript typescript-language-server
vim.lsp.enable('ts_ls')

-- npm install -g @postgres-language-server/cli
-- vim.lsp.enable('postgres_lsp')

-- apt install gopls
-- vim.lsp.enable('gopls')

-- rustup toolchain add rust-analyzer
-- rustup update
vim.lsp.enable('rust_analyzer')

local on_attach = function(client, bufnr)
  vim.treesitter.stop(bufnr)
end

require('mini.diff').setup()

