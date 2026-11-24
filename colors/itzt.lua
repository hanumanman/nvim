-- itzt: a scheme where colour means one thing.
--
-- The rules, in one place:
--
--   * Hierarchy comes from weight and hue, not from luminance. Nothing
--     outranks body text: on dark nothing is brighter, on light nothing is
--     more contrasty.
--   * Bold means "a callable is defined here", and nothing else.
--   * Blue is a name: a call, a declared binding, a callable value. Keywords
--     are quiet, because there are far more of them.
--   * A block's opener and its closer share a hue, so `function` and its
--     `end` pair up, and a loop never looks like a function.
--   * Comments sit at body level. They are prose, not a footnote.
--
-- The two palettes are not mirror images. On dark the accents are light inks
-- at body luminance, with chroma pushed as far as the gamut allows. On light
-- the inks stay dark enough to read on paper and get the same treatment: body
-- stays near-neutral, and the accents do the colour work.
--
-- Dark OKLCH (hue, chroma, contrast against #14161a):
--   data (245, .012, 6.0)   comment (110, .055, 6.0)  call (245, .115, 6.0)
--   quiet (245, .012, 5.8)  control (43, .105, 5.6)   type (75, .118, 5.7)
--   fn (245, .095, 5.7)     loop (194, .085, 5.8)     cond (38, .115, 5.5)
--   block type (82, .095, 5.6)   member (248, .035, 5.3)
--   literal (150, .100, 5.3)     builtin (240, .080, 5.5)
--   operator (245, .010, 4.2)    punct (245, .006, 4.2)
--   error (20, .170, 5.8)   warn (80, .120, 7.9)
--   info (242, .095, 6.6)   hint (155, .060, 6.2)   ok (151, .100, 6.9)
--
-- Light is solved against #f6f2e9: body at 12:1, accents at 4.6-6.1:1. Hue and
-- chroma separate them, not brightness; red stays red, green stays green.

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.g.colors_name = "itzt"

local DARK = {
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
  comment = "#969770",
  call = "#509ad5",
  quiet = "#8c9299",
  control = "#c87c5c",
  block_fn = "#5b96c6",
  block_loop = "#459f9d",
  block_cond = "#cd775c",
  block_type = "#ad8a48",
  type = "#bc8732",
  member = "#7a8d9f",
  literal = "#589866",
  builtin = "#5d93b8",
  operator = "#757a7f",
  punct = "#777a7d",

  error = "#ef656c",
  warn = "#d4a34b",
  info = "#63a2d0",
  hint = "#78a185",
  ok = "#6cae7c",

  search = "#344b66",
  search_fg = "#14161a",
  incsearch = "#6b89a8",
  statusline_nc_fg = "#5f6670",
  statusline_nc_bg = "#171a1f",
  tabline_fg = "#6c7583",
  pmenu_sel = "#2b3441",
  thumb = "#333b46",
  whitespace = "#2b3138",
  diff_add = "#17291c",
  diff_change = "#1c2735",
  diff_delete = "#2b1a1f",
  diff_text = "#2c415c",
}

local LIGHT = {
  bg = "#f6f2e9",
  bg_alt = "#efe9dd",
  bg_float = "#fbf8f1",
  bg_line = "#f1ebe0",
  bg_sel = "#e6dfd1",
  bg_hl = "#ece5d8",
  border = "#d8d0c0",
  dim = "#9c9280",
  dim_hard = "#c4bba9",

  data = "#332e2a",
  comment = "#56612f",
  call = "#015ab1",
  quiet = "#35312c",
  control = "#a73d00",
  block_fn = "#0060ad",
  block_loop = "#016869",
  block_cond = "#a73301",
  block_type = "#7d5a00",
  type = "#8b5502",
  member = "#676059",
  literal = "#007132",
  builtin = "#036790",
  operator = "#615d58",
  punct = "#5e5b56",

  error = "#c1121f",
  warn = "#9a6200",
  info = "#0268a5",
  hint = "#2c6c47",
  ok = "#02752c",

  search = "#f5d77e",
  search_fg = "#332e2a",
  incsearch = "#edbd3f",
  statusline_nc_fg = "#857c6c",
  statusline_nc_bg = "#efe9dd",
  tabline_fg = "#7a7263",
  pmenu_sel = "#ddd4c4",
  thumb = "#c9bfae",
  whitespace = "#d8d0c0",
  diff_add = "#dcefd4",
  diff_change = "#e2ebf7",
  diff_delete = "#f6d8d2",
  diff_text = "#c9dcf7",
}

local p = vim.o.background == "light" and LIGHT or DARK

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
  Search = { bg = p.search },
  IncSearch = { fg = p.search_fg, bg = p.incsearch },
  CurSearch = { link = "IncSearch" },
  MatchParen = { fg = p.type, bold = true },

  StatusLine = { fg = p.data, bg = p.bg_alt },
  StatusLineNC = { fg = p.statusline_nc_fg, bg = p.statusline_nc_bg },
  WinSeparator = { fg = p.border },
  VertSplit = { link = "WinSeparator" },

  TabLine = { fg = p.tabline_fg, bg = p.bg_alt },
  TabLineSel = { fg = p.data, bg = p.bg },
  TabLineFill = { bg = p.bg },

  Pmenu = { fg = p.data, bg = p.bg_float },
  PmenuSel = { fg = p.data, bg = p.pmenu_sel, bold = true },
  PmenuSbar = { bg = p.bg_float },
  PmenuThumb = { bg = p.thumb },

  NonText = { fg = p.dim_hard },
  SpecialKey = { fg = p.dim_hard },
  Whitespace = { fg = p.whitespace },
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
  WildMenu = { fg = p.data, bg = p.pmenu_sel },

  SpellBad = { undercurl = true, sp = p.error },
  SpellCap = { undercurl = true, sp = p.warn },
  SpellRare = { undercurl = true, sp = p.ok },
  SpellLocal = { undercurl = true, sp = p.info },

  DiffAdd = { bg = p.diff_add },
  DiffChange = { bg = p.diff_change },
  DiffDelete = { bg = p.diff_delete },
  DiffText = { bg = p.diff_text },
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
