
vim.cmd([[
  filetype plugin indent on
  syntax enable
]])

vim.o.number = true 
vim.o.guifont = "JetBrains Mono:h12:b"  -- h14 = 14pt
vim.opt.termguicolors = true


-- ==========================
-- Minimal auto-closing brackets and quotes
-- ==========================

-- Function to insert pair and move cursor in between
-- These are extra configs
require('config.vimtex')
require('config.lazy')



local colors = {
    foreground = "#dcdcdc",
    background = "#1e1e1e",
    cyan       = "#56b6c2",
    pink       = "#c678dd",
    yellow     = "#e5c07b",
    orange     = "#d19a66",
    red        = "#e06c75",
    purple     = "#9d7cd8",
    green      = "#98c379",
    comment    = "#5c6370",
    selection  = "#3e4452"
}

-- General syntax highlighting for lua

vim.api.nvim_set_hl(0, "Visual",        { bg = "#5f5fff", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "Normal",        { fg = colors.foreground, bg = colors.background })
vim.api.nvim_set_hl(0, "Comment",       { fg = colors.comment, italic = true })
vim.api.nvim_set_hl(0, "Keyword",       { fg = colors.pink, bold = false })
vim.api.nvim_set_hl(0, "Function",      { fg = colors.cyan })
vim.api.nvim_set_hl(0, "String",        { fg = colors.yellow })
vim.api.nvim_set_hl(0, "Number",        { fg = colors.orange })
vim.api.nvim_set_hl(0, "Operator",      { fg = colors.green })
vim.api.nvim_set_hl(0, "Error",         { fg = colors.red, bold = true })
vim.api.nvim_set_hl(0, "Type",          { fg = colors.purple })


-- General syntax highlighting for python

vim.api.nvim_set_hl(0, "pythonBuiltin", { fg = colors.orange })  -- built-in functions
vim.api.nvim_set_hl(0, "pythonFunction", { fg = colors.cyan })   -- function names
vim.api.nvim_set_hl(0, "pythonOperator", { fg = colors.green })
vim.api.nvim_set_hl(0, "pythonNumber", { fg = colors.orange })

vim.api.nvim_set_hl(0, "texStatement", { fg = colors.pink })  -- commands like \section
vim.api.nvim_set_hl(0, "texBeginEnd", { fg = colors.cyan })   -- \begin, \end
vim.api.nvim_set_hl(0, "texMathZone", { fg = colors.orange }) -- math environments
vim.api.nvim_set_hl(0, "texComment",  { fg = colors.comment, italic = true })

-- Abbreviations 
-- Insert-mode abbreviation for LaTeX expected value
vim.cmd([[iabbrev \E \mathbb{E}]])
vim.cmd([[iabbrev \V \mathrm{Var}]])
vim.cmd([[iabbrev \P \mathbb{P}]])

vim.schedule(function()
  vim.cmd.colorscheme("midnight")
end)


