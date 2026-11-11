-- Quill: Kanagawa colors arranged in the forestbones highlight style.
-- Two variants, selected by 'background'.
local palette = require('colorschemes.quill.palette')
local apply = require('colorschemes.quill.apply')
local build = require('colorschemes.quill.groups')

local function setup()
  return apply(palette, 'quill')
end

vim.api.nvim_create_autocmd('OptionSet', {
  pattern = 'background',
  group = vim.api.nvim_create_augroup('QuillBackground', { clear = true }),
  callback = function()
    if vim.g.colors_name == 'quill' then
      setup()
    end
  end,
})

return { palette = palette, build = build, setup = setup }
