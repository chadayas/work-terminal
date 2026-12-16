
vim.cmd([[
  filetype plugin indent on
  syntax enable
]])

vim.o.number = true 
vim.o.guifont = "JetBrains Mono:h12:b"  -- h14 = 14pt
vim.opt.termguicolors = true


vim.o.signcolumn = 'yes'
vim.cmd.colorscheme("graphite")

require('config.vimtex')
require('config.lazy')

-- Insert-mode abbreviation for LaTeX expected value
vim.cmd([[iabbrev \E \mathbb{E}]])
vim.cmd([[iabbrev \V \mathrm{Var}]])
vim.cmd([[iabbrev \P \mathbb{P}]])



