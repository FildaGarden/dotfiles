return {
  {
    'ray-x/go.nvim',
    dependencies = {
      'ray-x/guihua.lua',
      'neovim/nvim-lspconfig',
      'nvim-treesitter/nvim-treesitter',
    },
    config = function()
      require('go').setup()

      -- Go Tidy and reload buffer
      vim.keymap.set('n', '<leader>gy', function()
        vim.cmd 'write'
        vim.fn.system 'go mod tidy'
        vim.cmd 'edit!'
        print 'Go Tidy & Buffer Reloaded'
      end, { desc = 'Go [T]idy and Reload' })

      -- Run 'go mod tidy' silently on save
      vim.api.nvim_create_autocmd('BufWritePost', {
        pattern = '*.go',
        callback = function()
          vim.fn.jobstart({ 'go', 'mod', 'tidy' }, {
            on_exit = function(_, exit_code)
              if exit_code == 0 then
                local clients = vim.lsp.get_clients { name = 'gopls' }
                for _, client in ipairs(clients) do
                  client:notify('workspace/didChangeConfiguration', { settings = client.config.settings })
                end
              end
            end,
          })
        end,
      })
    end,
    event = { 'CmdlineEnter' },
    ft = { 'go', 'gomod' },
    build = ':lua require("go.install").update_all_sync()',
  },
}
