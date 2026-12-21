-- La Maison Light for Neovim: Omarchy's aether colour scheme with this
-- theme's palette, and syntax in a few inks instead of a rainbow:
-- #a84a08 lamp orange for keywords, #2c3f70 for functions, #7a5230 for strings,
-- #b81f35 stamp red for constants, #56648f for comments, and type names in bold ink.
-- Omarchy only loads this from a theme folder you made or linked yourself:
-- `omarchy theme install` leaves out .lua files and uses the generated scheme.
return {
  {
    "omacom/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        background = "#f5f0e6",
        dark_bg = "#e9e2d4",
        darker_bg = "#e2dbcd",
        lighter_bg = "#e2dbcd",
        foreground = "#1b1b1f",
        dark_fg = "#7a5230",
        light_fg = "#2c3f70",
        bright_fg = "#1b1b1f",
        muted = "#56648f",
        red = "#b81f35",
        yellow = "#855400",
        orange = "#a84a08",
        green = "#0f6e31",
        cyan = "#0e6a6a",
        blue = "#2152ad",
        magenta = "#7a37a8",
        brown = "#6f5a35",
        bright_red = "#cf2f43",
        bright_yellow = "#996300",
        bright_green = "#14803b",
        bright_cyan = "#147b7a",
        bright_blue = "#2f66c4",
        bright_magenta = "#8f4fb8",
        accent = "#b85a08",
        selection = "#e2dbcd",
        bg = "#f5f0e6",
        fg = "#1b1b1f",
        cursor = "#1b1b1f",
        selection_foreground = "#1b1b1f",
        selection_background = "#e2dbcd",
      },
      on_highlights = function(hl)
        local R = {
          ink = "#1b1b1f",
          faded = "#676665",
          keyword = "#a84a08",
          call = "#2c3f70",
          string = "#7a5230",
          constant = "#b81f35",
          comment = "#56648f",
        }
        local function set(groups, spec)
          for _, group in ipairs(groups) do
            hl[group] = spec
          end
        end
        set({ "Keyword", "Conditional", "Repeat", "Statement", "Exception", "Include", "PreProc", "Define", "Macro", "StorageClass", "@keyword", "@keyword.function", "@keyword.return", "@keyword.conditional", "@keyword.repeat", "@keyword.import", "@keyword.exception", "@keyword.operator", "@keyword.modifier", "@keyword.type", "@keyword.coroutine", "@tag", "@tag.builtin", "@lsp.type.keyword" }, { fg = R.keyword })
        set({ "Function", "@function", "@function.call", "@function.method", "@function.method.call", "@function.builtin", "@function.macro", "@constructor", "@tag.attribute", "@lsp.type.function", "@lsp.type.method", "@lsp.type.macro", "@lsp.type.decorator" }, { fg = R.call })
        set({ "String", "Character", "@string", "@string.special", "@string.documentation", "@character", "@lsp.type.string" }, { fg = R.string })
        set({ "Number", "Float", "Boolean", "Constant", "Special", "SpecialChar", "@number", "@number.float", "@boolean", "@constant", "@constant.builtin", "@constant.macro", "@string.escape", "@string.regexp", "@character.special", "@lsp.type.enumMember", "@lsp.type.number", "@lsp.type.regexp" }, { fg = R.constant })
        set({ "Type", "Structure", "Typedef", "@type", "@type.builtin", "@type.definition", "@module", "@module.builtin", "@lsp.type.class", "@lsp.type.type", "@lsp.type.interface", "@lsp.type.enum", "@lsp.type.struct", "@lsp.type.namespace", "@markup.heading", "@markup.strong" }, { fg = R.ink, bold = true })
        set({ "Comment", "@comment", "@comment.documentation", "@lsp.type.comment", "@markup.quote" }, { fg = R.comment, italic = true })
        set({ "Operator", "Delimiter", "@operator", "@punctuation", "@punctuation.delimiter", "@punctuation.bracket", "@punctuation.special", "@tag.delimiter", "@markup.list", "@lsp.type.operator" }, { fg = R.faded })
        set({ "Identifier", "@variable", "@variable.member", "@property", "@field", "@lsp.type.variable", "@lsp.type.property" }, { fg = R.ink })
        set({ "@variable.parameter", "@parameter", "@lsp.type.parameter", "@lsp.type.typeParameter", "@markup.italic" }, { fg = R.ink, italic = true })
        set({ "@variable.builtin", "@lsp.typemod.variable.defaultLibrary" }, { fg = R.keyword, italic = true })
        set({ "@markup.link", "@markup.link.url" }, { fg = R.call, underline = true })
        set({ "@markup.raw", "@markup.raw.block" }, { fg = R.string })
        set({ "@constructor.lua" }, { fg = R.faded })
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
}
