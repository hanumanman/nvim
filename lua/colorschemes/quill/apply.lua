-- Apply the quill highlight style to a palette.
-- Both the Kanagawa quill and its Everforest variant use this function.
local lush = require('lush')
local default_build = require('colorschemes.quill.groups')

local function current_variant()
  return vim.o.background == 'light' and 'light' or 'dark'
end

local function apply(palette, name, build)
  local variant = current_variant()
  local colors = palette[variant]

  vim.o.termguicolors = true
  vim.g.colors_name = name

  lush((build or default_build)(colors, variant), { force_clean = true })
  require('zenbones.term').apply_colors(colors)

  -- Let plugins restore the default groups that 'hi clear' removed.
  vim.api.nvim_exec_autocmds('ColorScheme', { pattern = name })

  return colors
end

return apply
