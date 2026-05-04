return {
  'linux-cultist/venv-selector.nvim',
  dependencies = {
    'neovim/nvim-lspconfig',
    'nvim-telescope/telescope.nvim',
    -- "mfussenegger/nvim-dap-python", -- Uncomment if you use DAP for debugging
  },
  ft = 'python',
  opts = {
      search = {
        lab_protocols = {
          command = "fd '/bin/python$' /mnt/nvme --no-ignore-vcs --full-path --hidden",
        },
    },
  },
  -- In python.lua - only for python buffers
  -- keys = {
  --   -- Keymap to open VenvSelector to pick a venv
  --   { '<leader>pv', '<cmd>VenvSelect<cr>', desc = 'Select [V]irtualEnv' },
  -- },
}
