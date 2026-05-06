local M = {}

function M.setup()
  -- ============================================================================
  -- Auto-Save (Buffer Local & Togglable)
  -- ============================================================================

  local autosave_group = vim.api.nvim_create_augroup('CustomAutoSave', { clear = true })

  local function toggle_auto_save()
    if vim.b.auto_save_enabled == nil then vim.b.auto_save_enabled = false end

    vim.b.auto_save_enabled = not vim.b.auto_save_enabled

    if vim.b.auto_save_enabled then
      vim.notify('Auto-save ENABLED for current buffer', vim.log.levels.INFO)
    else
      vim.notify('Auto-save DISABLED for current buffer', vim.log.levels.INFO)
    end
  end

  vim.keymap.set('n', '<leader>tc', toggle_auto_save, { desc = '[T]oggle Auto-save for [C]urrent buffer' })

  vim.api.nvim_create_autocmd({ 'TextChanged', 'InsertLeave' }, {
    group = autosave_group,
    pattern = '*',
    nested = true, -- <--- THIS IS THE FIX: Allows LSP save events (like texlab build) to fire
    callback = function(args)
      local buf = args.buf

      if vim.b[buf].auto_save_enabled then
        if vim.api.nvim_buf_get_name(buf) ~= '' and vim.bo[buf].modifiable and vim.bo[buf].modified then
          -- Using :update instead of :write is slightly safer here, it only writes if modified
          vim.cmd 'silent! update'
        end
      end
    end,
  })
end

return M
