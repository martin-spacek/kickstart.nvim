local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

-- Your custom snippets go here
ls.add_snippets("tex", {
  -- \qty{value}{unit}
  s({ trig = "\\qty" }, {
    t("\\qty{"), i(1, "value"), t("}{"), i(2, "unit"), t("}")
  }),

  -- \num{value}
  s({ trig = "\\num" }, {
    t("\\num{"), i(1, "value"), t("}")
  }),

  -- \unit{unit}
  s({ trig = "\\unit" }, {
    t("\\unit{"), i(1, "unit"), t("}")
  }),

  -- Single-line display math \[ ... \]
  s({ trig = "\\[" }, {
    t("\\["), i(1), t("\\]")
  }),
})
