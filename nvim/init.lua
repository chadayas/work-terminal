
vim.cmd([[
  filetype plugin indent on
  syntax enable
]])

vim.o.number = true 
vim.o.guifont = "JetBrains Mono:h12:b"  -- h14 = 14pt
vim.opt.termguicolors = true


vim.g.netrw_liststyle = 3
vim.g.netrw_banner = 0
vim.keymap.set("n", "<Space>e", "<cmd>Lexplore 30<CR>", { desc = "Toggle file tree" })

require('config.vimtex')
require('config.lazy')
vim.cmd.colorscheme("graphite")

-- Insert-mode abbreviation for LaTeX expected value
vim.cmd([[iabbrev \E \mathbb{E}]])
vim.cmd([[iabbrev \V \mathrm{Var}]])
vim.cmd([[iabbrev \P \mathbb{P}]])



