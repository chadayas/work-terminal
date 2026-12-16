return {
  {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    dependencies = { 'nvim-lua/plenary.nvim', 'MunifTanjim/nui.nvim' },
    keys = {
      { '<leader>e', '<cmd>Neotree toggle<cr>', desc = 'Toggle file tree' },
    },
    opts = {
      window = { width = 30 },
      filesystem = { follow_current_file = { enabled = true } },
      default_component_configs = {
        indent = { expander_collapsed = '▸', expander_expanded = '▾' },
        icon = { folder_closed = '▸', folder_open = '▾', folder_empty = '◇', default = '·' },
        git_status = { symbols = {
          added = 'A', modified = '', deleted = 'D', renamed = 'R', untracked = '?', ignored = '-',
          unstaged = 'M', staged = '+', conflict = '!',
        } },
      },
    },
  },
  {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.8',
    dependencies = { 'nvim-lua/plenary.nvim' },
    keys = {
      { '<leader>ff', '<cmd>Telescope find_files<cr>', desc = 'Find files' },
      { '<leader>fg', '<cmd>Telescope live_grep<cr>', desc = 'Grep project' },
      { '<leader>fb', '<cmd>Telescope buffers<cr>', desc = 'Find buffers' },
    },
  },
  {
    'lewis6991/gitsigns.nvim',
    tag = 'v2.0.0',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {},
    keys = {
      { '<leader>gp', '<cmd>Gitsigns preview_hunk<cr>', desc = 'Preview change' },
      { ']c', '<cmd>Gitsigns nav_hunk next<cr>', desc = 'Next change' },
      { '[c', '<cmd>Gitsigns nav_hunk prev<cr>', desc = 'Previous change' },
    },
  },
  {
    'folke/which-key.nvim',
    opts = {
      icons = { mappings = false, keys = { Space = 'Space', Tab = 'Tab', BS = 'Backspace', Esc = 'Esc' } },
      spec = {
        { '<leader>f', group = 'Find' },
        { '<leader>g', group = 'Git' },
        { '<leader>b', group = 'Buffers' },
      },
    },
  },
}
