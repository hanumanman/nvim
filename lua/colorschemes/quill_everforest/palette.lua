-- Quill Everforest palette.
--
-- Everforest colors (https://github.com/sainnhe/everforest) mapped onto
-- the quill roles. The dark variant uses the hard background and the
-- light variant uses the soft background, to keep the depth that quill
-- has with Kanagawa. Blossom uses orange instead of purple. Comments use
-- a warm yellow instead of Everforest's grey, so they stay readable.
local lush = require('lush')
local util = require('zenbones.util')

local hsluv = lush.hsluv

local palette = {}

palette.dark = util.palette_extend({
  bg = hsluv('#272e33'), -- hard bg0
  bg1 = hsluv('#2e383c'),
  bg2 = hsluv('#374145'),
  bg3 = hsluv('#414b50'),
  bg4 = hsluv('#495156'),
  bg5 = hsluv('#4f5b58'),
  fg = hsluv('#d3c6aa'), -- fg
  leaf = hsluv('#a7c080'), -- green
  water = hsluv('#7fbbb3'), -- blue
  rose = hsluv('#e67e80'), -- red
  wood = hsluv('#dbbc7f'), -- yellow
  blossom = hsluv('#e69875'), -- orange
  sky = hsluv('#83c092'), -- aqua
  grey0 = hsluv('#7a8478'),
  grey1 = hsluv('#859289'),
  grey2 = hsluv('#9da9a0'),
  statusline1 = hsluv('#a7c080'),
  comment = hsluv('#dbbc7f'), -- yellow
}, 'dark')

palette.light = util.palette_extend({
  bg = hsluv('#f3ead3'), -- soft bg0
  bg1 = hsluv('#eae4ca'),
  bg2 = hsluv('#e5dfc5'),
  bg3 = hsluv('#ddd8be'),
  bg4 = hsluv('#d8d3ba'),
  bg5 = hsluv('#b9c0ab'),
  fg = hsluv('#5c6a72'), -- fg
  leaf = hsluv('#8da101'), -- green
  water = hsluv('#3a94c5'), -- blue
  rose = hsluv('#f85552'), -- red
  wood = hsluv('#dfa000'), -- yellow
  blossom = hsluv('#f57d26'), -- orange
  sky = hsluv('#35a77c'), -- aqua
  grey0 = hsluv('#a6b0a0'),
  grey1 = hsluv('#939f91'),
  grey2 = hsluv('#829181'),
  statusline1 = hsluv('#93b259'),
  comment = hsluv('#8a6a10'), -- yellow, darkened for contrast
}, 'light')

return palette
