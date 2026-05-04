-- autopairs
-- https://github.com/windwp/nvim-autopairs

---@module 'lazy'
---@type LazySpec
return {
  'windwp/nvim-autopairs',
  event = 'InsertEnter',
  -- opts = {},
  config = function(_, opts)
    local npairs = require 'nvim-autopairs'
    local Rule = require 'nvim-autopairs.rule'

    -- Initialize the plugin
    npairs.setup(opts)

    -- Add the custom rule for $ in LaTeX
    npairs.add_rule(Rule('$', '$', { 'tex', 'latex' })
      -- Optional but recommended: Don't pair if you escape it like \$
      :with_pair(require('nvim-autopairs.conds').not_before_regex [[\\]]))
  end,
}
