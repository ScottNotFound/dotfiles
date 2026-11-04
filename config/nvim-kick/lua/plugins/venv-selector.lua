return {
  'linux-cultist/venv-selector.nvim',
  dependencies = {
    'neovim/nvim-lspconfig',
    'nvim-telescope/telescope.nvim',
    'nvim-lua/plenary.nvim',
  },
  ft = 'python',
  keys = {
    { '<leader>vs', '<cmd>VenvSelect<cr>', desc = 'Select Python Interpreter' },
  },
  opts = {
    settings = {
      options = {
        notify_user_on_venv_activation = true,
      },
    },
  },
}
