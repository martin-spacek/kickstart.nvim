return {
  'github/copilot.vim',
  event = { 'BufReadPre', 'BufNewFile' },
  init = function()
    -- Explicitly tell Copilot where Node.js is located.
    vim.g.copilot_node_command = '/usr/bin/node'
  end,
  config = function()
    -- Disable the default <Tab> mapping so it doesn't conflict with blink.cmp
    vim.g.copilot_no_tab_map = true

    vim.keymap.set('i', '<C-s>', '<Plug>(copilot-suggest)', { desc = 'Force Copilot suggestion' })

    -- Map <Ctrl-J> to accept the full Copilot suggestion
    vim.keymap.set('i', '<C-j>', 'copilot#Accept("\\<CR>")', {
      expr = true,
      replace_keycodes = false,
      desc = 'Copilot: Accept full suggestion',
    })

    -- Map <Ctrl-L> to accept only the next word of the suggestion
    vim.keymap.set('i', '<C-l>', '<Plug>(copilot-accept-word)', {
      desc = 'Copilot: Accept next word',
    })
  end,
}
