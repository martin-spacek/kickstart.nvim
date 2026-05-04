return {
  -- { 'navarasu/onedark.nvim' },
  -- { 'scottmckendry/cyberdream.nvim' },
  -- { 'olimorris/onedarkpro.nvim' },
  -- { 'bluz71/vim-moonfly-colors' },

  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1000, -- Make sure to load this before all the other start plugins
    opts = {
      flavour = 'mocha', -- The darkest Catppuccin variant
      transparent_background = true,

      styles = {
        comments = {}, -- An empty table turns off the default italics
        conditionals = { 'italic' },
      },

      custom_highlights = function(colors)
        return {
          -- 'surface1' is a subtle, elevated dark gray background.
          -- 'overlay0' is a nice, muted gray text color so it doesn't distract.
          Folded = { bg = '#252636', fg = colors.overlay0 },

          -- Give Greek letters a unique color!
          texCmdGreek = { fg = colors.peach },
        }
      end,

      auto_integrations = true,
      integrations = {
        -- LaTeX / Vimtex
        vimtex = true, -- Explicitly maps vimtex highlight groups

        -- Python / General Programming
        treesitter = true, -- Essential for modern Python syntax
        semantic_tokens = true, -- Allows your Python LSP (like Pyright/Ruff) to precisely color variables
        native_lsp = {
          enabled = true, -- Styles inline LSP errors and warnings beautifully
          virtual_text = {
            errors = { 'italic' },
            hints = { 'italic' },
            warnings = { 'italic' },
            information = { 'italic' },
          },
          underlines = {
            errors = { 'underline' },
            hints = { 'underline' },
            warnings = { 'underline' },
            information = { 'underline' },
          },
        },

        -- Common ecosystem plugins you are likely using
        telescope = true, -- Telescope
        mason = true, -- Mason UI
      },
    },
    config = function(_, opts)
      require('catppuccin').setup(opts)
      vim.cmd.colorscheme 'catppuccin'
      -- Hide the '~' characters at the end of the buffer
      vim.opt.fillchars = { eob = ' ' }
    end,
  },

  -- { -- You can easily change to a different colorscheme.
  --   -- Change the name of the colorscheme plugin below, and then
  --   -- change the command in the config to whatever the name of that colorscheme is.
  --   --
  --   -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
  --   'folke/tokyonight.nvim',
  --   priority = 1000, -- Make sure to load this before all the other start plugins.
  --   config = function()
  --     ---@diagnostic disable-next-line: missing-fields
  --     require('tokyonight').setup {
  --       styles = {
  --         comments = { italic = false }, -- Disable italics in comments
  --         transparent = true, -- Enable transparent backgroundearch theme
  --       },
  --     }
  --
  --     -- Load the colorscheme here.
  --     -- Like many other themes, this one has different styles, and you could load
  --     -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
  --     vim.cmd.colorscheme 'tokyonight-night'
  --   end,
  -- },

  -- {
  --   'scottmckendry/cyberdream.nvim',
  --   lazy = false,
  --   priority = 1000, -- Make sure to load this before all the other start plugins.
  --   config = function()
  --     require('cyberdream').setup {
  --       variant = 'default',
  --       -- Enable transparent background (matches your previous config)
  --       transparent = false,
  --
  --       -- Disable italics in comments (matches your previous config)
  --       italic_comments = false,
  --
  --       -- Optional Cyberdream extras:
  --       hide_fillchars = true, -- Set to true to replace all fillchars with ' ' for a cleaner look
  --       borderless_pickers = false, -- Set to true for a modern borderless look in Telescope
  --
  --       -- Override colors
  --       -- colors = {
  --       --   -- For a list of colors see `lua/cyberdream/colours.lua`
  --       --   -- If you want to override colors for light or dark variants only, use the following format:
  --       --   dark = {
  --       --     fg = '#07f045',
  --       --   },
  --       -- },
  --
  --       overrides = function(colors)
  --         return {
  --           -- This adds a distinct background color to the entire folded line
  --           -- and makes the text slightly dimmed so it doesn't distract.
  --           Folded = { bg = '#1e2124', fg = colors.grey },
  --           -- Optional: If you want the fold line to stand out even MORE,
  --           -- you can uncomment the line below instead to use a brighter background:
  --           -- Folded = { bg = colors.bg_alt, fg = colors.cyan, italic = true },
  --         }
  --       end,
  --     }
  --
  --     -- Load the colorscheme here.
  --     vim.cmd.colorscheme 'cyberdream'
  --   end,
  -- },
}
