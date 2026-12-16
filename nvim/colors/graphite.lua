vim.o.background = 'dark'
vim.cmd('highlight clear')
vim.g.colors_name = 'graphite'

local groups = {
  Normal = { fg = '#dedede', bg = '#242424' },
  NormalFloat = { fg = '#dedede', bg = '#303030' },
  FloatBorder = { fg = '#929292', bg = '#303030' },
  LineNr = { fg = '#929292' },
  CursorLine = { bg = '#303030' },
  CursorLineNr = { fg = '#ffffff', bold = true },
  WinSeparator = { fg = '#555555' },
  StatusLine = { fg = '#ffffff', bg = '#484848', bold = true },
  StatusLineNC = { fg = '#bcbcbc', bg = '#303030' },
  Visual = { bg = '#505050' },
  Search = { fg = '#191919', bg = '#d8bd91' },
  Pmenu = { link = 'NormalFloat' },
  PmenuSel = { link = 'Visual' },
  Directory = { fg = '#c4d2df', bold = true },
  NonText = { fg = '#686868' },
  Comment = { fg = '#a0a0a0', italic = true },
  Statement = { fg = '#eeeeee', bold = true },
  Identifier = { fg = '#dedede' },
  Function = { fg = '#afc8df' },
  Type = { fg = '#bdcaca' },
  String = { fg = '#b9ccb2' },
  Constant = { fg = '#d8bd91' },
  Special = { fg = '#c6b9ce' },
  PreProc = { link = 'Special' },
  Operator = { fg = '#bcbcbc' },
  Delimiter = { fg = '#bcbcbc' },
  Error = { fg = '#df9696', bold = true },
  NeoTreeGitModified = { fg = '#afc8df' },
  NeoTreeGitUntracked = { fg = '#d8bd91' },
  GitSignsAdd = { fg = '#b9ccb2' },
  GitSignsChange = { fg = '#afc8df' },
  GitSignsDelete = { fg = '#df9696' },
}
for name, style in pairs(groups) do
  vim.api.nvim_set_hl(0, name, style)
end
