local M = {}

function M.setup()
  -- Set the languages to US English and Czech
  vim.opt.spelllang = { 'en_us', 'cs' }

  -- Create the keymap to toggle spellcheck (Space + t + s)
  vim.keymap.set('n', '<leader>ts', '<cmd>set spell!<CR>', { desc = '[T]oggle [S]pellcheck' })
end

return M
