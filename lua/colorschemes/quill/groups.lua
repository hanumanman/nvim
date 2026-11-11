-- Quill highlight groups.
--
-- The base spec comes from the zenbones generator, the same generator
-- that forestbones uses. Quill supplies a Kanagawa palette and keeps
-- the forestbones overrides: bold leaf statements, sky preprocessor
-- directives, and water types. Comments use a warm Kanagawa color
-- instead of the dim shade that forestbones derives from the
-- background. Syntax tokens use bright colors instead of the dim
-- foreground shades that forestbones derives.
local lush = require('lush')
local generator = require('zenbones.specs')

local function build(colors, variant)
  local base = generator.generate(colors, variant, generator.get_global_config('quill', variant))

  return lush.extends({ base }).with(function(injected)
    local sym = injected.sym

    return {
      Statement({ fg = colors.leaf, gui = 'bold' }),
      PreProc({ fg = colors.sky }),
      Type({ fg = colors.water }),

      Comment({ fg = colors.comment, gui = 'italic' }),
      SpecialComment({ fg = colors.comment }),

      -- Bright syntax tokens.
      String({ fg = colors.leaf, gui = 'italic' }),
      Character({ fg = colors.blossom, gui = 'italic' }),
      Constant({ fg = colors.blossom, gui = 'italic' }),
      Number({ fg = colors.blossom }),
      Float({ fg = colors.blossom }),
      Identifier({ fg = colors.fg }),
      Special({ fg = colors.fg, gui = 'bold' }),
      Delimiter({ fg = colors.fg }),
      sym('@constant')({ fg = colors.blossom, gui = 'bold' }),
      sym('@markup.quote')({ fg = colors.fg }),
      sym('@markup.link.markdown')({ fg = colors.fg, gui = 'underline' }),
      sym('@markup.link.vimdoc')({ fg = colors.fg, gui = 'underline' }),
      BlinkCmpKind({ fg = colors.fg }),

      AlphaHeader({ fg = colors.water }),
      AlphaButtons({ fg = colors.fg }),
      AlphaShortcut({ fg = colors.fg1 }),
      AlphaFooter({ fg = colors.fg1 }),
    }
  end)
end

return build
