-- Quill palette.
--
-- Colors are sourced from the Kanagawa palette
-- (https://github.com/rebelot/kanagawa.nvim) and mapped onto the
-- four-class Alabaster philosophy: only strings, constants, comments
-- and definitions receive color. Comments are intentionally bright
-- instead of Kanagawa's dim greys, so they are read first.
local palette = {
  dark = {
    bg = {
      base = '#181820', -- sumiInk1
      mantle = '#1f1f28', -- sumiInk3
      surface = '#2a2a37', -- sumiInk4
      overlay = '#363646', -- sumiInk5
      selection = '#223249', -- waveBlue1
      selection_primary = '#2d4f67', -- waveBlue2
    },
    fg = {
      body = '#dcd7ba', -- fujiWhite
      muted = '#c8c093', -- oldWhite
    },
    syntax = {
      string = '#98bb6c', -- springGreen
      constant = '#ffa066', -- surimiOrange
      comment = '#e6c384', -- carpYellow
      definition = '#7e9cd8', -- crystalBlue
      punctuation = '#717c7c', -- katanaGray
    },
    semantic = {
      error = '#e46876', -- waveRed
      warn = '#dca561', -- autumnYellow
    },
    pop = {
      caret = '#ff9e3b', -- roninYellow
      search = '#4e8ca2', -- lotusTeal1
      cursearch = '#7aa89f', -- waveAqua2
    },
  },
  light = {
    bg = {
      base = '#f2ecbc', -- lotusWhite3
      mantle = '#e7dba0', -- lotusWhite4
      surface = '#dcd5ac', -- lotusWhite1
      overlay = '#d5cea3', -- lotusWhite0
      selection = '#b5cbd2', -- lotusBlue2
      selection_primary = '#9fb5c9', -- lotusBlue3
    },
    fg = {
      body = '#545464', -- lotusInk1
      muted = '#716e61', -- lotusGray2
    },
    syntax = {
      string = '#6f894e', -- lotusGreen
      constant = '#cc6d00', -- lotusOrange
      comment = '#c84053', -- lotusRed
      definition = '#4d699b', -- lotusBlue4
      punctuation = '#8a8980', -- lotusGray3
    },
    semantic = {
      error = '#d7474b', -- lotusRed2
      warn = '#de9800', -- lotusYellow3
    },
    pop = {
      caret = '#cc6d00', -- lotusOrange
      search = '#4e8ca2', -- lotusTeal1
      cursearch = '#597b75', -- lotusAqua
    },
  },
}

return palette
