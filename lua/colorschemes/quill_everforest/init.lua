-- Quill Everforest: Everforest colors arranged in the quill
-- (forestbones) highlight style. Two variants, selected by
-- 'background'.
local palette = require('colorschemes.quill_everforest.palette')
local apply = require('colorschemes.quill.apply')
local build = require('colorschemes.quill_everforest.groups')

local function setup()
  return apply(palette, 'quill_everforest', build)
end

vim.api.nvim_create_autocmd('OptionSet', {
  pattern = 'background',
  group = vim.api.nvim_create_augroup('QuillEverforestBackground', { clear = true }),
  callback = function()
    if vim.g.colors_name == 'quill_everforest' then
      setup()
    end
  end,
})

return { palette = palette, setup = setup }
