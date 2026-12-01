-- itzt: a scheme where colour means one thing.
--
-- The rules, in one place:
--
--   * Hierarchy comes from weight and hue, not from luminance. Nothing
--     outranks body text: on dark nothing is brighter, on light nothing is
--     more contrasty.
--   * A declared callable is the only bold italic text.
--   * Blue is a name: a call, a declared binding, a callable value. Keywords
--     are quiet, because there are far more of them.
--   * A block's opener and its closer share a hue, so `function` and its
--     `end` pair up, and a loop never looks like a function.
--   * Comments sit at body level. They are prose, not a footnote.
--
-- The hues come from Nordic's Frost and Aurora families. The rules above
-- decide which hue goes where; Nordic only supplies the ink. The two palettes
-- are not mirror images. On dark the accents are light inks at body luminance,
-- with chroma pushed as far as the gamut allows. On light the Nordic hues are
-- darkened to inks that read on paper and get the same treatment: body stays
-- near-neutral, and the accents do the colour work. Light chroma runs about
-- 1.75x the Nordic base, and the inks are lifted so the hues read brighter on
-- paper; dark keeps the base.
--
-- Dark OKLCH (hue, chroma, contrast against #242933):
--   data (264, .024, 8.7)   comment (332, .054, 6.0)  call (249, .059, 5.4)
--   quiet (266, .025, 8.2)  control (37, .082, 6.0)   type (84, .089, 9.3)
--   fn (249, .059, 5.4)     loop (194, .048, 7.0)     cond (38, .096, 5.1)
--   block type (84, .089, 9.3)   member (195, .054, 6.3)
--   literal (131, .075, 7.2)     builtin (217, .062, 7.3)
--   operator (254, .077, 3.6)    punct (256, .043, 3.0)
--   error (14, .105, 4.2)   warn (84, .075, 10.1)
--   info (217, .062, 7.3)   hint (131, .064, 8.1)   ok (131, .075, 7.2)
--
-- Light is solved against #f7f8fb: body at 11.8:1, accents at 4.0-5.0:1. Hue
-- and chroma separate them, not brightness; red stays red, green stays green.

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.g.colors_name = "itzt"

local DARK = {
  bg = "#242933",
  bg_alt = "#191d24",
  bg_float = "#1e222a",
  bg_line = "#222630",
  bg_sel = "#3b4252",
  bg_hl = "#2e3440",
  border = "#434c5e",
  dim = "#4c566a",
  dim_hard = "#3b4252",

  data = "#c0c8d8",
  comment = "#be9db8",
  call = "#81a1c1",
  quiet = "#bbc3d4",
  control = "#d79784",
  block_fn = "#81a1c1",
  block_loop = "#8fbcbb",
  block_cond = "#d08770",
  block_type = "#ebcb8b",
  type = "#ebcb8b",
  member = "#80b3b2",
  literal = "#a3be8c",
  builtin = "#88c0d0",
  operator = "#5e81ac",
  punct = "#60728a",

  error = "#c5727a",
  warn = "#efd49f",
  info = "#88c0d0",
  hint = "#b1c89d",
  ok = "#a3be8c",

  search = "#2e3440",
  search_fg = "#d8dee9",
  incsearch = "#3b4252",
  statusline_nc_fg = "#4c566a",
  statusline_nc_bg = "#191d24",
  tabline_fg = "#60728a",
  pmenu_sel = "#2e3440",
  thumb = "#434c5e",
  whitespace = "#3b4252",
  diff_add = "#3d4745",
  diff_change = "#37414f",
  diff_delete = "#43343e",
  diff_text = "#3d4f5a",
}

local LIGHT = {
  bg = "#f7f8fb",
  bg_alt = "#eceff4",
  bg_float = "#ffffff",
  bg_line = "#eceff4",
  bg_sel = "#d8dee9",
  bg_hl = "#e5e9f0",
  border = "#d8dee9",
  dim = "#60728a",
  dim_hard = "#bbc3d4",

  data = "#2e3440",
  comment = "#9a5c8f",
  call = "#3f75ac",
  quiet = "#4c566a",
  control = "#bd4114",
  block_fn = "#3f75ac",
  block_loop = "#1d7f7f",
  block_cond = "#c2441d",
  block_type = "#8c6f2f",
  type = "#8a6c2d",
  member = "#268484",
  literal = "#547e20",
  builtin = "#017c94",
  operator = "#4c566a",
  punct = "#60728a",

  error = "#dc2450",
  warn = "#907845",
  info = "#017c94",
  hint = "#547f22",
  ok = "#547e20",

  search = "#ebcb8b",
  search_fg = "#191d24",
  incsearch = "#e7c173",
  statusline_nc_fg = "#60728a",
  statusline_nc_bg = "#eceff4",
  tabline_fg = "#60728a",
  pmenu_sel = "#d8dee9",
  thumb = "#bbc3d4",
  whitespace = "#d8dee9",
  diff_add = "#dae2d4",
  diff_change = "#d6e0ed",
  diff_delete = "#f2d2dc",
  diff_text = "#bad9e1",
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
  ["@function.builtin"] = { fg = p.call },
  ["@function.call"] = { fg = p.call },
  ["@function.macro"] = { fg = p.call },
  ["@function.method"] = { fg = p.call },
  ["@function.method.call"] = { fg = p.call },
  ["@function.definition"] = { fg = p.call, bold = true, italic = true },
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
