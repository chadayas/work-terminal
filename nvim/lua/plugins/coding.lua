vim.opt.tabstop = 3
vim.opt.shiftwidth = 3
vim.opt.expandtab = true


return {
  -- Syntax
--  {
  --  "nvim-treesitter/nvim-treesitter",
 --   build = ":TSUpdate",
    --config = function()
   --   require("nvim-treesitter.configs").setup {
	--ensure_installed = {"python"},
	--highlight = { enable = true },
    --   indent = { enable = true, additional_vim_regex_highlighting = false }
 --     }
 --   end,
 -- },

  -- Auto pairs & surround
  { "windwp/nvim-autopairs", config = true },
  { "kylechui/nvim-surround", config = true }
}
  -- LSP
 -- "neovim/nvim-lspconfig",

  -- Git
--  { "lewis6991/gitsigns.nvim", config = true },

  -- Utilities
 -- { "numToStr/Comment.nvim", config = true },
 -- { "folke/which-key.nvim", config = true },

  -- Navigation
--  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
--}

