return {
  'lervag/vimtex',
  lazy = false, -- vimtex must not be lazy-loaded to attach to the ftplugin properly
  init = function()
    -- =========================================================================
    -- 1. ENABLED FEATURES (The three things you requested)
    -- =========================================================================

    -- Enable folding (use `za`, `zc`, `zo` to fold environments/sections)
    vim.g.vimtex_fold_enabled = 1

    -- Enable syntax highlighting (Enabled by default, but explicitly set here).
    -- NOTE: This single module is what provides the real-time "Error" highlight
    -- on unclosed brackets, missing `$` pairs, and invalid environments.
    vim.g.vimtex_syntax_enabled = 1

    -- =========================================================================
    -- 2. DISABLED FEATURES (Let Texlab / Kickstart handle these)
    -- =========================================================================

    -- Core IDE features
    vim.g.vimtex_compiler_enabled = 0 -- Disable compiling (Texlab does this)
    vim.g.vimtex_format_enabled = 0 -- Disable formatting (Texlab does this)
    vim.g.vimtex_complete_enabled = 0 -- Disable autocomplete (Texlab/nvim-cmp does this)
    vim.g.vimtex_lint_enabled = 0 -- Disable internal linting
    vim.g.vimtex_view_enabled = 0 -- Disable PDF viewer integration
    vim.g.vimtex_quickfix_enabled = 0 -- Disable Vimtex quickfix error window

    -- Indentation (Let Neovim / Treesitter handle indentation)
    vim.g.vimtex_indent_enabled = 0
    vim.g.vimtex_indent_bib_enabled = 0

    -- Keymaps, motions, and text objects (Free up your keybinds)
    vim.g.vimtex_mappings_enabled = 0 -- Disable ALL vimtex normal mode shortcuts (\ll, \lv, etc.)
    vim.g.vimtex_imaps_enabled = 0 -- Disable insert mode math snippets
    vim.g.vimtex_text_obj_enabled = 0 -- Disable Vimtex text objects (`ie`, `am`, etc.)
    vim.g.vimtex_motion_enabled = 0 -- Disable Vimtex motions (`]]`, `[[`, etc.)

    -- UI and extra tooling
    vim.g.vimtex_toc_enabled = 0 -- Disable Table of Contents panel
    vim.g.vimtex_context_enabled = 0 -- Disable context menu
    vim.g.vimtex_doc_enabled = 0 -- Disable Vimtex documentation lookup (`K`)
    vim.g.vimtex_labels_enabled = 0 -- Disable label caching/refreshing in the background
    vim.g.vimtex_matchparen_enabled = 0 -- Disable Vimtex's custom matchparen (use Neovim's built-in)
  end,
}
