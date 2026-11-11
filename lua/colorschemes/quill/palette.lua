-- Quill palette.
--
-- Colors come from the Kanagawa palette
-- (https://github.com/rebelot/kanagawa.nvim). The roles follow the
-- forestbones palette so the zenbones generator can derive the same
-- shades: leaf holds statements, water holds types, sky holds
-- preprocessor directives, rose holds errors, wood holds warnings,
-- and blossom holds search matches. Blossom uses orange instead of
-- the violet Kanagawa shade. Comments keep their own warm color so
-- they stay readable without becoming white.
local lush = require('lush')
local util = require('zenbones.util')

local hsluv = lush.hsluv

local palette = {}

palette.dark = util.palette_extend({
  bg = hsluv('#181820'), -- sumiInk1
  fg = hsluv('#dcd7ba'), -- fujiWhite
  leaf = hsluv('#98bb6c'), -- springGreen
  water = hsluv('#7e9cd8'), -- crystalBlue
  rose = hsluv('#e46876'), -- waveRed
  wood = hsluv('#e6c384'), -- carpYellow
  blossom = hsluv('#ffa066'), -- surimiOrange
  sky = hsluv('#7aa89f'), -- waveAqua2
  comment = hsluv('#e6c384'), -- carpYellow
}, 'dark')

palette.light = util.palette_extend({
  bg = hsluv('#f2ecbc'), -- lotusWhite3
  fg = hsluv('#545464'), -- lotusInk1
  leaf = hsluv('#6f894e'), -- lotusGreen
  water = hsluv('#4d699b'), -- lotusBlue4
  rose = hsluv('#d7474b'), -- lotusRed2
  wood = hsluv('#de9800'), -- lotusYellow3
  blossom = hsluv('#cc6d00'), -- lotusOrange
  sky = hsluv('#597b75'), -- lotusAqua
  comment = hsluv('#836f4a'), -- lotusYellow2
}, 'light')

return palette
