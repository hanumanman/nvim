-- Quill: a Kanagawa-sourced colorscheme following the Alabaster
-- philosophy. Two variants, selected by 'background'.
local palette = require('colorschemes.quill.palette')
local build = require('colorschemes.quill.groups')

local function current_variant()
  return vim.o.background == 'light' and 'light' or 'dark'
end

local function setup()
  local colors = palette[current_variant()]
  local groups = build(colors)

  vim.cmd('hi clear')
  vim.o.termguicolors = true
  vim.g.colors_name = 'quill'

  for name, style in pairs(groups) do
    if type(style) == 'string' then
      vim.api.nvim_set_hl(0, name, { link = style })
    else
      vim.api.nvim_set_hl(0, name, style)
    end
  end

  return colors, groups
end

vim.api.nvim_create_autocmd('OptionSet', {
  pattern = 'background',
  group = vim.api.nvim_create_augroup('QuillBackground', { clear = true }),
  callback = function()
    setup()
  end,
})

return { palette = palette, build = build, setup = setup }
