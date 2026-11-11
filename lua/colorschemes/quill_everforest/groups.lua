-- Quill Everforest highlight refinements.
--
-- The menus and floats use the Everforest "bright" style: the bg2 shade
-- with a grey1 border. The completion windows use the editor background.
-- The selected menu item uses the statusline1 green background with bg0
-- text. Matched text uses the green color.
local lush = require('lush')
local base_build = require('colorschemes.quill.groups')

local function build(colors, variant)
  local base = base_build(colors, variant)

  return lush.extends({ base }).with(function()
    return {
      -- Predefined color groups, as in the Everforest colorscheme.
      Fg({ fg = colors.fg }),
      Grey({ fg = colors.grey1 }),
      Red({ fg = colors.rose }),
      Orange({ fg = colors.blossom }),
      Yellow({ fg = colors.wood }),
      Green({ fg = colors.leaf }),
      Aqua({ fg = colors.sky }),
      Blue({ fg = colors.water }),

      CursorLine({ bg = colors.bg1 }),
      CursorColumn({ bg = colors.bg1 }),

      Pmenu({ fg = colors.fg, bg = colors.bg2 }),
      PmenuSbar({ bg = colors.bg2 }),
      PmenuThumb({ bg = colors.grey0 }),
      PmenuKind({ fg = colors.leaf, bg = colors.bg2 }),
      PmenuExtra({ fg = colors.grey2, bg = colors.bg2 }),
      PmenuSel({ fg = colors.bg, bg = colors.statusline1 }),
      WildMenu({ fg = colors.bg, bg = colors.statusline1 }),

      NormalFloat({ fg = colors.fg, bg = colors.bg2 }),
      FloatBorder({ fg = colors.grey1, bg = colors.bg2 }),
      FloatTitle({ fg = colors.fg, bg = colors.bg4, gui = 'bold' }),

      BlinkCmpMenu({ fg = colors.fg, bg = colors.bg }),
      BlinkCmpMenuBorder({ fg = colors.grey1, bg = colors.bg }),
      BlinkCmpMenuSelection({ fg = colors.bg, bg = colors.statusline1 }),
      BlinkCmpDoc({ fg = colors.fg, bg = colors.bg }),
      BlinkCmpDocBorder({ fg = colors.grey1, bg = colors.bg }),
      BlinkCmpSignatureHelp({ fg = colors.fg, bg = colors.bg }),
      BlinkCmpSignatureHelpBorder({ fg = colors.grey1, bg = colors.bg }),
      BlinkCmpScrollBarGutter({ bg = colors.bg }),
      BlinkCmpLabelMatch({ fg = colors.leaf, gui = 'bold' }),

      FzfLuaBorder({ fg = colors.grey1 }),
      FzfLuaFzfMatch({ fg = colors.leaf, gui = 'bold' }),
    }
  end)
end

return build
