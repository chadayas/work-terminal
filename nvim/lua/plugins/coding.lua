vim.opt.tabstop = 3
vim.opt.shiftwidth = 3
vim.opt.expandtab = true

-- The rewritten Treesitter API requires Neovim 0.12 and tree-sitter-cli.
local modern = vim.fn.has('nvim-0.12') == 1
local languages = { 'bash', 'c', 'cpp', 'json', 'lua', 'python' }

return {
  { 'windwp/nvim-autopairs', config = true },
  { 'kylechui/nvim-surround', config = true },
  {
    'nvim-treesitter/nvim-treesitter',
    branch = modern and 'main' or 'master',
    name = modern and 'nvim-treesitter-main' or 'nvim-treesitter',
    lazy = false,
    config = function()
      if modern then
        vim.api.nvim_create_autocmd('FileType', {
          callback = function(event)
            local lang = vim.treesitter.language.get_lang(event.match)
            if lang and vim.treesitter.language.add(lang) then
              vim.treesitter.start(event.buf, lang)
            end
          end,
        })
      else
        require('nvim-treesitter.configs').setup({ highlight = { enable = true } })
      end

      vim.api.nvim_create_user_command('WorkParsers', function()
        if modern then
          require('nvim-treesitter').install(languages):wait(300000)
        else
          require('nvim-treesitter.install').ensure_installed_sync(languages)
        end
      end, {})

      -- Check from a fresh session, after Neovim discovers the new parser directory.
      vim.api.nvim_create_user_command('WorkCheck', function()
        for name, plugin in pairs(require('lazy.core.config').plugins) do
          assert(plugin._.installed, 'Plugin installation failed: ' .. name)
        end
        for _, lang in ipairs(languages) do
          assert(vim.treesitter.language.add(lang))
        end
      end, {})
    end,
  },
}
