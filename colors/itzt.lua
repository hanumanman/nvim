-- itzt: a dark scheme where colour means one thing.
--
-- The rules, in one place:
--
--   * Nothing is brighter than body text. Hierarchy comes from weight and
--     hue, not from luminance.
--   * Bold means "a callable is defined here", and nothing else.
--   * Blue is a name: a call, a declared binding, a callable value. Keywords
--     are quiet, because there are far more of them.
--   * A block's opener and its closer share a hue, so `function` and its
--     `end` pair up, and a loop never looks like a function.
--   * Comments sit at body luminance. They are prose, not a footnote.
--
-- The numbers are OKLCH (hue, chroma, contrast target against the
-- background), solved offline. The hex values are the result:

--   data      (245, 0.012, 6.0)
--   comment   (110, 0.032, 6.0)
--   call      (242, 0.070, 6.0)
--   quiet     (245, 0.012, 5.8)
--   control   ( 45, 0.055, 5.7)
--   block fn  (242, 0.050, 5.7)
--   block loop(195, 0.055, 5.7)
--   block cond( 45, 0.050, 5.7)
--   block type( 80, 0.050, 5.7)
--   type      ( 80, 0.075, 5.8)
--   member    (245, 0.022, 5.3)
--   literal   (150, 0.050, 5.2)
--   builtin   (242, 0.038, 5.4)
--   operator  (245, 0.010, 4.2)
--   punct     (245, 0.006, 4.2)

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.o.termguicolors = true
vim.g.colors_name = "itzt"

local p = {
  bg = "#14161a",
  bg_alt = "#1a1d23",
  bg_float = "#1c2027",
  bg_line = "#181b20",
  bg_sel = "#262e38",
  bg_hl = "#20262e",
  border = "#252b33",
  dim = "#4e5661",
  dim_hard = "#3a4049",

  data = "#8f959c",
  comment = "#959680",
  call = "#6d99bb",
  quiet = "#8c9299",
  control = "#af8876",
  block_fn = "#7694ac",
  block_loop = "#669999",
  block_cond = "#ad8879",
  block_type = "#a18d6e",
  type = "#ab8d5c",
  member = "#808c98",
  literal = "#729078",
  builtin = "#788fa2",
  operator = "#757a7f",
  punct = "#777a7d",

  error = "#cf7f7f",
  warn = "#c9a76a",
  info = "#7f9fb8",
  hint = "#8a9a8f",
  ok = "#7fa88a",
}

local hi = function(groups)
  for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
  end
end

-- Editor
hi({
  Normal = { fg = p.data, bg = p.bg },
  NormalNC = { fg = p.data, bg = p.bg },
  NormalFloat = { fg = p.data, bg = p.bg_float },
  FloatBorder = { fg = p.border, bg = p.bg_float },
  FloatTitle = { fg = p.data, bg = p.bg_float, bold = true },
  FloatFooter = { fg = p.quiet, bg = p.bg_float },

  Cursor = { fg = p.bg, bg = p.data },
  CursorIM = { fg = p.bg, bg = p.data },
  TermCursor = { fg = p.bg, bg = p.data },

  CursorLine = { bg = p.bg_line },
  CursorColumn = { bg = p.bg_line },
  ColorColumn = { bg = p.bg_line },

  LineNr = { fg = p.dim },
  LineNrAbove = { fg = p.dim },
  LineNrBelow = { fg = p.dim },
  CursorLineNr = { fg = p.quiet, bold = true },
  SignColumn = { bg = p.bg },
  FoldColumn = { fg = p.dim, bg = p.bg },
  Folded = { fg = p.quiet, bg = p.bg_alt },

  Visual = { bg = p.bg_sel },
  VisualNOS = { bg = p.bg_sel },
  Search = { bg = "#3a4d63" },
  IncSearch = { fg = p.bg, bg = "#5b7591" },
  CurSearch = { link = "IncSearch" },
  MatchParen = { fg = p.type, bold = true },

  StatusLine = { fg = p.data, bg = p.bg_alt },
  StatusLineNC = { fg = "#5f6670", bg = "#171a1f" },
  WinSeparator = { fg = p.border },
  VertSplit = { link = "WinSeparator" },

  TabLine = { fg = "#6c7583", bg = p.bg_alt },
  TabLineSel = { fg = p.data, bg = p.bg },
  TabLineFill = { bg = p.bg },

  Pmenu = { fg = p.data, bg = p.bg_float },
  PmenuSel = { fg = p.data, bg = "#2b3441", bold = true },
  PmenuSbar = { bg = p.bg_float },
  PmenuThumb = { bg = "#333b46" },

  NonText = { fg = p.dim_hard },
  SpecialKey = { fg = p.dim_hard },
  Whitespace = { fg = "#2b3138" },
  EndOfBuffer = { fg = p.bg },
  Conceal = { fg = p.member },

  Directory = { fg = p.call },
  Title = { fg = p.data, bold = true },
  MsgArea = { fg = p.data },
  MsgSeparator = { fg = p.border },
  ModeMsg = { fg = p.data },
  MoreMsg = { fg = p.call },
  Question = { fg = p.call },
  ErrorMsg = { fg = p.error },
  WarningMsg = { fg = p.warn },
  QuickFixLine = { bg = p.bg_hl },
  WildMenu = { fg = p.data, bg = "#2b3441" },

  SpellBad = { undercurl = true, sp = p.error },
  SpellCap = { undercurl = true, sp = p.warn },
  SpellRare = { undercurl = true, sp = p.ok },
  SpellLocal = { undercurl = true, sp = p.info },

  DiffAdd = { bg = "#18241d" },
  DiffChange = { bg = "#1d242e" },
  DiffDelete = { bg = "#2a1e20" },
  DiffText = { bg = "#2a3a4d" },
  Added = { fg = p.ok },
  Changed = { fg = p.info },
  Removed = { fg = p.error },

  DiagnosticError = { fg = p.error },
  DiagnosticWarn = { fg = p.warn },
  DiagnosticInfo = { fg = p.info },
  DiagnosticHint = { fg = p.hint },
  DiagnosticOk = { fg = p.ok },
  DiagnosticVirtualTextError = { fg = p.error, bg = p.bg },
  DiagnosticVirtualTextWarn = { fg = p.warn, bg = p.bg },
  DiagnosticVirtualTextInfo = { fg = p.info, bg = p.bg },
  DiagnosticVirtualTextHint = { fg = p.hint, bg = p.bg },
  DiagnosticVirtualTextOk = { fg = p.ok, bg = p.bg },
  DiagnosticUnderlineError = { undercurl = true, sp = p.error },
  DiagnosticUnderlineWarn = { undercurl = true, sp = p.warn },
  DiagnosticUnderlineInfo = { undercurl = true, sp = p.info },
  DiagnosticUnderlineHint = { undercurl = true, sp = p.hint },
  DiagnosticUnderlineOk = { undercurl = true, sp = p.ok },
  DiagnosticFloatingError = { fg = p.error },
  DiagnosticFloatingWarn = { fg = p.warn },
  DiagnosticFloatingInfo = { fg = p.info },
  DiagnosticFloatingHint = { fg = p.hint },
  DiagnosticFloatingOk = { fg = p.ok },
  DiagnosticSignError = { fg = p.error },
  DiagnosticSignWarn = { fg = p.warn },
  DiagnosticSignInfo = { fg = p.info },
  DiagnosticSignHint = { fg = p.hint },
  DiagnosticSignOk = { fg = p.ok },

  LspReferenceText = { bg = p.bg_hl },
  LspReferenceRead = { bg = p.bg_hl },
  LspReferenceWrite = { bg = p.bg_hl },
  LspSignatureActiveParameter = { fg = p.control, bold = true },
  LspCodeLens = { fg = p.dim },
  LspInlayHint = { fg = p.dim, bg = p.bg_line },
})

-- Legacy syntax. Most of it only matters to filetypes without a parser.
hi({
  Comment = { fg = p.comment },
  Constant = { fg = p.literal },
  String = { fg = p.literal },
  Character = { fg = p.literal },
  Number = { fg = p.literal },
  Boolean = { fg = p.literal },
  Float = { fg = p.literal },
  Identifier = { fg = p.data },
  Function = { fg = p.call },
  Statement = { fg = p.quiet },
  Conditional = { fg = p.block_cond },
  Repeat = { fg = p.block_loop },
  Label = { fg = p.member },
  Operator = { fg = p.operator },
  Keyword = { fg = p.quiet },
  Exception = { fg = p.block_cond },
  PreProc = { fg = p.quiet },
  Include = { fg = p.quiet },
  Define = { fg = p.quiet },
  Macro = { fg = p.call },
  Type = { fg = p.type },
  StorageClass = { fg = p.quiet },
  Structure = { fg = p.quiet },
  Typedef = { fg = p.type },
  Special = { fg = p.builtin },
  SpecialChar = { fg = p.builtin },
  Tag = { fg = p.type },
  Delimiter = { fg = p.punct },
  SpecialComment = { fg = p.comment },
  Debug = { fg = p.control },
  Underlined = { underline = true },
  Ignore = { fg = p.dim_hard },
  Error = { fg = p.error },
  Todo = { fg = p.control },
})

-- Treesitter. The capture names are the contract: any language that uses
-- @keyword.function, @keyword.repeat, @keyword.conditional gets the block
-- hues below for free. Only the closers need per-language queries.
hi({
  ["@comment"] = { fg = p.comment },
  ["@comment.documentation"] = { fg = p.comment },
  ["@comment.error"] = { fg = p.error },
  ["@comment.warning"] = { fg = p.warn },
  ["@comment.todo"] = { fg = p.control },
  ["@comment.note"] = { fg = p.info },

  ["@constant"] = { fg = p.data },
  ["@constant.builtin"] = { fg = p.literal },
  ["@constant.macro"] = { fg = p.call },
  ["@define"] = { fg = p.quiet },
  ["@macro"] = { fg = p.call },

  ["@string"] = { fg = p.literal },
  ["@string.documentation"] = { fg = p.literal },
  ["@string.escape"] = { fg = p.builtin },
  ["@string.regexp"] = { fg = p.literal },
  ["@string.special"] = { fg = p.builtin },
  ["@string.special.symbol"] = { fg = p.member },
  ["@string.special.url"] = { fg = p.builtin, underline = true },
  ["@character"] = { fg = p.literal },
  ["@character.special"] = { fg = p.builtin },
  ["@number"] = { fg = p.literal },
  ["@boolean"] = { fg = p.literal },
  ["@float"] = { fg = p.literal },

  ["@function"] = { fg = p.call },
  ["@function.builtin"] = { fg = p.builtin },
  ["@function.call"] = { fg = p.call },
  ["@function.macro"] = { fg = p.call },
  ["@function.method"] = { fg = p.call },
  ["@function.method.call"] = { fg = p.call },
  ["@function.definition"] = { fg = p.call, bold = true },
  ["@constructor"] = { fg = p.type },

  ["@keyword"] = { fg = p.quiet },
  ["@keyword.function"] = { fg = p.block_fn },
  ["@keyword.conditional"] = { fg = p.block_cond },
  ["@keyword.conditional.ternary"] = { fg = p.operator },
  ["@keyword.repeat"] = { fg = p.block_loop },
  ["@keyword.return"] = { fg = p.control },
  ["@keyword.exception"] = { fg = p.block_cond },
  ["@keyword.import"] = { fg = p.quiet },
  ["@keyword.type"] = { fg = p.quiet },
  ["@keyword.modifier"] = { fg = p.quiet },
  ["@keyword.operator"] = { fg = p.quiet },
  ["@keyword.coroutine"] = { fg = p.quiet },
  ["@keyword.directive"] = { fg = p.comment },
  ["@keyword.directive.define"] = { fg = p.comment },

  ["@operator"] = { fg = p.operator },
  ["@punctuation.delimiter"] = { fg = p.punct },
  ["@punctuation.bracket"] = { fg = p.punct },
  ["@punctuation.special"] = { fg = p.punct },

  ["@variable"] = { fg = p.data },
  ["@variable.member"] = { fg = p.member },
  ["@variable.parameter"] = { fg = p.data },
  ["@variable.builtin"] = { fg = p.quiet },
  ["@variable.parameter.builtin"] = { fg = p.quiet },
  ["@property"] = { fg = p.member },
  ["@field"] = { fg = p.member },
  ["@label"] = { fg = p.member },

  ["@module"] = { fg = p.data },
  ["@module.builtin"] = { fg = p.builtin },
  ["@namespace"] = { fg = p.type },
  ["@type"] = { fg = p.type },
  ["@type.builtin"] = { fg = p.type },
  ["@type.definition"] = { fg = p.type },
  ["@type.qualifier"] = { fg = p.quiet },
  ["@storageclass"] = { fg = p.quiet },
  ["@attribute"] = { fg = p.control },
  ["@attribute.builtin"] = { fg = p.builtin },
  ["@preproc"] = { fg = p.quiet },
  ["@exception"] = { fg = p.block_cond },
  ["@include"] = { fg = p.quiet },

  ["@tag"] = { fg = p.type },
  ["@tag.attribute"] = { fg = p.member },
  ["@tag.delimiter"] = { fg = p.punct },

  ["@markup.heading"] = { fg = p.data, bold = true },
  ["@markup.heading.1"] = { fg = p.data, bold = true },
  ["@markup.heading.2"] = { fg = p.data, bold = true },
  ["@markup.italic"] = { italic = true },
  ["@markup.strong"] = { bold = true },
  ["@markup.strikethrough"] = { strikethrough = true },
  ["@markup.link"] = { fg = p.call },
  ["@markup.link.url"] = { fg = p.builtin, underline = true },
  ["@markup.raw"] = { fg = p.literal },
  ["@markup.quote"] = { fg = p.comment },
  ["@markup.list"] = { fg = p.control },
  ["@markup.list.checked"] = { fg = p.ok },
  ["@markup.list.unchecked"] = { fg = p.operator },
  ["@markup.math"] = { fg = p.literal },

  ["@diff.plus"] = { fg = p.ok },
  ["@diff.minus"] = { fg = p.error },
  ["@diff.delta"] = { fg = p.info },

  -- Our own captures, filled in by after/queries/<lang>/highlights.scm.
  ["@declname"] = { fg = p.call },
  ["@quiet"] = { fg = p.quiet },
  ["@block.callable"] = { fg = p.block_fn },
  ["@block.loop"] = { fg = p.block_loop },
  ["@block.conditional"] = { fg = p.block_cond },
  ["@block.type"] = { fg = p.block_type },
})

-- LSP semantic tokens.
--
-- The useful one is `@lsp.typemod.variable.declaration`: vtsls and
-- lua-language-server both mark a binding's declaration, so declared names
-- turn blue in any language without a query. Uses stay grey. `readonly` is
-- deliberately left alone: const and let should not look different.
hi({
  ["@lsp.type.function"] = { fg = p.call },
  ["@lsp.type.method"] = { fg = p.call },
  ["@lsp.type.variable"] = { fg = p.data },
  ["@lsp.type.parameter"] = { fg = p.data },
  ["@lsp.type.property"] = { fg = p.member },
  ["@lsp.type.class"] = { fg = p.type },
  ["@lsp.type.interface"] = { fg = p.type },
  ["@lsp.type.enum"] = { fg = p.type },
  ["@lsp.type.enumMember"] = { fg = p.data },
  ["@lsp.type.type"] = { fg = p.type },
  ["@lsp.type.typeParameter"] = { fg = p.type },
  ["@lsp.type.namespace"] = { fg = p.type },
  ["@lsp.type.struct"] = { fg = p.type },
  ["@lsp.type.event"] = { fg = p.type },
  ["@lsp.type.macro"] = { fg = p.call },
  ["@lsp.type.keyword"] = { fg = p.quiet },
  ["@lsp.type.modifier"] = { fg = p.quiet },
  ["@lsp.type.operator"] = { fg = p.operator },
  ["@lsp.type.decorator"] = { fg = p.control },
  ["@lsp.type.selfKeyword"] = { fg = p.quiet },
  ["@lsp.type.selfParameter"] = { fg = p.quiet },

  ["@lsp.typemod.variable.declaration"] = { fg = p.call },
  ["@lsp.typemod.variable.definition"] = { fg = p.call },
  ["@lsp.typemod.variable.readonly"] = {},
  ["@lsp.typemod.variable.static"] = {},
})

-- Plugins that are installed in this config. Everything else falls back to
-- the groups above, which is usually good enough.
hi({
  GitSignsAdd = { fg = p.ok },
  GitSignsChange = { fg = p.info },
  GitSignsDelete = { fg = p.error },

  BlinkCmpMenu = { link = "Pmenu" },
  BlinkCmpMenuBorder = { link = "FloatBorder" },
  BlinkCmpMenuSelection = { link = "PmenuSel" },
  BlinkCmpDoc = { link = "NormalFloat" },
  BlinkCmpDocBorder = { link = "FloatBorder" },
  BlinkCmpSignatureHelp = { link = "NormalFloat" },
  BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },
  BlinkCmpLabelMatch = { fg = p.call, bold = true },
  BlinkCmpKind = { fg = p.type },

  OilDir = { fg = p.call },
  OilFile = { fg = p.data },
  OilLink = { fg = p.info },
  OilPermission = { fg = p.dim },
  OilSize = { fg = p.dim },
  OilTime = { fg = p.dim },
  OilCreate = { fg = p.ok },
  OilDelete = { fg = p.error },
  OilMove = { fg = p.warn },
  OilCopy = { fg = p.info },

  FlashLabel = { fg = p.bg, bg = p.warn, bold = true },
  FlashMatch = { fg = p.data, bg = p.bg_sel },
  FlashCurrent = { fg = p.data, bg = p.bg_hl },

  WhichKey = { fg = p.call },
  WhichKeyGroup = { fg = p.type },
  WhichKeyDesc = { fg = p.data },
  WhichKeySeparator = { fg = p.dim },
  WhichKeyFloat = { link = "NormalFloat" },

  AlphaHeader = { fg = p.call },
  AlphaButtons = { fg = p.data },
  AlphaShortcut = { fg = p.warn },
  AlphaFooter = { fg = p.comment },
})
