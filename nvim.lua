vim.opt.smartindent = true
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.colorcolumn = '80'
vim.opt.listchars = 'tab:▸·,eol:¶,trail:·'
vim.opt.swapfile = false
vim.opt.scrolloff = 15

vim.pack.add({
  'https://github.com/nvim-mini/mini.basics',
  'https://github.com/nvim-mini/mini.pick',
  'https://github.com/nvim-mini/mini.statusline',
  'https://github.com/nvim-mini/mini.completion',
  'https://github.com/nvim-mini/mini.align',
  'https://github.com/nvim-mini/mini.comment',
  'https://github.com/nvim-mini/mini.icons',
  'https://github.com/nvim-mini/mini.pairs',
  'https://github.com/nvim-mini/mini.keymap',
  'https://github.com/nvim-mini/mini.trailspace',
  'https://github.com/nvim-mini/mini.diff',
  'https://github.com/nvim-mini/mini.animate',
  'https://github.com/nvim-focus/focus.nvim',
  'https://github.com/nvim-mini/mini-git',
  'https://github.com/tpope/vim-fugitive',
  'https://github.com/tpope/vim-vinegar',
  'https://github.com/lambdalisue/vim-suda',
  'https://github.com/mhinz/vim-startify'
})

require('mini.basics').setup({ mappings = {} })
require('mini.pick').setup()
require('mini.git').setup()
require('mini.statusline').setup()
require('mini.completion').setup()
require('mini.align').setup()
require('mini.comment').setup()
require('mini.pairs').setup()
require('mini.icons').setup()
require('mini.trailspace').setup()
require('mini.diff').setup({ mappings = {}, view = { style = 'sign' } })
require('mini.animate').setup()
require('focus').setup()

vim.keymap.set('n', '<Space>', ':')
vim.keymap.set('n', 'Q', '<nop>')
vim.keymap.set('n', '<leader>w', ':w<CR>')
vim.keymap.set('n', '<C-p>', '<cmd>lua MiniPick.builtin.files()<cr>')
vim.keymap.set('n', '<leader>W', ':SudaWrite<cr>')

local map_multistep = require('mini.keymap').map_multistep
map_multistep('i', '<Tab>',   { 'pmenu_next' })
map_multistep('i', '<S-Tab>', { 'pmenu_prev' })
map_multistep('i', '<CR>',    { 'pmenu_accept', 'minipairs_cr' })

vim.api.nvim_create_autocmd(
  { 'BufWritePre' }, { pattern = '*', callback = MiniTrailspace.trim }
)
