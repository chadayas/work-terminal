local function mode(accent)
  return {
    a = { fg = '#191919', bg = accent, gui = 'bold' },
    b = { fg = '#eeeeee', bg = '#484848' },
    c = { fg = '#bcbcbc', bg = '#303030' },
  }
end

return {
  {
    'nvim-lualine/lualine.nvim',
    opts = {
      options = {
        globalstatus = true,
        icons_enabled = false,
        component_separators = '', section_separators = '',
        theme = {
          normal = mode('#dedede'), insert = mode('#b9ccb2'), visual = mode('#c6b9ce'),
          replace = mode('#df9696'), command = mode('#d8bd91'), inactive = mode('#929292'),
        },
      },
      sections = { lualine_x = { 'filetype' } },
      extensions = { 'neo-tree' },
    },
  },
  {
    'akinsho/bufferline.nvim',
    keys = {
      { '<leader>bn', '<cmd>BufferLineCycleNext<cr>', desc = 'Next buffer' },
      { '<leader>bp', '<cmd>BufferLineCyclePrev<cr>', desc = 'Previous buffer' },
      { '<leader>bd', '<cmd>bdelete<cr>', desc = 'Close buffer' },
    },
    lazy = false,
    opts = {
      options = {
        show_buffer_icons = false, show_close_icon = false, show_buffer_close_icons = false,
        modified_icon = '+', left_trunc_marker = '<', right_trunc_marker = '>',
        indicator = { style = 'underline' }, separator_style = 'thin',
        offsets = { { filetype = 'neo-tree', text = 'Explorer', text_align = 'left' } },
      },
      highlights = {
        fill = { bg = '#191919' },
        background = { fg = '#bcbcbc', bg = '#303030' },
        buffer_selected = { fg = '#ffffff', bg = '#484848', bold = true, italic = false },
        indicator_selected = { sp = '#dedede', underline = true },
      },
    },
  },
}
