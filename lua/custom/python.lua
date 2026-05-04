local M = {}

function M.setup()
  -- Autocmd for Python buffer-local keymaps
  vim.api.nvim_create_autocmd('FileType', {
    pattern = 'python',
    callback = function(args)
      -- --- ADDED FOR REGION FOLDING ---
      -- Set folding method to use markers
      vim.opt_local.foldmethod = 'marker'
      -- Define the start and end markers
      vim.opt_local.foldmarker = '# region,# endregion'
      -- --------------------------------

      -- This keymap only exists in Python buffers
      local term_win -- Store window ID locally

      vim.keymap.set('n', '<leader>pr', function()
        -- Close existing terminal if it's still open
        if term_win and vim.api.nvim_win_is_valid(term_win) then vim.api.nvim_win_close(term_win, true) end

        -- Save, open split, and run the terminal all in one command
        vim.cmd 'w | 10split | term cd "%:p:h" && python "%:t"'

    -- Record the new window ID, then jump back to code
        term_win = vim.api.nvim_get_current_win()
        vim.cmd 'wincmd p'
      end, { buffer = true, desc = '[P]ython [R]un' })

      --  Keymap for VenvSelector
      vim.keymap.set('n', '<leader>pv', '<cmd>VenvSelect<cr>', {
        desc = 'Select [V]irtualEnv',
      })

      -- 3. Custom Telescope picker to open ../exports in Zathura
      vim.keymap.set('n', '<leader>pz', function()
        -- Resolve the path relative to the current file's directory
        local current_file_dir = vim.fn.expand '%:p:h'
        local target_dir = current_file_dir .. '/../exports'

        local actions = require 'telescope.actions'
        local action_state = require 'telescope.actions.state'

        require('telescope.builtin').find_files {
          prompt_title = 'Open in Zathura (../exports)',
          cwd = target_dir,
          -- Override what happens when you press Enter
          attach_mappings = function(prompt_bufnr, map)
            actions.select_default:replace(function()
              -- Close the telescope window
              actions.close(prompt_bufnr)

              -- Get the selected file
              local selection = action_state.get_selected_entry()
              if selection == nil then return end

              -- Get the full path of the selected file
              local filepath = selection.path or (selection.cwd .. '/' .. selection.value)

              -- Open it in zathura asynchronously (so it doesn't block Neovim)
              vim.fn.jobstart({ 'zathura', filepath }, { detach = true })
            end)
            return true
          end,
        }
      end, { buffer = args.buf, desc = 'Open ../exports in [Z]athura' })
    end,
  })
end

return M
