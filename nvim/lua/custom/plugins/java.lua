return {
  {
    'nvim-java/nvim-java',
    dependencies = {
      'MunifTanjim/nui.nvim',
      'mfussenegger/nvim-dap',
      'JavaHello/spring-boot.nvim',
      'neovim/nvim-lspconfig',
    },
    config = function()
      require('java').setup {
        spring_boot_tools = {
          enable = false,
        },
      }
      vim.lsp.enable 'jdtls'

      -- Java Organize Imports
      vim.keymap.set('n', '<leader>oi', function()
        local jdtls_client = vim.lsp.get_clients({ name = 'jdtls' })[1]
        if jdtls_client then
          if jdtls_client.exec_cmd then
            jdtls_client:exec_cmd({
              command = 'java.edit.organizeImports',
              arguments = { vim.uri_from_bufnr(0) },
            }, { bufnr = 0 })
          else
            jdtls_client:request('workspace/executeCommand', {
              command = 'java.edit.organizeImports',
              arguments = { vim.uri_from_bufnr(0) },
            }, nil, 0)
          end
        else
          print 'JDTLS server není aktivní'
        end
      end, { desc = 'Java Organize Imports' })
    end,
  },

  {
    'alessio-vivaldelli/java-creator-nvim',
    ft = 'java',
    opts = {
      keymaps = {
        java_new = '<leader>jn',
      },
      options = {
        auto_open = true,
        java_version = 17,
      },
    },
  },
}
