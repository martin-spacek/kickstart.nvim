return {
  'lervag/vimtex',
  lazy = false, -- The author of VimTeX highly recommends disabling lazy-loading
  init = function()
    -- Enable VimTeX's internal syntax highlighting
    -- This ensures features like math concealment work correctly
    vim.g.vimtex_syntax_enabled = 1
    vim.g.vimtex_fold_enabled = 1

    -- Tell VimTeX to use Zathura as the PDF viewer
    vim.g.vimtex_view_method = 'zathura'

    -- Tell VimTeX to use Tectonic instead of standard pdflatex/latexmk
    vim.g.vimtex_compiler_method = 'tectonic'

    vim.g.vimtex_compiler_tectonic = {
      out_dir = '',
      hooks = {},
      options = {
        '--keep-logs',
        '--keep-intermediates',
        '--synctex',
      },
    }

    -- Optional: Disable the "conceal" feature where VimTeX hides LaTeX syntax
    -- (like replacing \alpha with the actual Greek letter visually).
    -- Many beginners prefer to see the raw text. Set to 1 or 2 to enable it.
    vim.g.tex_conceal = ''
    vim.g.vimtex_quickfix_method = 'pplatex'


    -- AUTOCOMPILE
    local timers = {}
    local tex_group = vim.api.nvim_create_augroup('TexAutoCompile', { clear = true })

    -- Toggle Command
    vim.api.nvim_create_user_command('TexAutoCompileToggle', function()
      local b = vim.api.nvim_get_current_buf()
      vim.b[b].tex_autocompile = not vim.b[b].tex_autocompile
      vim.notify('LaTeX Auto-compile: ' .. (vim.b[b].tex_autocompile and 'ON' or 'OFF'))
    end, {})

    -- Autocmd for debounced compiling
    vim.api.nvim_create_autocmd({ 'TextChanged', 'TextChangedI', 'InsertLeave' }, {
      group = tex_group,
      pattern = '*.tex',
      callback = function(args)
        local b = args.buf
        if not vim.b[b].tex_autocompile then return end

        -- Reset the 3-second timer on every keystroke
        if timers[b] then
          timers[b]:stop()
          timers[b]:close()
        end
        timers[b] = vim.uv.new_timer()

        timers[b]:start(
          1500,
          0,
          vim.schedule_wrap(function()
            if vim.api.nvim_buf_is_valid(b) and vim.b[b].tex_autocompile then
              vim.api.nvim_buf_call(b, function()
                if vim.bo.modified then vim.cmd 'silent! write' end
                vim.cmd 'silent! VimtexCompileSS'
              end)
            end
            -- Clean up
            if timers[b] then
              timers[b]:stop()
              timers[b]:close()
              timers[b] = nil
            end
          end)
        )
      end,
    })

    -- Your requested keymap
    vim.keymap.set('n', '<leader>lj', ':TexAutoCompileToggle<CR>', { silent = true })
  end,
}
