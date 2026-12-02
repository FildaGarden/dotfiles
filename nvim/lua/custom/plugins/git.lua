return {
  { -- Adds git related signs to the gutter, as well as utilities for managing changes
    'lewis6991/gitsigns.nvim',
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
    },
  },

  { -- Generate gitignore files
    'wintermute-cell/gitignore.nvim',
    config = function()
      local gitignore = require 'gitignore'
      vim.keymap.set('n', '<leader>gi', gitignore.generate, { desc = 'Generate a [G]it [I]gnore' })
    end,
  },
}
