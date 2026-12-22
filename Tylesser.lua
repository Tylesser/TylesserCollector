local addonName, ns = ...

-- The shared Tylesser "Runestone" look: dark stone panels, double gold borders, hex studs in the corners,
-- the emblem medallion and Cinzel headings. Every Tylesser addon ships the same copy of this file; change
-- them together. Only plain textures and font strings, so it works on every client from Classic to Retail.

local T = {}
ns.T = T

local MEDIA = "Interface\\AddOns\\" .. addonName .. "\\Media\\"
T.LOCALE = GetLocale and GetLocale() or "enUS"
-- Cinzel has no Cyrillic (or Korean / Chinese) letters: those clients write the headings in the game's own font.
local GAME_FONT_LOCALES = { ruRU = true, koKR = true, zhCN = true, zhTW = true }
T.FONT = GAME_FONT_LOCALES[T.LOCALE] and (STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF") or (MEDIA .. "Cinzel-Bold.ttf")

-- Translations (2026-11-27, the user's request: German, French, Spanish, Russian, Portuguese). Every text is written
-- in English and read through ns.L: L["Feedback"] is the client's language when a Locales file gave it, else the
-- English text itself (a missing translation shows English, never nothing). Texts with values keep the placeholders:
-- L["Next post in %s."]:format(time). Locales files call T.Translations(locale, { [english] = text, ... }); esMX
-- reads esES, enGB nothing.
-- A key may carry a context after "##" when one English word needs two translations ("Soft##sound" next to "Soft"
-- for a glow): the English shown is the part before "##".
local translated = {}
ns.L = setmetatable({}, { __index = function(_, key)
  local text = translated[key]
  if text then
    return text
  end
  return type(key) == "string" and key:match("^(.-)##") or key
end })
local SAME_AS = { esMX = "esES", ptPT = "ptBR" }
function T.Translations(locale, list)
  if locale ~= T.LOCALE and locale ~= SAME_AS[T.LOCALE] then
    return
  end
  for english, text in pairs(list) do
    if type(english) == "string" and type(text) == "string" and text ~= "" then
      translated[english] = text
    end
  end
end
local L = ns.L
T.EMBLEM = MEDIA .. "Emblem"
T.STUD = MEDIA .. "Stud"
T.STUD_RUBY = MEDIA .. "StudRuby"

-- The look's colours. T.ApplyTheme sets them to the theme's (in place: code that kept one of these tables sees the
-- theme too); these defaults are Runestone's.
T.GOLD = { 0.94, 0.76, 0.31 }
T.GOLD_DEEP = { 0.78, 0.54, 0.12 }
T.BRONZE = { 0.54, 0.35, 0.05 }
T.EDGE = { 0.29, 0.18, 0.02 }
T.PARCHMENT = { 0.91, 0.87, 0.78 }
T.MUTED = { 0.72, 0.65, 0.49 }
T.RUBY = { 0.88, 0.19, 0.31 }
T.GREY = { 0.35, 0.35, 0.35 }
T.STONE_TOP = { 0.15, 0.13, 0.18 }
T.STONE_BOTTOM = { 0.09, 0.07, 0.11 }
T.FONT_SIZE = 1

-- Themes (2026-12-09, the user's request: "add all theme options that exists in codex addon to all other addons so
-- players can select their themes for standalone addons"). Codex's eight looks, in Codex's own token format
-- (Codex/Theme.lua documents it), cut down to what this file draws: panels (T.Stone), title bands, headings, dividers,
-- buttons, check boxes, edit boxes and the colours above. One theme for every Tylesser addon (the user's choice): it
-- is picked in the settings window's title bar (T.ShowThemePicker) and kept in the SavedVariable TylesserTheme =
-- { id, time } that every addon's .toc declares (each addon's file holds a copy; the newest one wins, LoadSavedTheme).
-- With Codex installed it follows Codex's theme: Codex hands its own loaded theme to T.ApplyTheme(theme, true) and
-- its theme picks write TylesserTheme (T.NoteTheme); a pick here calls TylesserCodex.SetTheme. A theme shows after
-- a reload: widgets read it when they are made. Inter (Dusk, Obsidian, Onyx) and IM Fell English SC (Hearthwood) ship
-- in Media/ with their SIL OFL licence files; Cinzel and IM Fell have no Cyrillic letters (GAME_FONT_LOCALES).
-- `desc` is a function: this file's translations are registered at its end, after the table is made.
local GAME_FONT = STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
T.ROUND, T.ROUND_LINE = MEDIA .. "Round", MEDIA .. "RoundLine"

local function Alpha(color, alpha)
  return { color[1], color[2], color[3], alpha }
end

local DUSKS = { -- Dusk, Obsidian and Onyx share their shape: one hairline, rounded corners, Inter
  dusk = { window = { 0.086, 0.098, 0.118 }, raised = { 0.125, 0.145, 0.173 }, card = { 0.106, 0.122, 0.145 },
    text = { 0.843, 0.859, 0.878 }, muted = { 0.545, 0.576, 0.616 }, accent = { 0.498, 0.722, 0.690 },
    hair = { 0.15, 0.161, 0.18 }, rule = { 0.141, 0.152, 0.171 }, line = { 0.214, 0.224, 0.241 },
    buttonLine = { 0.195, 0.213, 0.239 }, alpha = 0.94, name = "Dusk",
    desc = function() return L["Calm blue-grey, a soft teal, rounded corners."] end },
  obsidian = { window = { 0.047, 0.047, 0.051 }, raised = { 0.090, 0.090, 0.102 }, card = { 0.067, 0.067, 0.075 },
    text = { 0.839, 0.831, 0.812 }, muted = { 0.518, 0.506, 0.482 }, accent = { 0.784, 0.635, 0.353 },
    hair = { 0.114, 0.114, 0.117 }, rule = { 0.104, 0.104, 0.108 }, line = { 0.180, 0.180, 0.184 },
    buttonLine = { 0.163, 0.163, 0.174 }, alpha = 0.96, name = "Obsidian",
    desc = function() return L["Near-black with a warm gold accent."] end },
  onyx = { window = { 0.039, 0.043, 0.047 }, raised = { 0.078, 0.086, 0.098 }, card = { 0.059, 0.067, 0.075 },
    text = { 0.827, 0.843, 0.863 }, muted = { 0.486, 0.518, 0.553 }, accent = { 0.435, 0.698, 0.659 },
    hair = { 0.106, 0.110, 0.114 }, rule = { 0.097, 0.101, 0.104 }, line = { 0.174, 0.177, 0.180 },
    buttonLine = { 0.152, 0.159, 0.170 }, alpha = 0.96, name = "Onyx",
    desc = function() return L["Cool black with a soft teal."] end },
}
local function Dusk(id)
  local c = DUSKS[id]
  return {
    id = id, name = c.name, desc = c.desc, swatch = c.accent,
    font = { head = MEDIA .. "Inter-SemiBold.ttf", headSize = 1 },
    text = c.text, muted = c.muted, accent = c.accent, titleText = c.text,
    panel = { from = c.window, to = c.window, alpha = c.alpha },
    rings = { { inset = 0, color = c.hair, size = 1 } },
    round = { window = 10, button = 6, box = 8 },
    titlebar = { from = Alpha(c.card, c.alpha), to = Alpha(c.card, c.alpha), line = c.line, upper = false },
    inset = { fill = Alpha(c.card, 0.92), line = c.rule }, divider = c.line,
    button = { from = c.raised, to = c.raised, line = c.buttonLine, text = c.text, hover = { 1, 1, 1, 0.05 } },
    sectionCaps = false,
  }
end

local SILVER = { 0.66, 0.66, 0.69 }
local BRASS = { 0.71, 0.51, 0.25 }
local SLATE_LINE = { 0.18, 0.2, 0.24 }
local BRONZE_THEME = { window = { 0.098, 0.082, 0.067 }, raised = { 0.157, 0.129, 0.098 },
  card = { 0.071, 0.059, 0.047 }, gold = { 0.886, 0.714, 0.333 }, line = { 0.416, 0.329, 0.204 },
  rule = { 0.290, 0.235, 0.161 } }
T.THEMES = {
  { id = "runestone", name = "Runestone", desc = function() return L["Dark stone, gold borders and studs."] end, swatch = { 0.94, 0.76, 0.31 },
    -- the look every Tylesser addon had before themes, kept exactly (three border lines, the shine on buttons)
    font = { head = MEDIA .. "Cinzel-Bold.ttf", headSize = 1 },
    text = { 0.91, 0.87, 0.78 }, muted = { 0.72, 0.65, 0.49 }, accent = { 0.94, 0.76, 0.31 },
    panel = { from = { 0.09, 0.07, 0.11 }, to = { 0.15, 0.13, 0.18 }, alpha = 0.97 },
    rings = { { inset = 0, color = { 0.78, 0.54, 0.12 } }, { inset = 3, color = { 0.78, 0.54, 0.12 } },
      { inset = 4, color = { 0.29, 0.18, 0.02 } } },
    corner = { texture = T.STUD, size = 18 },
    titlebar = { from = { 0.14, 0.08, 0.04 }, to = { 0.29, 0.16, 0.06 }, line = { 0.78, 0.54, 0.12 }, lineSize = 2,
      upper = true },
    divider = { 0.78, 0.54, 0.12 }, edge = { 0.29, 0.18, 0.02 },
    button = { from = { 0.11, 0.10, 0.14 }, to = { 0.24, 0.22, 0.27 }, line = { 0.54, 0.35, 0.05 },
      text = { 0.94, 0.76, 0.31 }, hover = { 0.94, 0.76, 0.31, 0.14 }, shine = true },
    primary = { from = { 0.16, 0.09, 0.04 }, to = { 0.29, 0.16, 0.06 }, line = { 0.78, 0.54, 0.12 }, lineSize = 2,
      inner = { 0.29, 0.18, 0.02 }, text = { 0.94, 0.76, 0.31 } },
    field = { fill = { 0.06, 0.05, 0.07 }, line = { 0.54, 0.35, 0.05 }, checkLine = 2 },
    sectionCaps = true },
  { id = "hearthwood", name = "Hearthwood", desc = function() return L["Warm wood with brass rivets."] end, swatch = { 0.83, 0.64, 0.29 },
    font = { head = MEDIA .. "IMFellEnglishSC.ttf", headSize = 1.1 },
    text = { 0.95, 0.89, 0.8 }, muted = { 0.8, 0.7, 0.54 }, accent = { 0.94, 0.73, 0.33 },
    titleText = { 0.96, 0.83, 0.54 },
    panel = { from = { 0.17, 0.1, 0.05 }, to = { 0.3, 0.19, 0.11 }, alpha = 0.97, tile = MEDIA .. "Wood", tileAlpha = 0.9 },
    rings = { { inset = 0, color = { 0.11, 0.06, 0.02 } }, { inset = 1, color = { 0.54, 0.35, 0.17 } },
      { inset = 2, color = { 0.11, 0.06, 0.02 } } },
    corner = { texture = MEDIA .. "Rivet", size = 16 },
    titlebar = { from = { 0.26, 0.16, 0.06 }, to = { 0.43, 0.27, 0.14 }, line = BRASS, upper = false },
    inset = { fill = { 0.11, 0.06, 0.02, 0.5 }, line = { 0.71, 0.51, 0.25, 0.5 } }, divider = BRASS,
    button = { from = { 0.29, 0.18, 0.09 }, to = { 0.48, 0.32, 0.19 }, line = BRASS, text = { 0.96, 0.83, 0.54 },
      hover = { 0.94, 0.73, 0.33, 0.16 } },
    sectionCaps = true },
  { id = "classic", name = "Classic", desc = function() return L["Close to the game's own colours."] end, swatch = { 0.65, 0.11, 0.11 },
    font = { head = GAME_FONT, headSize = 1.05 },
    text = { 1, 1, 1 }, muted = { 0.71, 0.71, 0.71 }, accent = { 1, 0.82, 0 },
    panel = { from = { 0.04, 0.04, 0.05 }, to = { 0.11, 0.11, 0.13 }, alpha = 0.95 },
    rings = { { inset = 0, color = SILVER }, { inset = 1, color = { 0.23, 0.23, 0.25 } } },
    titlebar = { from = { 0.09, 0.09, 0.11 }, to = { 0.2, 0.2, 0.23 }, line = SILVER, upper = false },
    inset = { fill = { 0, 0, 0, 0.45 }, line = { 0.66, 0.66, 0.69, 0.35 } }, divider = { 0.5, 0.5, 0.53 },
    button = { from = { 0.37, 0.04, 0.04 }, to = { 0.65, 0.11, 0.11 }, line = { 0.16, 0, 0 }, text = { 1, 0.82, 0 },
      hover = { 1, 0.6, 0.4, 0.15 } },
    sectionCaps = true },
  { id = "slate", name = "Slate", desc = function() return L["Flat, quiet and minimal."] end, swatch = { 0.36, 0.78, 1 },
    font = { head = "Fonts\\ARIALN.TTF", headSize = 1.15 },
    text = { 0.9, 0.91, 0.93 }, muted = { 0.64, 0.67, 0.71 }, accent = { 0.36, 0.78, 1 },
    titleText = { 0.9, 0.91, 0.93 },
    panel = { from = { 0.08, 0.09, 0.11 }, to = { 0.08, 0.09, 0.11 }, alpha = 0.95 },
    rings = { { inset = 0, color = SLATE_LINE } },
    corner = { texture = MEDIA .. "Dot", size = 10, color = { 0.36, 0.78, 1, 0.8 } },
    titlebar = { from = { 0.1, 0.12, 0.14 }, to = { 0.1, 0.12, 0.14 }, line = SLATE_LINE, upper = false },
    inset = { fill = { 0.06, 0.07, 0.09, 1 }, line = { 0.15, 0.16, 0.2, 1 } }, divider = { 0.27, 0.3, 0.35 },
    button = { from = { 0.14, 0.15, 0.19 }, to = { 0.14, 0.15, 0.19 }, line = { 0.23, 0.25, 0.3 },
      text = { 0.9, 0.91, 0.93 }, hover = { 0.36, 0.78, 1, 0.12 } },
    sectionCaps = true },
  Dusk("dusk"),
  Dusk("obsidian"),
  Dusk("onyx"),
  { id = "bronze", name = "Bronze", desc = function() return L["Calm warm brown, thin bronze lines, the game's font."] end,
    swatch = BRONZE_THEME.gold,
    font = { head = GAME_FONT, headSize = 1 },
    text = { 0.910, 0.875, 0.800 }, muted = { 0.659, 0.612, 0.533 }, accent = BRONZE_THEME.gold,
    panel = { from = BRONZE_THEME.window, to = BRONZE_THEME.window, alpha = 0.92 },
    rings = { { inset = 0, color = BRONZE_THEME.line } },
    titlebar = { from = Alpha(BRONZE_THEME.card, 0.9), to = Alpha(BRONZE_THEME.card, 0.9), line = BRONZE_THEME.rule,
      upper = false },
    inset = { fill = Alpha(BRONZE_THEME.card, 0.7), line = BRONZE_THEME.rule }, divider = BRONZE_THEME.line,
    button = { from = BRONZE_THEME.raised, to = BRONZE_THEME.raised, line = BRONZE_THEME.line,
      text = BRONZE_THEME.gold, hover = Alpha(BRONZE_THEME.gold, 0.08) },
    sectionCaps = false },
}

function T.ThemeByID(id)
  for _, theme in ipairs(T.THEMES) do
    if theme.id == id then
      return theme
    end
  end
end

local function Copy3(target, source)
  if type(source) == "table" then
    target[1], target[2], target[3] = source[1] or 0, source[2] or 0, source[3] or 0
  end
end

-- A theme with everything this file draws filled in: Codex's themes (handed in by Codex) and the cut-down ones above
-- leave out what they don't need. The theme itself is never changed.
local function Complete(def)
  local theme = {}
  for key, value in pairs(def) do
    theme[key] = value
  end
  theme.font = type(def.font) == "table" and def.font or {}
  theme.accent = def.accent or { 1, 0.82, 0 }
  theme.text = def.text or { 1, 1, 1 }
  theme.muted = def.muted or { 0.7, 0.7, 0.7 }
  theme.titleText = def.titleText or theme.accent
  theme.panel = type(def.panel) == "table" and def.panel or { from = { 0.06, 0.06, 0.07 }, to = { 0.11, 0.11, 0.12 } }
  theme.rings = type(def.rings) == "table" and def.rings[1] and def.rings or { { inset = 0, color = { 0.35, 0.35, 0.38 } } }
  local firstLine = theme.rings[1].color
  theme.titlebar = type(def.titlebar) == "table" and def.titlebar or { from = theme.panel.from, to = theme.panel.to,
    line = firstLine }
  theme.button = type(def.button) == "table" and def.button or { from = theme.panel.from, to = theme.panel.to,
    line = firstLine, text = theme.accent }
  theme.divider = def.divider or theme.titlebar.line or firstLine
  theme.edge = def.edge or (theme.rings[2] and theme.rings[2].color) or theme.panel.from
  theme.primary = type(def.primary) == "table" and def.primary or { from = theme.button.from, to = theme.button.to,
    line = theme.accent, text = theme.button.text or theme.accent }
  local inset = type(def.inset) == "table" and def.inset or {}
  theme.field = type(def.field) == "table" and def.field or { fill = inset.fill or { 0, 0, 0, 0.5 },
    line = theme.button.line or firstLine }
  return theme
end

-- Makes `def` (one of T.THEMES, or Codex's loaded theme with fromHost) the look of the widgets made from now on.
function T.ApplyTheme(def, fromHost)
  if type(def) ~= "table" then
    return
  end
  local theme = Complete(def)
  T.THEME, T.themeFromHost = theme, fromHost and true or nil
  Copy3(T.GOLD, theme.accent)
  Copy3(T.GOLD_DEEP, theme.divider)
  Copy3(T.BRONZE, theme.button.line or theme.divider)
  Copy3(T.EDGE, theme.edge)
  Copy3(T.PARCHMENT, theme.text)
  Copy3(T.MUTED, theme.muted)
  Copy3(T.STONE_BOTTOM, theme.panel.from)
  Copy3(T.STONE_TOP, theme.panel.to)
  local head = type(theme.font.head) == "string" and theme.font.head or GAME_FONT
  local latinOnly = head:find("Cinzel") or head:find("IMFell")
  T.FONT = (latinOnly and GAME_FONT_LOCALES[T.LOCALE]) and GAME_FONT or head
  T.FONT_SIZE = type(theme.font.headSize) == "number" and theme.font.headSize or 1
end
T.ApplyTheme(T.THEMES[1])

-- The theme's corner radius for "window", "button" or "box", or nil (square corners).
local function Radius(kind)
  local round = T.THEME and T.THEME.round
  local radius = type(round) == "table" and round[kind]
  return type(radius) == "number" and radius > 0 and radius or nil
end
T.Radius = Radius

-- Fills a texture with a gradient; VERTICAL runs from `from` at the bottom to `to` at the top.
function T.Gradient(texture, orientation, from, to, alphaFrom, alphaTo)
  local a1, a2 = alphaFrom or 1, alphaTo or 1
  texture:SetColorTexture(1, 1, 1, 1)
  if CreateColor and texture.SetGradient then
    local ok = pcall(texture.SetGradient, texture, orientation,
      CreateColor(from[1], from[2], from[3], a1), CreateColor(to[1], to[2], to[3], a2))
    if ok then
      return
    end
  end
  if texture.SetGradientAlpha then
    texture:SetGradientAlpha(orientation, from[1], from[2], from[3], a1, to[1], to[2], to[3], a2)
  else
    texture:SetColorTexture(from[1], from[2], from[3], (a1 + a2) / 2)
  end
end

-- The theme's heading font (Cinzel in Runestone) at `size`, with the game font as fallback if the file can't be loaded.
function T.Font(fontString, size, color)
  local scaled = math.floor(size * (T.FONT_SIZE or 1) + 0.5)
  if not fontString:SetFont(T.FONT, scaled, "") then
    fontString:SetFontObject(size >= 16 and "GameFontNormalLarge" or "GameFontNormal")
  end
  fontString:SetShadowOffset(1, -1)
  fontString:SetShadowColor(0, 0, 0, 1)
  color = color or T.GOLD
  fontString:SetTextColor(color[1], color[2], color[3])
end

-- A text in capitals when the theme writes its headings so (Runestone), else as it is.
local function Caps(text, upper)
  if type(text) ~= "string" then
    return text
  end
  return upper and text:upper() or text
end
T.Caps = Caps

-- A rectangle of lines `inset` units in from the frame's edges.
function T.Outline(frame, inset, color, thickness, layer, sublevel)
  thickness = thickness or 1
  local lines = {}
  for index = 1, 4 do
    lines[index] = frame:CreateTexture(nil, layer or "BORDER", nil, sublevel or 0)
  end
  local top, bottom, left, right = lines[1], lines[2], lines[3], lines[4]
  top:SetPoint("TOPLEFT", inset, -inset)
  top:SetPoint("TOPRIGHT", -inset, -inset)
  top:SetHeight(thickness)
  bottom:SetPoint("BOTTOMLEFT", inset, inset)
  bottom:SetPoint("BOTTOMRIGHT", -inset, inset)
  bottom:SetHeight(thickness)
  left:SetPoint("TOPLEFT", inset, -inset)
  left:SetPoint("BOTTOMLEFT", inset, inset)
  left:SetWidth(thickness)
  right:SetPoint("TOPRIGHT", -inset, -inset)
  right:SetPoint("BOTTOMRIGHT", -inset, inset)
  right:SetWidth(thickness)
  T.ColorLines(lines, color)
  return lines
end

function T.ColorLines(lines, color, alpha)
  for _, line in ipairs(lines) do
    line:SetColorTexture(color[1], color[2], color[3], alpha or 1)
  end
end

-- Rounded corners (Dusk, Obsidian, Onyx), as Codex draws them (Codex/Widgets.lua UI.RoundFill / UI.RoundLine): a
-- rounded box is nine pieces, four quarters of Media/Round (a smooth white disc) in the corners and plain rectangles
-- between them; its hairline is four quarters of Media/RoundLine and four 1 px lines. A corner quarter keeps its
-- texture: SetColorTexture on it tints it (so T.ColorLines can recolour rounded lines too).
local QUARTERS = { -- point, texcoords, x / y sign of the inset
  { "TOPLEFT", 0, 0.5, 0, 0.5, 1, -1 }, { "TOPRIGHT", 0.5, 1, 0, 0.5, -1, -1 },
  { "BOTTOMLEFT", 0, 0.5, 0.5, 1, 1, 1 }, { "BOTTOMRIGHT", 0.5, 1, 0.5, 1, -1, 1 },
}
local function TintQuarter(self, r, g, b, a)
  self:SetVertexColor(r, g, b, a or 1)
end
local function Quarter(piece, path, q)
  piece:SetTexture(path)
  piece:SetTexCoord(q[2], q[3], q[4], q[5])
  piece.SetColorTexture = TintQuarter
end
local function Paint(pieces, color, alpha)
  for _, piece in ipairs(pieces) do
    piece:SetColorTexture(color[1], color[2], color[3], alpha or color[4] or 1)
  end
end

-- A flat rounded fill over `box`, drawn as textures of `frame`. opts: layer, sublevel, alpha. pieces.middle is the
-- big middle piece.
function T.RoundFill(frame, box, radius, color, opts)
  opts = opts or {}
  local pieces = {}
  local function Piece()
    local piece = frame:CreateTexture(nil, opts.layer or "BACKGROUND", nil, opts.sublevel)
    pieces[#pieces + 1] = piece
    return piece
  end
  for _, q in ipairs(QUARTERS) do
    local piece = Piece()
    Quarter(piece, T.ROUND, q)
    piece:SetSize(radius, radius)
    piece:SetPoint(q[1], box, q[1], 0, 0)
  end
  local top = Piece()
  top:SetPoint("TOPLEFT", box, "TOPLEFT", radius, 0)
  top:SetPoint("BOTTOMRIGHT", box, "TOPRIGHT", -radius, -radius)
  local bottom = Piece()
  bottom:SetPoint("TOPLEFT", box, "BOTTOMLEFT", radius, radius)
  bottom:SetPoint("BOTTOMRIGHT", box, "BOTTOMRIGHT", -radius, 0)
  local middle = Piece()
  middle:SetPoint("TOPLEFT", box, "TOPLEFT", 0, -radius)
  middle:SetPoint("BOTTOMRIGHT", box, "BOTTOMRIGHT", 0, radius)
  pieces.middle = middle
  Paint(pieces, color, opts.alpha)
  return pieces
end

-- A rounded 1 px line along the edge of `box`. opts: layer, sublevel.
function T.RoundLine(frame, box, radius, color, opts)
  opts = opts or {}
  local pieces = {}
  local function Piece()
    local piece = frame:CreateTexture(nil, opts.layer or "BORDER", nil, opts.sublevel)
    pieces[#pieces + 1] = piece
    return piece
  end
  for _, q in ipairs(QUARTERS) do
    local piece = Piece()
    Quarter(piece, T.ROUND_LINE, q)
    piece:SetSize(radius, radius)
    piece:SetPoint(q[1], box, q[1], 0, 0)
  end
  local top = Piece()
  top:SetPoint("TOPLEFT", box, "TOPLEFT", radius, 0)
  top:SetPoint("TOPRIGHT", box, "TOPRIGHT", -radius, 0)
  top:SetHeight(1)
  local bottom = Piece()
  bottom:SetPoint("BOTTOMLEFT", box, "BOTTOMLEFT", radius, 0)
  bottom:SetPoint("BOTTOMRIGHT", box, "BOTTOMRIGHT", -radius, 0)
  bottom:SetHeight(1)
  local left = Piece()
  left:SetPoint("TOPLEFT", box, "TOPLEFT", 0, -radius)
  left:SetPoint("BOTTOMLEFT", box, "BOTTOMLEFT", 0, radius)
  left:SetWidth(1)
  local right = Piece()
  right:SetPoint("TOPRIGHT", box, "TOPRIGHT", 0, -radius)
  right:SetPoint("BOTTOMRIGHT", box, "BOTTOMRIGHT", 0, radius)
  right:SetWidth(1)
  Paint(pieces, color)
  return pieces
end

-- Double gold border, as on icons and party buttons. Recolor it with T.SetBorderColor.
function T.DoubleBorder(frame, color, layer)
  local border = {
    outer = T.Outline(frame, 0, color or T.GOLD_DEEP, 1, layer or "OVERLAY"),
    inner = T.Outline(frame, 2, color or T.GOLD_DEEP, 1, layer or "OVERLAY"),
    shade = T.Outline(frame, 1, { 0, 0, 0 }, 1, layer or "OVERLAY"),
  }
  return border
end

function T.SetBorderColor(border, color, alpha)
  T.ColorLines(border.outer, color, alpha)
  T.ColorLines(border.inner, color, alpha)
end

function T.Stud(parent, size, ruby, layer)
  local stud = parent:CreateTexture(nil, layer or "OVERLAY", nil, 7)
  stud:SetTexture(ruby and T.STUD_RUBY or T.STUD)
  stud:SetSize(size, size)
  return stud
end

-- The theme's corner piece (Runestone's stud, Hearthwood's rivet, Slate's dot) at `size` (Runestone's 18 = the
-- piece's own size), or nil when the theme has none.
local function CornerPiece(parent, size, layer)
  local corner = T.THEME.corner
  if type(corner) ~= "table" or not corner.texture then
    return nil
  end
  local piece = parent:CreateTexture(nil, layer or "OVERLAY", nil, 7)
  piece:SetTexture(corner.texture)
  local own = math.max(4, math.floor((corner.size or 18) * size / 18 + 0.5))
  piece:SetSize(own, own)
  if corner.color then
    piece:SetVertexColor(corner.color[1], corner.color[2], corner.color[3], corner.color[4] or 1)
  end
  return piece
end

function T.Emblem(parent, size, layer)
  local emblem = parent:CreateTexture(nil, layer or "ARTWORK")
  emblem:SetTexture(T.EMBLEM)
  emblem:SetSize(size, size)
  return emblem
end

-- Inline texture for chat and tooltip text.
function T.TextIcon(path, size)
  return "|T" .. path .. ":" .. (size or 0) .. "|t"
end

-- Chat prefix: a stud and the addon's name in the theme's accent.
function T.Prefix(name)
  local gold = T.GOLD
  return T.TextIcon(T.STUD, 12) .. (" |cff%02x%02x%02x"):format(math.floor(gold[1] * 255 + 0.5),
    math.floor(gold[2] * 255 + 0.5), math.floor(gold[3] * 255 + 0.5)) .. name .. ":|r "
end

-- Turns `frame` into a panel of the theme (Runestone: stone background, double gold border, studs in the corners).
-- studSize 0 = no corner pieces. Returns the background (a rounded panel's middle piece).
function T.Stone(frame, studSize)
  local theme = T.THEME
  local panel = theme.panel
  local alpha = panel.alpha or 0.97
  local radius = Radius("window")
  local background
  if radius then
    local pieces = T.RoundFill(frame, frame, radius, panel.from, { layer = "BACKGROUND", sublevel = -8, alpha = alpha })
    background = pieces.middle
    frame.tylesserRound = pieces
    T.RoundLine(frame, frame, radius, theme.rings[1].color)
  else
    background = frame:CreateTexture(nil, "BACKGROUND", nil, -8)
    background:SetPoint("TOPLEFT", 1, -1)
    background:SetPoint("BOTTOMRIGHT", -1, 1)
    T.Gradient(background, "VERTICAL", panel.from, panel.to, alpha, alpha)
    if panel.tile then
      local tile = frame:CreateTexture(nil, "BACKGROUND", nil, -7)
      tile:SetAllPoints(background)
      tile:SetTexture(panel.tile, "REPEAT", "REPEAT")
      if tile.SetHorizTile then
        tile:SetHorizTile(true)
        tile:SetVertTile(true)
      end
      tile:SetAlpha(panel.tileAlpha or 1)
      frame.tylesserTile = tile
    end
    for _, ring in ipairs(theme.rings) do
      T.Outline(frame, ring.inset or 0, ring.color, ring.size or 1, "BORDER")
    end
    if studSize ~= 0 then
      local corners = { { "TOPLEFT", 1, -1 }, { "TOPRIGHT", -1, -1 }, { "BOTTOMLEFT", 1, 1 }, { "BOTTOMRIGHT", -1, 1 } }
      for _, corner in ipairs(corners) do
        local piece = CornerPiece(frame, studSize or 18)
        if piece then
          piece:SetPoint("CENTER", frame, corner[1], corner[2], corner[3])
        end
      end
    end
  end
  frame.tylesserBackground = background
  return background
end

-- A title band across the top of a panel, with the emblem and the title in the theme's heading font.
function T.TitleBar(frame, text, height)
  height = height or 28
  local bar = T.THEME.titlebar
  local band = CreateFrame("Frame", nil, frame)
  band:SetPoint("TOPLEFT", 5, -5)
  band:SetPoint("TOPRIGHT", -5, -5)
  band:SetHeight(height)
  local fill = band:CreateTexture(nil, "BACKGROUND")
  fill:SetAllPoints()
  T.Gradient(fill, "VERTICAL", bar.from, bar.to, bar.from[4] or 1, bar.to[4] or 1)
  local line = band:CreateTexture(nil, "BORDER")
  line:SetPoint("BOTTOMLEFT")
  line:SetPoint("BOTTOMRIGHT")
  line:SetHeight(bar.lineSize or 1)
  local lineColor = bar.line or T.GOLD_DEEP
  line:SetColorTexture(lineColor[1], lineColor[2], lineColor[3], 1)
  local emblem = T.Emblem(band, height - 4)
  emblem:SetPoint("LEFT", 6, 1)
  band.title = band:CreateFontString(nil, "OVERLAY")
  T.Font(band.title, 13, T.THEME.titleText)
  band.title:SetPoint("LEFT", emblem, "RIGHT", 8, 0)
  band.title:SetText(Caps(text, bar.upper))
  return band
end

-- A heading with lines running out to both sides: "◆ TEXT ◆" in Runestone (studs, capitals), the theme's corner
-- piece or nothing between text and lines in the others.
function T.Heading(parent, text, width)
  local heading = CreateFrame("Frame", nil, parent)
  heading:SetSize(width or 260, 16)
  heading.text = heading:CreateFontString(nil, "OVERLAY")
  T.Font(heading.text, 11)
  heading.text:SetPoint("CENTER")
  local left = CornerPiece(heading, 10, "ARTWORK")
  local right = CornerPiece(heading, 10, "ARTWORK")
  if left and right then
    left:SetPoint("RIGHT", heading.text, "LEFT", -5, 0)
    right:SetPoint("LEFT", heading.text, "RIGHT", 5, 0)
  else
    left, right = heading.text, heading.text
  end
  local lineLeft = heading:CreateTexture(nil, "BORDER")
  lineLeft:SetHeight(1)
  lineLeft:SetPoint("LEFT")
  lineLeft:SetPoint("RIGHT", left, "LEFT", -4, 0)
  T.Gradient(lineLeft, "HORIZONTAL", T.GOLD_DEEP, T.GOLD_DEEP, 0, 1)
  local lineRight = heading:CreateTexture(nil, "BORDER")
  lineRight:SetHeight(1)
  lineRight:SetPoint("LEFT", right, "RIGHT", 4, 0)
  lineRight:SetPoint("RIGHT")
  T.Gradient(lineRight, "HORIZONTAL", T.GOLD_DEEP, T.GOLD_DEEP, 1, 0)
  local upper = T.THEME.sectionCaps ~= false
  function heading:SetText(value)
    self.text:SetText(Caps(value or "", upper))
  end
  heading:SetText(text)
  return heading
end

-- A thin line between the groups of an options page (2026-11-28, the user's request: the sections of the settings
-- ran together): the theme's line colour in the middle, fading out to both ends. A frame `width` wide and `height`
-- high with the line across its middle, to anchor the next row under.
function T.Divider(parent, width, height)
  local divider = CreateFrame("Frame", nil, parent)
  divider:SetSize(width or 540, height or 13)
  local left = divider:CreateTexture(nil, "BORDER")
  left:SetHeight(1)
  left:SetPoint("LEFT", divider, "LEFT", 0, 0)
  left:SetPoint("RIGHT", divider, "CENTER", 0, 0)
  T.Gradient(left, "HORIZONTAL", T.GOLD_DEEP, T.GOLD_DEEP, 0, 0.7)
  local right = divider:CreateTexture(nil, "BORDER")
  right:SetHeight(1)
  right:SetPoint("LEFT", divider, "CENTER", 0, 0)
  right:SetPoint("RIGHT", divider, "RIGHT", 0, 0)
  T.Gradient(right, "HORIZONTAL", T.GOLD_DEEP, T.GOLD_DEEP, 0.7, 0)
  divider.left, divider.right = left, right
  return divider
end

local function ButtonState(button)
  local color = button:IsEnabled() and (button.textColor or button.tylesserText or T.GOLD) or T.GREY
  button.label:SetTextColor(color[1], color[2], color[3])
end

-- Draws the theme's button look on `button` (a Button of any kind: T.Button's, or a secure one of ours).
-- `primary` gives the bigger accent-framed button with the heading font.
local function ButtonLook(button, primary)
  local theme = T.THEME
  local look = primary and theme.primary or theme.button
  local radius = Radius("button")
  local glowBox
  if radius then
    local pieces = T.RoundFill(button, button, radius, look.from, { layer = "BACKGROUND" })
    T.RoundLine(button, button, radius, look.line or T.BRONZE)
    glowBox = pieces
  else
    local fill = button:CreateTexture(nil, "BACKGROUND")
    fill:SetPoint("TOPLEFT", 1, -1)
    fill:SetPoint("BOTTOMRIGHT", -1, 1)
    T.Gradient(fill, "VERTICAL", look.from, look.to, look.from[4] or 1, look.to[4] or 1)
    T.Outline(button, 0, look.line or T.BRONZE, look.lineSize or 1)
    if look.inner then
      T.Outline(button, 2, look.inner, 1)
    end
    if theme.button.shine then
      local shine = button:CreateTexture(nil, "BORDER", nil, 1)
      shine:SetPoint("TOPLEFT", primary and 3 or 1, primary and -3 or -1)
      shine:SetPoint("TOPRIGHT", primary and -3 or -1, primary and -3 or -1)
      shine:SetHeight(1)
      shine:SetColorTexture(1, 0.95, 0.75, 0.22)
    end
    glowBox = fill
  end
  local hover = theme.button.hover or Alpha(T.GOLD, 0.14)
  if radius then
    T.RoundFill(button, button, radius, hover, { layer = "HIGHLIGHT" })
  else
    local glow = button:CreateTexture(nil, "HIGHLIGHT")
    glow:SetAllPoints(glowBox)
    glow:SetColorTexture(hover[1], hover[2], hover[3], hover[4] or 0.14)
  end
  button.tylesserText = look.text or theme.button.text or T.GOLD
end
T.ButtonLook = ButtonLook

-- A button of the theme. `primary` gives the bigger accent-framed button with the heading font.
function T.Button(parent, width, height, text, primary)
  local button = CreateFrame("Button", nil, parent)
  button:SetSize(width, height)
  ButtonLook(button, primary)
  button.label = button:CreateFontString(nil, "OVERLAY")
  if primary then
    T.Font(button.label, 11)
  else
    button.label:SetFontObject("GameFontNormalSmall")
  end
  button.label:SetPoint("LEFT", 4, 0)
  button.label:SetPoint("RIGHT", -4, 0)
  button.label:SetWordWrap(false)
  button:SetFontString(button.label)
  button:SetPushedTextOffset(1, -1)
  button:HookScript("OnEnable", ButtonState)
  button:HookScript("OnDisable", ButtonState)
  if text then
    button:SetText(primary and Caps(text, T.THEME.titlebar.upper) or text)
  end
  ButtonState(button)
  return button
end

-- Small square close button with an X.
function T.CloseButton(parent)
  local button = T.Button(parent, 20, 20, "X")
  return button
end

-- Check box of the theme (Runestone: a bronze frame and a gold tick). The label is `check.Text` (also `check.label`).
function T.Check(parent, label, fontObject)
  local field = T.THEME.field
  local check = CreateFrame("CheckButton", nil, parent)
  check:SetSize(22, 22)
  local box = check:CreateTexture(nil, "BACKGROUND")
  box:SetPoint("TOPLEFT", 4, -4)
  box:SetPoint("BOTTOMRIGHT", -4, 4)
  box:SetColorTexture(field.fill[1], field.fill[2], field.fill[3], 1)
  T.Outline(check, 3, field.line, field.checkLine or 1)
  local glow = check:CreateTexture(nil, "HIGHLIGHT")
  glow:SetAllPoints(box)
  glow:SetColorTexture(T.GOLD[1], T.GOLD[2], T.GOLD[3], 0.2)
  check:SetCheckedTexture("Interface\\Buttons\\UI-CheckBox-Check")
  local tick = check:GetCheckedTexture()
  if tick then
    tick:ClearAllPoints()
    tick:SetPoint("CENTER", 1, 0)
    tick:SetSize(22, 22)
  end
  check:SetDisabledCheckedTexture("Interface\\Buttons\\UI-CheckBox-Check-Disabled")
  local text = check:CreateFontString(nil, "OVERLAY", fontObject or "GameFontHighlight")
  text:SetPoint("LEFT", check, "RIGHT", 4, 0)
  text:SetJustifyH("LEFT")
  check.Text, check.label = text, text
  check:SetHitRectInsets(0, -200, 0, 0)
  if label then
    text:SetText(label)
  end
  return check
end

-- Restyles an edit box made from InputBoxTemplate or SearchBoxTemplate: hides the template's frame
-- and draws a dark field with the theme's line instead.
function T.EditBox(box)
  local look = T.THEME.field
  local name = box:GetName()
  for _, key in ipairs({ "Left", "Middle", "Mid", "Right" }) do
    local region = box[key] or (name and _G[name .. key])
    if type(region) == "table" and region.Hide then
      region:Hide()
    end
  end
  local field = CreateFrame("Frame", nil, box)
  field:SetPoint("TOPLEFT", -5, 2)
  field:SetPoint("BOTTOMRIGHT", 2, -2)
  field:SetFrameLevel(math.max(box:GetFrameLevel() - 1, 0))
  local fill = field:CreateTexture(nil, "BACKGROUND")
  fill:SetPoint("TOPLEFT", 1, -1)
  fill:SetPoint("BOTTOMRIGHT", -1, 1)
  fill:SetColorTexture(look.fill[1], look.fill[2], look.fill[3], 0.95)
  T.Outline(field, 0, look.line, 1)
  return field
end

-- Feedback ---------------------------------------------------------------------------------------
-- The game can't open a browser, so links are shown in a small window, selected and ready to copy.

T.FEEDBACK_URL = "https://tylesser.com/feedback/#" .. addonName:lower()
T.SITE_URL = "https://tylesser.com/"

local linkWindow

local function CreateLinkWindow()
  local window = CreateFrame("Frame", nil, UIParent)
  window:SetSize(400, 132)
  window:SetPoint("CENTER", 0, 140)
  window:SetFrameStrata("DIALOG")
  window:SetToplevel(true)
  window:EnableMouse(true)
  window:SetMovable(true)
  window:RegisterForDrag("LeftButton")
  window:SetScript("OnDragStart", window.StartMoving)
  window:SetScript("OnDragStop", window.StopMovingOrSizing)
  window:SetClampedToScreen(true)
  T.Stone(window, 14)
  window.band = T.TitleBar(window, "Tylesser", 26)

  local close = T.CloseButton(window)
  close:SetPoint("RIGHT", window.band, "RIGHT", -4, 0)
  close:SetScript("OnClick", function()
    window:Hide()
  end)

  window.text = window:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  window.text:SetPoint("TOPLEFT", window.band, "BOTTOMLEFT", 10, -10)
  window.text:SetPoint("RIGHT", window, "RIGHT", -16, 0)
  window.text:SetJustifyH("LEFT")
  window.text:SetTextColor(T.PARCHMENT[1], T.PARCHMENT[2], T.PARCHMENT[3])

  local box = CreateFrame("EditBox", nil, window, "InputBoxTemplate")
  box:SetSize(360, 20)
  box:SetPoint("TOP", window.text, "BOTTOM", 0, -10)
  box:SetPoint("LEFT", window, "LEFT", 22, 0)
  box:SetAutoFocus(false)
  T.EditBox(box)
  -- read only: any typing puts the link back
  box:SetScript("OnTextChanged", function(self, userInput)
    if userInput and self:GetText() ~= window.url then
      self:SetText(window.url)
      self:HighlightText()
    end
  end)
  box:SetScript("OnEditFocusGained", function(self)
    self:HighlightText()
  end)
  box:SetScript("OnEscapePressed", function()
    window:Hide()
  end)
  box:SetScript("OnEnterPressed", function()
    window:Hide()
  end)
  window.box = box

  local hint = window:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
  hint:SetPoint("TOP", box, "BOTTOM", 0, -8)
  hint:SetText(L["Press Ctrl+C to copy, then paste it into your browser."])
  window:Hide()
  T.Gamepad(window, "popup")
  return window
end

-- Shows a link to copy, with a line of text above it.
function T.ShowLink(url, text)
  linkWindow = linkWindow or CreateLinkWindow()
  linkWindow.url = url
  linkWindow.text:SetText(text or "")
  -- grow with the text: one line of text gives the original 132
  linkWindow:SetHeight(118 + math.max(linkWindow.text:GetStringHeight() or 14, 14))
  linkWindow:Show()
  linkWindow.box:SetText(url)
  linkWindow.box:SetFocus()
  linkWindow.box:HighlightText()
end

-- Opens the feedback link: bug reports and ideas go to tylesser.com/feedback.
function T.ShowFeedback()
  T.ShowLink(T.FEEDBACK_URL, L["Found a bug or have an idea? Tell us on the Tylesser feedback page."] .. "\n"
    .. L["More Tylesser addons are on tylesser.com."])
end

-- Opens the link to all Tylesser addons.
function T.ShowMoreAddons()
  T.ShowLink(T.SITE_URL, L["All Tylesser addons, with their features and changelogs, are on tylesser.com."])
end

-- Addon compartment ------------------------------------------------------------------------------
-- The addon menu button by the minimap (Retail and WoW Forever). Registered at run time, so no global
-- functions are needed; clients without the menu are skipped.
-- info: text, onClick (function), tooltip (list of lines, optional), icon (optional, defaults to Media/Icon).
function T.AddCompartment(info)
  local frame = AddonCompartmentFrame
  if not (frame and frame.RegisterAddon) then
    return false
  end
  frame:RegisterAddon({
    text = info.text,
    icon = info.icon or (MEDIA .. "Icon"),
    notCheckable = true,
    registerForAnyClick = true,
    func = function()
      info.onClick()
    end,
    funcOnEnter = function(button)
      GameTooltip:SetOwner(button, "ANCHOR_LEFT")
      GameTooltip:SetText(info.text, T.GOLD[1], T.GOLD[2], T.GOLD[3])
      for _, line in ipairs(info.tooltip or {}) do
        GameTooltip:AddLine(line, 1, 1, 1, true)
      end
      GameTooltip:Show()
    end,
    funcOnLeave = function()
      GameTooltip:Hide()
    end,
  })
  return true
end

local function Version()
  local getMetadata = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
  local version = getMetadata and getMetadata(addonName, "Version")
  if version and not version:find("^@") then
    return version:gsub("^v", "")
  end
end

-- Header for an options page (Esc > Options > AddOns): the whole page becomes a runestone panel, with the
-- emblem medallion, the addon's name and a short line under it. Content starts at T.OPTIONS_TOP.
T.OPTIONS_TOP = -124
function T.OptionsPage(panel, name, subtitle, noVersion)
  T.Stone(panel)
  local emblem = T.Emblem(panel, 44)
  emblem:SetPoint("TOP", 0, -10)
  local title = panel:CreateFontString(nil, "OVERLAY")
  T.Font(title, 18)
  title:SetPoint("TOP", emblem, "BOTTOM", 0, -4)
  title:SetText(Caps(name, T.THEME.sectionCaps ~= false))
  local tagline = panel:CreateFontString(nil, "OVERLAY")
  T.Font(tagline, 9, T.MUTED)
  tagline:SetPoint("TOP", title, "BOTTOM", 0, -4)
  local version = not noVersion and Version()
  tagline:SetText(version and ("TYLESSER  ·  V" .. version) or "TYLESSER")
  for _, side in ipairs({ -1, 1 }) do
    local line = panel:CreateTexture(nil, "BORDER")
    line:SetSize(60, 1)
    line:SetColorTexture(T.BRONZE[1], T.BRONZE[2], T.BRONZE[3], 1)
    if side < 0 then
      line:SetPoint("RIGHT", tagline, "LEFT", -8, 0)
    else
      line:SetPoint("LEFT", tagline, "RIGHT", 8, 0)
    end
  end
  local feedback = T.Button(panel, 92, 22, L["Feedback"])
  feedback:SetPoint("TOPRIGHT", -16, -16)
  feedback:SetScript("OnClick", T.ShowFeedback)
  panel.feedbackButton = feedback

  local more = T.Button(panel, 92, 22, L["More addons"])
  more:SetPoint("TOPRIGHT", feedback, "BOTTOMRIGHT", 0, -6)
  more:SetScript("OnClick", T.ShowMoreAddons)
  panel.moreAddonsButton = more

  local text = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  text:SetPoint("TOP", tagline, "BOTTOM", 0, -8)
  text:SetPoint("LEFT", 24, 0)
  text:SetPoint("RIGHT", -24, 0)
  text:SetJustifyH("CENTER")
  text:SetTextColor(T.PARCHMENT[1], T.PARCHMENT[2], T.PARCHMENT[3])
  text:SetText(subtitle or "")
  return text
end

-- Tylesser's settings window (2026-11-28, the user's requests: one Tylesser entry in Options > AddOns, then "open
-- Tylesser addons settings on its separate window so you can fit everything"). Every Tylesser addon's options page is
-- shown in one window of ours, `TylesserSettingsWindow`: the installed addons listed on the left (an addon's own
-- sub-pages indented under it), the picked page on the right, with room the game's settings canvas didn't have.
-- Options > AddOns has only a "Tylesser" entry; its page opens that window, and Codex's (T.RegisterLauncher: Codex has a
-- window of its own). The addons share one table, the global `TylesserSettings` (pages, launchers, window, the game's
-- category), made by the first Tylesser addon that registers: the one global this file writes.
--   T.RegisterOptions(panel, title, parent) -> page   (title "Tylesser - <Name>" is listed as "<Name>"; parent = a page)
--   T.OpenOptions(page)                                  (nil = the first page)
--   T.RegisterLauncher(label, open)                      (a button on the game's Tylesser page and under the list)
-- Resizable (2026-11-30, the user's "make Tylesser settings page resizable"): the grip in the bottom right corner;
-- never smaller than WIN_W x MIN_H (the pages are laid out for that width), the size kept for the session. Each
-- addon shows its icon (its .toc's IconTexture, the user's wish the same day): since 2026-12-05 as a square tile (see
-- FillList), its sub-pages folded under a +/- in the tile's corner.
local WIN_W, WIN_H, LIST_W = 1100, 760, 140
local MIN_H = 600

local function Registry()
  local registry = _G.TylesserSettings
  if type(registry) ~= "table" then
    registry = { pages = {}, launchers = {} }
    _G.TylesserSettings = registry
  end
  return registry
end

local function ShortName(title)
  return type(title) == "string" and title:match("^Tylesser %- (.+)$") or title
end

-- The pages in list order: addons by name, each followed by its sub-pages in the order they came.
local function Ordered()
  local registry, list = Registry(), {}
  local tops = {}
  for _, page in ipairs(registry.pages) do
    if not page.parent then
      tops[#tops + 1] = page
    end
  end
  table.sort(tops, function(x, y)
    return tostring(x.name):lower() < tostring(y.name):lower()
  end)
  for _, top in ipairs(tops) do
    list[#list + 1] = top
    for _, page in ipairs(registry.pages) do
      if page.parent == top then
        list[#list + 1] = page
      end
    end
  end
  return list
end

local FillList

local function SelectPage(window, page)
  for _, other in ipairs(Registry().pages) do
    if other ~= page and other.panel then
      other.panel:Hide()
    end
  end
  window.current = page
  -- a sub-page opened from anywhere shows its addon's sub-pages
  local registry = Registry()
  registry.unfolded = registry.unfolded or {}
  if page and page.parent and not registry.unfolded[page.parent] then
    registry.unfolded[page.parent] = true
    FillList(window)
  end
  for _, button in ipairs(window.buttons) do
    local on = button.page == page
    button.mark:SetShown(on)
    if button.label and button.label.SetTextColor then
      local color = on and T.GOLD or T.PARCHMENT
      button.label:SetTextColor(color[1], color[2], color[3])
    end
  end
  if page and page.panel then
    local panel = page.panel
    panel:SetParent(window.content)
    panel:ClearAllPoints()
    panel:SetAllPoints(window.content)
    panel:Show()
  end
end

-- The list on the left (again on each show: an addon may have registered since). One column (2026-12-10, the user's
-- screenshot: "lets make list on left vertical with one column"; before that square icon tiles three to a row,
-- 2026-12-05): each addon is a row of the 140 px list with its icon and its name without "Tylesser - " (the full
-- name in the tooltip; an addon without an icon shows its name's first letters in the icon's place); an addon with
-- sub-pages has a small +/- at its row's right end that shows them as named rows right under it. Folded by default,
-- kept for the session (`registry.unfolded`); opening a sub-page unfolds its addon. `window.buttons` lists the shown
-- rows in order.
local ROW_H, ICON, ROW_GAP, SUB_H = 30, 22, 4, 22

local function TileTooltip(self)
  if GameTooltip and self.page then
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:AddLine(self.page.name)
    if self.subs and #self.subs > 0 then
      local names = {}
      for _, sub in ipairs(self.subs) do
        names[#names + 1] = sub.name
      end
      GameTooltip:AddLine(table.concat(names, ", "), 1, 1, 1, true)
    end
    GameTooltip:Show()
  end
end

local function HideTooltip()
  if GameTooltip then
    GameTooltip:Hide()
  end
end

local function PageButton(window, page)
  window.pageButtons = window.pageButtons or {}
  local button = window.pageButtons[page]
  if button then
    return button
  end
  button = T.Button(window, ROW_H, ROW_H, "")
  button.mark = button:CreateTexture(nil, "OVERLAY")
  button.mark:SetColorTexture(T.GOLD[1], T.GOLD[2], T.GOLD[3], 1)
  button.icon = button:CreateTexture(nil, "ARTWORK")
  button.icon:SetTexCoord(0.06, 0.94, 0.06, 0.94)
  button.label:SetJustifyH("LEFT")
  button:SetScript("OnClick", function(self)
    SelectPage(window, self.page)
  end)
  button:SetScript("OnEnter", function(self)
    if self.iconOnly then
      TileTooltip(self)
    end
  end)
  button:SetScript("OnLeave", HideTooltip)
  button.page = page
  window.pageButtons[page] = button
  return button
end

-- The +/- in an addon tile's corner (only for addons with sub-pages).
local function FoldButton(window, tile)
  if tile.fold then
    return tile.fold
  end
  local fold = CreateFrame("Button", nil, tile)
  fold:SetSize(14, 14)
  fold:SetPoint("BOTTOMRIGHT", tile, "BOTTOMRIGHT", 3, -3)
  fold:SetFrameLevel(tile:GetFrameLevel() + 5)
  fold:SetNormalTexture("Interface/Buttons/UI-PlusButton-Up")
  fold:SetPushedTexture("Interface/Buttons/UI-PlusButton-Down")
  fold:SetHighlightTexture("Interface/Buttons/UI-PlusButton-Hilight", "ADD")
  fold:SetScript("OnClick", function()
    local registry = Registry()
    registry.unfolded = registry.unfolded or {}
    registry.unfolded[tile.page] = not registry.unfolded[tile.page] or nil
    FillList(window)
    SelectPage(window, window.current)
  end)
  fold:SetScript("OnEnter", function(self)
    TileTooltip(tile)
  end)
  fold:SetScript("OnLeave", HideTooltip)
  tile.fold = fold
  return fold
end

-- "Tylesser - Trade Crier" -> "Trade Crier"
local function ShortName(name)
  return (tostring(name or "?"):gsub("^Tylesser %- ", ""))
end

FillList = function(window)
  local registry = Registry()
  registry.unfolded = registry.unfolded or {}
  local pages = Ordered()
  local tops, subsOf = {}, {}
  for _, page in ipairs(pages) do
    if page.parent then
      subsOf[page.parent] = subsOf[page.parent] or {}
      table.insert(subsOf[page.parent], page)
    else
      tops[#tops + 1] = page
    end
  end
  for _, button in pairs(window.pageButtons or {}) do
    button:Hide()
  end
  window.buttons = {}
  local x0, y = 12, -48
  for _, top in ipairs(tops) do
    local tile = PageButton(window, top)
    tile.iconOnly = true -- (the tooltip names it in full and lists its sub-pages)
    tile.subs = subsOf[top]
    tile:SetSize(LIST_W - 20, ROW_H)
    tile:ClearAllPoints()
    tile:SetPoint("TOPLEFT", window, "TOPLEFT", x0, y)
    tile:SetText(ShortName(top.name))
    tile.icon:ClearAllPoints()
    tile.icon:SetPoint("LEFT", 4, 0)
    tile.icon:SetSize(ICON, ICON)
    tile.icon:SetShown(top.icon ~= nil)
    if top.icon then
      tile.icon:SetTexture(top.icon)
    end
    tile.label:ClearAllPoints()
    tile.label:SetPoint("LEFT", 4 + ICON + 6, 0)
    tile.label:SetPoint("RIGHT", tile.subs and -18 or -4, 0)
    tile.label:SetJustifyH("LEFT")
    tile.label:SetWordWrap(true) -- (a long name takes two lines: "Commerce Authority")
    tile.label:SetMaxLines(2)
    tile.mark:ClearAllPoints()
    tile.mark:SetPoint("TOPLEFT", 2, -3)
    tile.mark:SetPoint("BOTTOMLEFT", 2, 3)
    tile.mark:SetWidth(3)
    tile:Show()
    window.buttons[#window.buttons + 1] = tile
    local unfolded = tile.subs and registry.unfolded[top]
    if tile.subs then
      local fold = FoldButton(window, tile)
      fold:ClearAllPoints()
      fold:SetPoint("RIGHT", tile, "RIGHT", -3, 0)
      fold:SetNormalTexture(unfolded and "Interface/Buttons/UI-MinusButton-Up" or "Interface/Buttons/UI-PlusButton-Up")
      fold:SetPushedTexture(unfolded and "Interface/Buttons/UI-MinusButton-Down" or "Interface/Buttons/UI-PlusButton-Down")
      fold:Show()
    elseif tile.fold then
      tile.fold:Hide()
    end
    y = y - ROW_H - ROW_GAP
    if unfolded then
      -- its sub-pages, named, right under its row
      for _, sub in ipairs(tile.subs) do
        local row = PageButton(window, sub)
        row.iconOnly = false
        row:SetSize(LIST_W - 28, SUB_H)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", window, "TOPLEFT", x0 + 8, y)
        row:SetText(sub.name)
        row.icon:Hide()
        row.label:ClearAllPoints()
        row.label:SetPoint("LEFT", 12, 0)
        row.label:SetPoint("RIGHT", -6, 0)
        row.label:SetWordWrap(false)
        row.mark:ClearAllPoints()
        row.mark:SetPoint("TOPLEFT", 2, -3)
        row.mark:SetPoint("BOTTOMLEFT", 2, 3)
        row.mark:SetWidth(3)
        row:Show()
        window.buttons[#window.buttons + 1] = row
        y = y - SUB_H - 4
      end
      y = y - 2
    end
  end
  local launchers = Registry().launchers
  for index, launcher in ipairs(launchers) do
    local button = window.launchers[index]
    if not button then
      button = T.Button(window, LIST_W - 20, 26, "")
      window.launchers[index] = button
    end
    button:ClearAllPoints()
    button:SetPoint("BOTTOMLEFT", window, "BOTTOMLEFT", 12, 16 + (#launchers - index) * 30)
    button:SetText(launcher.label)
    button:SetScript("OnClick", function()
      pcall(launcher.open)
    end)
    button:Show()
  end
  return pages
end

local function Window()
  local registry = Registry()
  if registry.window then
    return registry.window
  end
  local window = CreateFrame("Frame", "TylesserSettingsWindow", UIParent)
  window:SetSize(WIN_W, WIN_H)
  window:SetPoint("CENTER")
  -- the game's settings window's strata, raised over it when opened (T.OpenOptions): the pages' own pop-ups (art
  -- gallery, pickers, the conditions window, feedback: DIALOG) stay above it (2026-11-28, the user's screenshot)
  window:SetFrameStrata("HIGH")
  window:SetToplevel(true)
  window:SetClampedToScreen(true)
  window:SetMovable(true)
  window:EnableMouse(true)
  window:RegisterForDrag("LeftButton")
  window:SetScript("OnDragStart", window.StartMoving)
  window:SetScript("OnDragStop", window.StopMovingOrSizing)
  T.Stone(window)
  T.TitleBar(window, "Tylesser")
  local close = T.CloseButton(window)
  close:SetPoint("TOPRIGHT", -10, -9)
  close:SetScript("OnClick", function()
    window:Hide()
  end)
  -- the theme of every Tylesser addon (2026-12-09): the picker opens under this button
  local themeButton = T.Button(window, 150, 20, "")
  themeButton:SetPoint("RIGHT", close, "LEFT", -8, 0)
  function themeButton:Refresh()
    local id = registry.theme and registry.theme.id or T.THEME.id
    local theme = T.ThemeByID(id)
    self:SetText(L["Theme: %s"]:format(theme and theme.name or id))
  end
  themeButton:SetScript("OnClick", function(self)
    T.ShowThemePicker(self)
  end)
  themeButton:SetScript("OnShow", themeButton.Refresh)
  themeButton:Refresh()
  window.themeButton = themeButton
  if UISpecialFrames then
    table.insert(UISpecialFrames, "TylesserSettingsWindow") -- Esc closes it
  end
  local line = window:CreateTexture(nil, "BORDER")
  line:SetWidth(1)
  line:SetPoint("TOPLEFT", window, "TOPLEFT", LIST_W + 4, -44)
  line:SetPoint("BOTTOMLEFT", window, "BOTTOMLEFT", LIST_W + 4, 14)
  line:SetColorTexture(T.BRONZE[1], T.BRONZE[2], T.BRONZE[3], 0.8)
  window.content = CreateFrame("Frame", nil, window)
  window.content:SetPoint("TOPLEFT", window, "TOPLEFT", LIST_W + 12, -40)
  window.content:SetPoint("BOTTOMRIGHT", window, "BOTTOMRIGHT", -10, 10)
  window.buttons, window.launchers = {}, {}
  window:SetResizable(true)
  local grip = CreateFrame("Button", nil, window)
  grip:SetSize(16, 16)
  grip:SetPoint("BOTTOMRIGHT", -6, 6)
  grip:SetFrameLevel(window:GetFrameLevel() + 20)
  grip:SetNormalTexture("Interface/ChatFrame/UI-ChatIM-SizeGrabber-Up")
  grip:SetPushedTexture("Interface/ChatFrame/UI-ChatIM-SizeGrabber-Down")
  grip:SetHighlightTexture("Interface/ChatFrame/UI-ChatIM-SizeGrabber-Highlight")
  grip:SetScript("OnMouseDown", function(_, button)
    if button ~= "LeftButton" then
      return
    end
    -- the top left corner stays where it is while the bottom right one follows the mouse
    local left, top = window:GetLeft(), window:GetTop()
    if left and top then
      window:ClearAllPoints()
      window:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left, top)
    end
    window:StartSizing("BOTTOMRIGHT")
  end)
  grip:SetScript("OnMouseUp", function()
    window:StopMovingOrSizing()
    registry.size = { window:GetWidth(), window:GetHeight() }
  end)
  window.grip = grip
  window:SetScript("OnShow", function(self)
    -- smaller screens: the whole window scaled down to fit (at its first size)
    local width, height = UIParent:GetWidth() or WIN_W, UIParent:GetHeight() or WIN_H
    local scale = math.min(1, (width - 20) / WIN_W, (height - 20) / WIN_H)
    self:SetScale(scale)
    -- as large as the screen at most
    local maxW, maxH = math.max(WIN_W, (width - 20) / scale), math.max(MIN_H, (height - 20) / scale)
    if self.SetResizeBounds then
      self:SetResizeBounds(WIN_W, math.min(MIN_H, WIN_H), maxW, maxH)
    elseif self.SetMinResize then
      self:SetMinResize(WIN_W, math.min(MIN_H, WIN_H))
      if self.SetMaxResize then
        self:SetMaxResize(maxW, maxH)
      end
    end
    local size = registry.size
    if size then
      self:SetSize(math.min(math.max(size[1], WIN_W), maxW), math.min(math.max(size[2], MIN_H), maxH))
    end
    local pages = FillList(self)
    SelectPage(self, self.wanted or self.current or pages[1])
    self.wanted = nil
  end)
  window:Hide()
  T.Gamepad(window) -- gamepad mode: the cursor moves in it (below)
  registry.window = window
  return window
end

-- Options > AddOns: the one Tylesser entry, a page with buttons for the window and the launchers.
local function GamePage()
  local registry = Registry()
  if registry.category or not (Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory) then
    return
  end
  local page = CreateFrame("Frame")
  page.name = "Tylesser"
  local text = T.OptionsPage(page, "Tylesser",
    L["Tylesser addons have a settings window of their own, with room for everything."], true)
  page.buttons = {}
  page:SetScript("OnShow", function(self)
    local entries = {}
    if #registry.pages > 0 then
      entries[1] = { label = L["Open Tylesser settings"], open = function() T.OpenOptions() end }
    end
    for _, launcher in ipairs(registry.launchers) do
      entries[#entries + 1] = launcher
    end
    for index, entry in ipairs(entries) do
      local button = self.buttons[index]
      if not button then
        button = T.Button(self, 240, 26, "", index == 1)
        button:SetPoint("TOP", text, "BOTTOM", 0, -18 - (index - 1) * 34)
        self.buttons[index] = button
      end
      button:SetText(entry.label)
      button:SetScript("OnClick", function()
        pcall(entry.open)
      end)
      button:Show()
    end
    for index = #entries + 1, #self.buttons do
      self.buttons[index]:Hide()
    end
  end)
  local ok, category = pcall(Settings.RegisterCanvasLayoutCategory, page, "Tylesser")
  if ok and category then
    Settings.RegisterAddOnCategory(category)
    registry.category = category
  end
end

-- An addon's icon from its .toc (## IconTexture), or nil.
local function AddonIcon(name)
  local get = (C_AddOns and C_AddOns.GetAddOnMetadata) or _G.GetAddOnMetadata
  if type(get) ~= "function" then
    return nil
  end
  local ok, icon = pcall(get, name, "IconTexture")
  return ok and type(icon) == "string" and icon ~= "" and icon or nil
end

function T.RegisterOptions(panel, title, parent)
  local registry = Registry()
  local page = { panel = panel, name = ShortName(title), parent = parent, icon = not parent and AddonIcon(addonName) or nil }
  registry.pages[#registry.pages + 1] = page
  panel:Hide()
  pcall(GamePage)
  return page
end

function T.RegisterLauncher(label, open)
  local registry = Registry()
  registry.launchers[#registry.launchers + 1] = { label = label, open = open }
  pcall(GamePage)
end

function T.OpenOptions(page)
  local window = Window()
  if window:IsShown() then
    window.current = nil
    FillList(window)
    SelectPage(window, page or Ordered()[1])
  else
    window.wanted = page
    window:Show()
  end
  window:Raise()
end

-- The theme choice (see "Themes" at the top). registry.theme = { id, time } is the newest choice seen this session;
-- registry.themeShown the theme this session's windows were made in (a different choice shows after a reload).
local function SavedTheme(registry)
  local saved = _G.TylesserTheme
  if type(saved) == "table" and type(saved.id) == "string" and T.ThemeByID(saved.id) then
    local when = tonumber(saved.time) or 0
    if not registry.theme or when > (registry.theme.time or 0) then
      registry.theme = { id = saved.id, time = when }
    end
  end
  if registry.theme then
    _G.TylesserTheme = { id = registry.theme.id, time = registry.theme.time } -- every addon saves the newest
  end
end

local function ApplyChosen()
  local registry = Registry()
  if T.themeFromHost then
    return
  end
  local theme = registry.theme and T.ThemeByID(registry.theme.id) or T.THEMES[1]
  if T.THEME.id ~= theme.id then
    T.ApplyTheme(theme)
  end
  registry.themeShown = registry.themeShown or theme.id
end

-- Records a theme choice: Codex calls it with its own theme at load (keep = true: no change when it is already the
-- choice) and when the player picks one there.
function T.NoteTheme(id, keep)
  if type(id) ~= "string" then
    return
  end
  local registry = Registry()
  if keep and registry.theme and registry.theme.id == id then
    _G.TylesserTheme = { id = id, time = registry.theme.time }
    return
  end
  registry.theme = { id = id, time = time and time() or 0 }
  _G.TylesserTheme = { id = id, time = registry.theme.time }
  if keep then
    registry.themeShown = registry.themeShown or id
  end
  if registry.window and registry.window.themeButton then
    registry.window.themeButton:Refresh()
  end
end

-- A pick in the theme picker: every Tylesser addon, and Codex when it is installed.
function T.SetTheme(id)
  if not T.ThemeByID(id) then
    return
  end
  T.NoteTheme(id)
  local codex = _G.TylesserCodex
  if type(codex) == "table" and type(codex.SetTheme) == "function" then
    pcall(codex.SetTheme, id)
  end
end

local themeEvents = CreateFrame("Frame")
themeEvents:RegisterEvent("ADDON_LOADED")
themeEvents:RegisterEvent("PLAYER_LOGIN")
themeEvents:SetScript("OnEvent", function(self, event, name)
  if event == "ADDON_LOADED" then
    if name == addonName then
      SavedTheme(Registry())
      ApplyChosen()
    end
    return
  end
  -- every addon has loaded by now: an addon that loaded before a newer copy of the choice catches up
  SavedTheme(Registry())
  ApplyChosen()
  self:UnregisterAllEvents()
end)

-- The theme picker (the "Theme" button in the settings window's title bar): one row per theme, a note that it shows
-- after a reload, and Reload now. ReloadUI is protected on Forever, so Reload now is a secure /reload macro button of
-- ours laid over the visible one (as Codex's reload banner): on UIParent, placed and shown only out of combat.
local function ReloadOverlay(registry, button)
  if registry.reloadOverlay or (InCombatLockdown and InCombatLockdown()) then
    return registry.reloadOverlay
  end
  local ok, overlay = pcall(CreateFrame, "Button", nil, UIParent, "SecureActionButtonTemplate")
  if not ok or not overlay then
    return nil
  end
  overlay:SetAttribute("type", "macro")
  overlay:SetAttribute("macrotext", "/stopmacro [combat]\n/reload")
  overlay:RegisterForClicks("AnyUp", "AnyDown")
  overlay:SetFrameStrata("DIALOG")
  overlay:Hide()
  overlay:RegisterEvent("PLAYER_REGEN_DISABLED")
  overlay:SetScript("OnEvent", function(self)
    self:Hide()
  end)
  registry.reloadOverlay = overlay
  return overlay
end

local function PlaceOverlay(registry, picker)
  local overlay = ReloadOverlay(registry, picker.reload)
  if not overlay or (InCombatLockdown and InCombatLockdown()) then
    return
  end
  overlay:ClearAllPoints()
  overlay:SetAllPoints(picker.reload)
  overlay:SetFrameLevel(picker:GetFrameLevel() + 20)
  overlay:SetShown(picker:IsShown())
end

local function ThemeRow(picker, index)
  local row = CreateFrame("Button", nil, picker)
  row:SetSize(350, 36)
  row:SetPoint("TOPLEFT", 15, -40 - (index - 1) * 38)
  local hover = row:CreateTexture(nil, "HIGHLIGHT")
  hover:SetAllPoints()
  hover:SetColorTexture(T.GOLD[1], T.GOLD[2], T.GOLD[3], 0.1)
  row.mark = row:CreateTexture(nil, "ARTWORK")
  row.mark:SetPoint("TOPLEFT", 0, -2)
  row.mark:SetPoint("BOTTOMLEFT", 0, 2)
  row.mark:SetWidth(3)
  row.mark:SetColorTexture(T.GOLD[1], T.GOLD[2], T.GOLD[3], 1)
  row.swatch = row:CreateTexture(nil, "ARTWORK")
  row.swatch:SetSize(14, 14)
  row.swatch:SetPoint("LEFT", 10, 0)
  row.name = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  row.name:SetPoint("TOPLEFT", 32, -3)
  row.name:SetTextColor(T.PARCHMENT[1], T.PARCHMENT[2], T.PARCHMENT[3])
  row.desc = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  row.desc:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -2)
  row.desc:SetPoint("RIGHT", -4, 0)
  row.desc:SetJustifyH("LEFT")
  row.desc:SetWordWrap(false)
  row.desc:SetTextColor(T.MUTED[1], T.MUTED[2], T.MUTED[3])
  return row
end

local function ThemePicker()
  local registry = Registry()
  if registry.themePicker then
    return registry.themePicker
  end
  local picker = CreateFrame("Frame", "TylesserThemePicker", UIParent)
  picker:SetSize(380, 40 + #T.THEMES * 38 + 84)
  picker:SetFrameStrata("DIALOG")
  picker:SetToplevel(true)
  picker:SetClampedToScreen(true)
  picker:EnableMouse(true)
  T.Stone(picker, 14)
  local title = picker:CreateFontString(nil, "OVERLAY")
  T.Font(title, 13, T.THEME.titleText)
  title:SetPoint("TOPLEFT", 16, -14)
  title:SetText(Caps(L["Theme"], T.THEME.titlebar.upper))
  local close = T.CloseButton(picker)
  close:SetPoint("TOPRIGHT", -10, -9)
  close:SetScript("OnClick", function()
    picker:Hide()
  end)
  picker.rows = {}
  for index, theme in ipairs(T.THEMES) do
    local row = ThemeRow(picker, index)
    row.theme = theme
    row.swatch:SetColorTexture(theme.swatch[1], theme.swatch[2], theme.swatch[3], 1)
    row.name:SetText(theme.name)
    row.desc:SetText(type(theme.desc) == "function" and theme.desc() or "")
    row:SetScript("OnClick", function(self)
      T.SetTheme(self.theme.id)
      picker:Refresh()
    end)
    picker.rows[index] = row
  end
  picker.note = picker:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  picker.note:SetPoint("TOPLEFT", 16, -40 - #T.THEMES * 38 - 10)
  picker.note:SetPoint("RIGHT", -16, 0)
  picker.note:SetJustifyH("LEFT")
  picker.note:SetTextColor(T.MUTED[1], T.MUTED[2], T.MUTED[3])
  picker.reload = T.Button(picker, 120, 22, L["Reload now"])
  picker.reload:SetPoint("BOTTOMRIGHT", -16, 14)
  picker.reload:SetScript("OnClick", function()
    -- only reached when the secure button isn't over it (a fight, or it couldn't be made)
    picker.note:SetText(L["Not during a fight: reload after it."])
  end)
  function picker:Refresh()
    local chosen = registry.theme and registry.theme.id or T.THEME.id
    for _, row in ipairs(self.rows) do
      row.mark:SetShown(row.theme.id == chosen)
    end
    self.note:SetText(L["One theme for every Tylesser addon (and Codex). It shows after a reload."])
    self.reload:SetShown(chosen ~= (registry.themeShown or T.THEME.id))
    PlaceOverlay(registry, self)
  end
  picker:SetScript("OnShow", function(self)
    self:Refresh()
  end)
  picker:SetScript("OnHide", function()
    local overlay = registry.reloadOverlay
    if overlay and not (InCombatLockdown and InCombatLockdown()) then
      overlay:Hide()
    end
  end)
  picker:Hide()
  if UISpecialFrames then
    table.insert(UISpecialFrames, "TylesserThemePicker")
  end
  T.Gamepad(picker, "popup")
  registry.themePicker = picker
  return picker
end

-- Opens the theme picker under `anchor` (or in the middle of the screen); a second call closes it.
function T.ShowThemePicker(anchor)
  local picker = ThemePicker()
  if picker:IsShown() then
    picker:Hide()
    return
  end
  picker:ClearAllPoints()
  if anchor then
    picker:SetPoint("TOPRIGHT", anchor, "BOTTOMRIGHT", 0, -4)
  else
    picker:SetPoint("CENTER")
  end
  picker:Show()
  picker:Raise()
end

-- This file's own texts in the other languages (Locales files of each addon hold the rest).
-- Panels scale with Alt + drag (2026-12-04, Ansonia's request in the Tylesser Discord, option A: the whole panel grows
-- or shrinks, its layout stays as it is). T.Scalable(frame, id, store, opts): `store` is a saved table of the addon
-- (the scale per id; nil = the panel's own), opts.min / opts.max (default 0.5 / 2), opts.get() / opts.set(scale) for a
-- panel that keeps a scale setting of its own (the setting is then the store), opts.base (the scale "normal size"
-- returns to, default 1). While Alt is held, four corner grips of ours show on the panel: drag one and the panel's
-- opposite corner stays put; Alt + right-click a grip gives it its normal size back. The panel keeps its new size.
-- A protected panel is never scaled in a fight. After a drag the panel's OnDragStop runs, so panels that remember
-- their place save it as after a move. Register a panel after its own OnShow / OnHide scripts are set (a later
-- SetScript drops the helper's hooks; use HookScript), and a docked panel must re-dock in its OnDragStop (a drag
-- anchors it to UIParent by one corner, so a panel held between two anchors loses its size: leave those out). The
-- frame's own OnDragStop runs, not hooks on it (HookScript), and a panel that moves from a child (a title bar)
-- needs an OnDragStop on the frame itself to save its place.
local SCALE_CORNERS = {
  TOPLEFT = "BOTTOMRIGHT", TOPRIGHT = "BOTTOMLEFT", BOTTOMLEFT = "TOPRIGHT", BOTTOMRIGHT = "TOPLEFT",
}
local SCALE_COORDS = { -- the size grabber points to the bottom right; the other corners are flips of it
  BOTTOMRIGHT = { 0, 1, 0, 1 }, BOTTOMLEFT = { 1, 0, 0, 1 }, TOPRIGHT = { 0, 1, 1, 0 }, TOPLEFT = { 1, 0, 1, 0 },
}
local scalables = {}
T.scalables = scalables
local unpackCoords = unpack or table.unpack

local function AltDown()
  return IsAltKeyDown and IsAltKeyDown() and true or false
end

local function CanScale(frame)
  return not (InCombatLockdown and InCombatLockdown() and frame.IsProtected and frame:IsProtected())
end

local function ShowGrips(frame)
  local show = frame:IsShown() and AltDown() and CanScale(frame)
  for _, grip in pairs(frame.tylesserGrips or {}) do
    grip:SetShown(show)
  end
end

local scaleDriver
local function Driver()
  if scaleDriver then
    return
  end
  scaleDriver = CreateFrame("Frame")
  scaleDriver:RegisterEvent("MODIFIER_STATE_CHANGED")
  scaleDriver:RegisterEvent("PLAYER_REGEN_DISABLED")
  scaleDriver:RegisterEvent("PLAYER_REGEN_ENABLED")
  scaleDriver:SetScript("OnEvent", function()
    for frame in pairs(scalables) do
      ShowGrips(frame)
    end
  end)
end

-- The panel's scale (its setting's, else the saved one, else nil = its own).
local function SavedScale(frame)
  local info = scalables[frame]
  if info.opts.get then
    return info.opts.get()
  end
  return info.store and info.store[info.id]
end

local function SetSaved(frame, scale)
  local info = scalables[frame]
  if info.opts.set then
    info.opts.set(scale)
  elseif info.store then
    info.store[info.id] = scale
  end
end

-- Where `point` of the frame is, in UIParent's units.
local function PointOf(frame, point)
  local k = frame:GetEffectiveScale() / UIParent:GetEffectiveScale()
  local left, bottom, width, height = frame:GetLeft(), frame:GetBottom(), frame:GetWidth(), frame:GetHeight()
  if not (left and bottom and width and height) then
    return nil
  end
  local x = point:find("LEFT") and left or (left + width)
  local y = point:find("BOTTOM") and bottom or (bottom + height)
  return x * k, y * k
end

-- Scales the frame, keeping `anchor` (a corner) at the same spot on the screen.
local function ScaleAround(frame, scale, anchor)
  local x, y = PointOf(frame, anchor)
  frame:SetScale(scale)
  if x then
    local k = frame:GetEffectiveScale() / UIParent:GetEffectiveScale()
    frame:ClearAllPoints()
    frame:SetPoint(anchor, UIParent, "BOTTOMLEFT", x / k, y / k)
  end
end

local function Remembered(frame)
  local onStop = frame.GetScript and frame:GetScript("OnDragStop")
  if onStop then
    pcall(onStop, frame)
  end
end

local function GripDown(grip, button)
  local frame = grip.panel
  local info = scalables[frame]
  if not (info and CanScale(frame)) then
    return
  end
  if button == "RightButton" then
    ScaleAround(frame, info.opts.base or 1, "TOPLEFT")
    SetSaved(frame, nil)
    Remembered(frame)
    return
  elseif button ~= "LeftButton" then
    return
  end
  local anchor = SCALE_CORNERS[grip.corner]
  local ox, oy = PointOf(frame, anchor)
  if not ox then
    return
  end
  local parentK = frame:GetParent() and (frame:GetParent():GetEffectiveScale() / UIParent:GetEffectiveScale()) or 1
  local width, height = frame:GetWidth(), frame:GetHeight()
  local low, high = info.opts.min or 0.5, info.opts.max or 2
  grip:SetScript("OnUpdate", function()
    local cx, cy = GetCursorPosition()
    local ui = UIParent:GetEffectiveScale()
    cx, cy = cx / ui, cy / ui
    -- the panel as big as the box from its fixed corner to the pointer (the larger of width and height)
    local wanted = math.max(math.abs(cx - ox) / width, math.abs(cy - oy) / height) / parentK
    wanted = math.min(high, math.max(low, wanted))
    if math.abs(wanted - frame:GetScale()) > 0.002 then
      frame:SetScale(wanted)
      local k = frame:GetEffectiveScale() / ui
      frame:ClearAllPoints()
      frame:SetPoint(anchor, UIParent, "BOTTOMLEFT", ox / k, oy / k)
    end
  end)
end

local function GripUp(grip)
  if not grip:GetScript("OnUpdate") then
    return
  end
  grip:SetScript("OnUpdate", nil)
  local frame = grip.panel
  local scale = math.floor(frame:GetScale() * 100 + 0.5) / 100
  local base = scalables[frame].opts.base or 1
  if math.abs(scale - base) < 0.01 then -- back at its normal size: nothing to keep
    scale = nil
  end
  SetSaved(frame, scale)
  Remembered(frame)
end

local function GripTooltip(grip)
  if not GameTooltip then
    return
  end
  GameTooltip:SetOwner(grip, "ANCHOR_CURSOR")
  GameTooltip:AddLine(L["Alt + drag: bigger or smaller"])
  GameTooltip:AddLine(L["Alt + right-click: normal size"], 1, 1, 1)
  GameTooltip:Show()
end

function T.Scalable(frame, id, store, opts)
  if not frame or scalables[frame] then
    return frame
  end
  opts = opts or {}
  scalables[frame] = { id = id, store = store, opts = opts }
  Driver()
  frame.tylesserGrips = {}
  for corner in pairs(SCALE_CORNERS) do
    local grip = CreateFrame("Button", nil, frame)
    grip:SetSize(18, 18)
    grip:SetPoint(corner, frame, corner, corner:find("LEFT") and 1 or -1, corner:find("TOP") and -1 or 1)
    grip:SetFrameLevel(frame:GetFrameLevel() + 60)
    grip:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    local art = grip:CreateTexture(nil, "OVERLAY")
    art:SetAllPoints()
    art:SetTexture("Interface/ChatFrame/UI-ChatIM-SizeGrabber-Highlight")
    art:SetTexCoord(unpackCoords(SCALE_COORDS[corner]))
    grip.corner, grip.panel, grip.art = corner, frame, art
    grip:SetScript("OnMouseDown", GripDown)
    grip:SetScript("OnMouseUp", GripUp)
    grip:SetScript("OnHide", GripUp) -- (Alt let go mid-drag: a hidden grip gets no mouse up; the drag ends here)
    grip:SetScript("OnEnter", GripTooltip)
    grip:SetScript("OnLeave", function()
      if GameTooltip then
        GameTooltip:Hide()
      end
    end)
    grip:Hide()
    frame.tylesserGrips[corner] = grip
  end
  frame:HookScript("OnShow", function(self)
    local scale = not opts.get and SavedScale(self)
    if scale and CanScale(self) and math.abs(self:GetScale() - scale) > 0.001 then
      self:SetScale(scale)
    end
    ShowGrips(self)
  end)
  frame:HookScript("OnHide", ShowGrips)
  local scale = not opts.get and SavedScale(frame)
  if scale and CanScale(frame) then
    frame:SetScale(scale)
  end
  ShowGrips(frame)
  T.Gamepad(frame, opts.gamepad)
  return frame
end

-- Gamepad mode (2026-12-07, the user's request: every addon usable with the game's gamepad mode on). Forever's
-- gamepad mode moves a cursor between the buttons and edit boxes of the window in focus (Blizzard_GamepadSmartNavigation,
-- forever branch), and a window takes part only when GamepadMode.FrameControlsManager:FrameShown(frame) runs as it
-- opens and FrameHidden(frame) as it closes (Blizzard_GamepadSharedUtility FrameControlsManager.lua: "by manually
-- calling FrameShown on their OnShow event"; ShowUIPanel does it for Blizzard's panels). Both are Blizzard's taint
-- barriers (SecureHelper:WrapFunction): called from addon code they refuse to run while the combat restriction is on
-- (and show "Interface action blocked"), so in a fight the call waits for the fight's end. B (close) runs the
-- frame's SmartNavigationCloseHandler (inside securecallfunction): ours clicks the frame's own close button, else
-- hides it. T.Scalable registers every window it gets (opts.gamepad); T.Gamepad(frame, kind) any other. kind: nil
-- = a window the player opened (it takes the focus); "popup" = a menu or small dialog (the focus goes back to the
-- window it came from when it closes); "side" = a panel that opens by itself beside another window (restock beside
-- the vendor): it joins only while the gamepad already works a window, without taking the focus (LT / RT reach
-- it), so it never takes the controller away from the game; false = never. Never set the manager's flags
-- (skipGamepadAutoFocus ...) on our frames: its secure code reads them, and a value we wrote would taint it.
local gamepadFrames, gamepadWaiting = {}, {}
T.gamepadFrames = gamepadFrames
local gamepadWatch

local function GamepadManager()
  local util, mode = _G.InputUtil, _G.GamepadMode
  if type(util) ~= "table" or type(util.IsGamepadUIEnabled) ~= "function" or type(mode) ~= "table"
    or type(mode.FrameControlsManager) ~= "table" then
    return nil
  end
  local ok, on = pcall(util.IsGamepadUIEnabled)
  if ok and on == true then
    return mode.FrameControlsManager
  end
  return nil
end

-- The manager's own test (SecureHelper IsSecureOrOutOfCombatRestriction), else InCombatLockdown.
local function GamepadBlocked()
  local restricted = _G.C_RestrictedActions
  local kinds = _G.Enum and _G.Enum.AddOnRestrictionType
  if type(restricted) == "table" and restricted.IsAddOnRestrictionActive and kinds and kinds.Combat then
    local ok, active = pcall(restricted.IsAddOnRestrictionActive, kinds.Combat)
    if ok and type(active) == "boolean" then
      return active
    end
  end
  return InCombatLockdown and InCombatLockdown() and true or false
end

local function GamepadCall(manager, method, ...)
  local fn = manager[method]
  if type(fn) ~= "function" then
    return
  end
  local ok, err = pcall(fn, manager, ...)
  if not ok and geterrorhandler then
    geterrorhandler()(err)
  end
end

local GamepadTell
local function GamepadAfterFight()
  local list = {}
  for frame in pairs(gamepadWaiting) do
    list[#list + 1] = frame
  end
  for _, frame in ipairs(list) do
    gamepadWaiting[frame] = nil
    GamepadTell(frame, frame:IsVisible())
  end
end

GamepadTell = function(frame, shown)
  local manager = GamepadManager()
  if not manager then
    gamepadWaiting[frame] = nil
    return
  end
  if GamepadBlocked() then
    gamepadWaiting[frame] = true
    if not gamepadWatch then
      gamepadWatch = CreateFrame("Frame")
      gamepadWatch:SetScript("OnEvent", GamepadAfterFight)
      gamepadWatch:RegisterEvent("PLAYER_REGEN_ENABLED")
    end
    return
  end
  gamepadWaiting[frame] = nil
  local kind = gamepadFrames[frame]
  if shown then
    if kind == "popup" then
      GamepadCall(manager, "HandlePopupShown", frame)
    elseif kind == "side" then
      if manager.isUIFocused == true then
        GamepadCall(manager, "FrameShown", frame, false, false)
      end
    else
      GamepadCall(manager, "FrameShown", frame)
    end
  elseif kind == "popup" then
    GamepadCall(manager, "HandlePopupHide", frame)
  else
    GamepadCall(manager, "FrameHidden", frame)
  end
end

-- B on the gamepad: the window's own close button (it may do more than hide: the bank's tells the game), else Hide.
local function GamepadClose(frame)
  for _, key in ipairs({ "close", "closeButton", "CloseButton" }) do
    local button = rawget(frame, key)
    if type(button) == "table" and button.IsObjectType and button:IsObjectType("Button") and button:IsVisible()
      and button:GetScript("OnClick") then
      button:Click()
      return true
    end
  end
  frame:Hide()
  return true
end

-- A game window an addon parks off screen (alpha 0, still shown: Codex's bags, bank, NPC windows) while a window of
-- its own stands in: ShowUIPanel / the bag event hand the parked one to the gamepad manager, which would put the
-- cursor on it, off screen. A frame later (after the game's FrameShown, which runs after the window's OnShow) it
-- leaves the manager's list (FrameHidden, the taint-safe call; the focus goes to the next shown window: ours). Given
-- back (parked false), it joins again. Never the manager's FocusFrame: not a taint barrier, its navigation would
-- refuse to start from addon code.
function T.GamepadParked(frame, parked)
  if type(frame) ~= "table" or not (C_Timer and C_Timer.After) or not GamepadManager() then
    return
  end
  C_Timer.After(0, function()
    local manager = GamepadManager()
    if not manager or GamepadBlocked() or not frame:IsVisible() then
      return
    end
    GamepadCall(manager, parked and "FrameHidden" or "FrameShown", frame)
  end)
end

function T.Gamepad(frame, kind)
  if type(frame) ~= "table" or kind == false or gamepadFrames[frame] or not frame.HookScript then
    return frame
  end
  gamepadFrames[frame] = kind or "window"
  if rawget(frame, "SmartNavigationCloseHandler") == nil then
    frame.SmartNavigationCloseHandler = GamepadClose
  end
  frame:HookScript("OnShow", function(self)
    if gamepadFrames[self] == "side" and C_Timer and C_Timer.After then
      -- a frame later: the window it opens beside (the vendor's) takes the focus first
      C_Timer.After(0, function()
        if self:IsVisible() then
          GamepadTell(self, true)
        end
      end)
    else
      GamepadTell(self, true)
    end
  end)
  frame:HookScript("OnHide", function(self)
    GamepadTell(self, false)
  end)
  if frame:IsVisible() then
    GamepadTell(frame, true)
  end
  return frame
end

-- Edit Mode layouts ------------------------------------------------------------------------------
-- (2026-12-08, the user's request: what is moved or sized in Edit Mode belongs to the Edit Mode layout, so another
-- layout brings its own places back.) T.LayoutGet(store, key) reads store[key] for the layout in use; T.LayoutSet
-- writes it. Values live in store.editLayouts[<layout>][key]; a layout that has none yet uses store[key] (the place
-- from before 2026-12-08, shared by every layout); false there = the default (a right-click reset in that layout).
-- A layout is named by its kind and name (presets by their number, a character's own layouts with the character),
-- read from EditModeManagerFrame:GetActiveLayoutInfo (forever Blizzard_EditMode/Shared/EditModeManager.lua); never
-- C_EditMode. Without Edit Mode (older clients, or before the game sent the layouts) it is plain store[key].
-- T.OnLayoutChange(fn) runs fn when another layout comes into use (after EDIT_MODE_LAYOUTS_UPDATED, out of combat:
-- a change in a fight waits for its end). A renamed layout starts again from the shared place.
local layoutWatch, layoutKnown
local layoutListeners = {}

function T.EditLayout()
  local manager = _G.EditModeManagerFrame
  if type(manager) ~= "table" or type(manager.GetActiveLayoutInfo) ~= "function"
    or type(rawget(manager, "layoutInfo")) ~= "table" then
    return nil
  end
  local ok, info = pcall(manager.GetActiveLayoutInfo, manager)
  if not ok or type(info) ~= "table" then
    return nil
  end
  local kinds = _G.Enum and _G.Enum.EditModeLayoutType or {}
  local kind, name = info.layoutType, info.layoutName
  if kind == kinds.Preset then
    local index = manager.layoutInfo.activeLayout
    return type(index) == "number" and ("preset:" .. index) or nil
  end
  if type(name) ~= "string" or name == "" then
    return nil
  end
  if kind == kinds.Character then
    local who = (UnitName and UnitName("player") or "?") .. "-" .. (GetRealmName and GetRealmName() or "?")
    return "character:" .. who .. ":" .. name
  end
  return (kind == kinds.Override and "override:" or "account:") .. name
end

-- A character's own layout is named "character:<Name>-<Realm>:<layout>", and since the hotfix of 2026-11-20 Forever
-- can give "" for the realm (2026-12-22). The name to use in this store: without a realm, the character's saved
-- layout that has one (when there is exactly one); what was saved without a realm moves to it, except where both
-- have a value (then the one with the realm counts and the other stays saved).
local function StoredLayout(store, layout)
  local layouts = store.editLayouts
  if not layout or type(layouts) ~= "table" then
    return layout
  end
  local who, realm, name = layout:match("^character:([^%-]+)%-(.-):(.*)$")
  if not who then
    return layout
  end
  local blank = "character:" .. who .. "-:" .. name
  if realm == "" then
    local found, count = nil, 0
    for key in pairs(layouts) do
      local otherWho, otherRealm, otherName = tostring(key):match("^character:([^%-]+)%-(.-):(.*)$")
      if otherWho == who and otherName == name and otherRealm ~= "" then
        found, count = key, count + 1
      end
    end
    if count ~= 1 then
      return layout
    end
    layout = found
  end
  local from = layouts[blank]
  if type(from) == "table" then
    local into = type(layouts[layout]) == "table" and layouts[layout] or {}
    layouts[layout] = into
    local moved = {}
    for key, value in pairs(from) do
      if into[key] == nil then
        into[key] = value
        moved[#moved + 1] = key
      end
    end
    for _, key in ipairs(moved) do
      from[key] = nil
    end
    if next(from) == nil then
      layouts[blank] = nil
    end
  end
  return layout
end

function T.LayoutGet(store, key)
  if type(store) ~= "table" then
    return nil
  end
  local layout = StoredLayout(store, T.EditLayout())
  local saved = layout and type(store.editLayouts) == "table" and store.editLayouts[layout]
  if type(saved) == "table" and saved[key] ~= nil then
    if saved[key] == false then
      return nil
    end
    return saved[key]
  end
  return store[key]
end

-- value nil = back to the default in this layout.
function T.LayoutSet(store, key, value)
  if type(store) ~= "table" then
    return
  end
  local layout = T.EditLayout()
  if not layout then
    store[key] = value
    return
  end
  if type(store.editLayouts) ~= "table" then
    store.editLayouts = {}
  end
  layout = StoredLayout(store, layout)
  local saved = store.editLayouts[layout]
  if type(saved) ~= "table" then
    saved = {}
    store.editLayouts[layout] = saved
  end
  if value == nil then
    saved[key] = false
  else
    saved[key] = value
  end
end

local function LayoutTell()
  local layout = T.EditLayout()
  if layout == layoutKnown then
    return
  end
  if InCombatLockdown and InCombatLockdown() then
    layoutWatch:RegisterEvent("PLAYER_REGEN_ENABLED")
    return
  end
  layoutKnown = layout
  for _, fn in ipairs(layoutListeners) do
    local ok, err = pcall(fn, layout)
    if not ok and geterrorhandler then
      geterrorhandler()(err)
    end
  end
end

function T.OnLayoutChange(fn)
  layoutListeners[#layoutListeners + 1] = fn
  if layoutWatch then
    return
  end
  layoutKnown = T.EditLayout()
  layoutWatch = CreateFrame("Frame")
  for _, event in ipairs({ "EDIT_MODE_LAYOUTS_UPDATED", "PLAYER_ENTERING_WORLD", "PLAYER_SPECIALIZATION_CHANGED" }) do
    pcall(layoutWatch.RegisterEvent, layoutWatch, event)
  end
  layoutWatch:SetScript("OnEvent", function(self, event)
    if event == "PLAYER_REGEN_ENABLED" then
      self:UnregisterEvent("PLAYER_REGEN_ENABLED")
    end
    -- a frame later: Blizzard's manager takes the new layouts in its own handler of the same event
    if C_Timer and C_Timer.After then
      C_Timer.After(0, LayoutTell)
    else
      LayoutTell()
    end
  end)
end

T.Translations("deDE", {
  ["Alt + drag: bigger or smaller"] = "Alt + Ziehen: größer oder kleiner",
  ["Alt + right-click: normal size"] = "Alt + Rechtsklick: normale Größe",
  ["Tylesser addons have a settings window of their own, with room for everything."] = "Tylesser-Addons haben ein eigenes Einstellungsfenster, mit Platz für alles.",
  ["Open Tylesser settings"] = "Tylesser-Einstellungen öffnen",
  ["Press Ctrl+C to copy, then paste it into your browser."] = "Mit Strg+C kopieren, dann im Browser einfügen.",
  ["Found a bug or have an idea? Tell us on the Tylesser feedback page."] = "Einen Fehler gefunden oder eine Idee? Schreib uns auf der Tylesser-Feedbackseite.",
  ["More Tylesser addons are on tylesser.com."] = "Weitere Tylesser-Addons gibt es auf tylesser.com.",
  ["All Tylesser addons, with their features and changelogs, are on tylesser.com."] = "Alle Tylesser-Addons mit ihren Funktionen und Änderungen findest du auf tylesser.com.",
  ["Feedback"] = "Feedback",
  ["More addons"] = "Mehr Addons",
  ["Theme"] = "Design",
  ["Theme: %s"] = "Design: %s",
  ["Reload now"] = "Neu laden",
  ["One theme for every Tylesser addon (and Codex). It shows after a reload."] = "Ein Design für alle Tylesser-Addons (und Codex). Es erscheint nach einem Neuladen.",
  ["Not during a fight: reload after it."] = "Nicht im Kampf: danach neu laden.",
  ["Dark stone, gold borders and studs."] = "Dunkler Stein, goldene Ränder und Nieten.",
  ["Warm wood with brass rivets."] = "Warmes Holz mit Messingnieten.",
  ["Close to the game's own colours."] = "Nah an den Farben des Spiels.",
  ["Flat, quiet and minimal."] = "Flach, ruhig und schlicht.",
  ["Calm blue-grey, a soft teal, rounded corners."] = "Ruhiges Blaugrau, sanftes Türkis, runde Ecken.",
  ["Near-black with a warm gold accent."] = "Fast schwarz mit warmem Goldakzent.",
  ["Cool black with a soft teal."] = "Kühles Schwarz mit sanftem Türkis.",
  ["Calm warm brown, thin bronze lines, the game's font."] = "Ruhiges warmes Braun, dünne Bronzelinien, die Schrift des Spiels.",
})
T.Translations("frFR", {
  ["Alt + drag: bigger or smaller"] = "Alt + glisser : plus grand ou plus petit",
  ["Alt + right-click: normal size"] = "Alt + clic droit : taille normale",
  ["Tylesser addons have a settings window of their own, with room for everything."] = "Les addons Tylesser ont leur propre fenêtre de réglages, avec de la place pour tout.",
  ["Open Tylesser settings"] = "Ouvrir les réglages Tylesser",
  ["Press Ctrl+C to copy, then paste it into your browser."] = "Ctrl+C pour copier, puis collez-le dans votre navigateur.",
  ["Found a bug or have an idea? Tell us on the Tylesser feedback page."] = "Un bug ou une idée ? Dites-le-nous sur la page de retours Tylesser.",
  ["More Tylesser addons are on tylesser.com."] = "D'autres addons Tylesser sur tylesser.com.",
  ["All Tylesser addons, with their features and changelogs, are on tylesser.com."] = "Tous les addons Tylesser, avec leurs fonctions et leurs nouveautés, sont sur tylesser.com.",
  ["Feedback"] = "Retours",
  ["More addons"] = "Autres addons",
  ["Theme"] = "Thème",
  ["Theme: %s"] = "Thème : %s",
  ["Reload now"] = "Recharger",
  ["One theme for every Tylesser addon (and Codex). It shows after a reload."] = "Un thème pour tous les addons Tylesser (et Codex). Il s'affiche après un rechargement.",
  ["Not during a fight: reload after it."] = "Pas en combat : rechargez après.",
  ["Dark stone, gold borders and studs."] = "Pierre sombre, bordures dorées et clous.",
  ["Warm wood with brass rivets."] = "Bois chaleureux et rivets de laiton.",
  ["Close to the game's own colours."] = "Proche des couleurs du jeu.",
  ["Flat, quiet and minimal."] = "Plat, sobre et minimal.",
  ["Calm blue-grey, a soft teal, rounded corners."] = "Gris-bleu calme, sarcelle doux, coins arrondis.",
  ["Near-black with a warm gold accent."] = "Presque noir avec un accent or chaleureux.",
  ["Cool black with a soft teal."] = "Noir froid avec un sarcelle doux.",
  ["Calm warm brown, thin bronze lines, the game's font."] = "Brun chaud et calme, fines lignes de bronze, la police du jeu.",
})
T.Translations("esES", {
  ["Alt + drag: bigger or smaller"] = "Alt + arrastrar: más grande o más pequeño",
  ["Alt + right-click: normal size"] = "Alt + clic derecho: tamaño normal",
  ["Tylesser addons have a settings window of their own, with room for everything."] = "Los addons de Tylesser tienen su propia ventana de opciones, con sitio para todo.",
  ["Open Tylesser settings"] = "Abrir las opciones de Tylesser",
  ["Press Ctrl+C to copy, then paste it into your browser."] = "Pulsa Ctrl+C para copiar y pégalo en tu navegador.",
  ["Found a bug or have an idea? Tell us on the Tylesser feedback page."] = "¿Has encontrado un error o tienes una idea? Cuéntanoslo en la página de comentarios de Tylesser.",
  ["More Tylesser addons are on tylesser.com."] = "Más addons de Tylesser en tylesser.com.",
  ["All Tylesser addons, with their features and changelogs, are on tylesser.com."] = "Todos los addons de Tylesser, con sus funciones y novedades, están en tylesser.com.",
  ["Feedback"] = "Comentarios",
  ["More addons"] = "Más addons",
  ["Theme"] = "Tema",
  ["Theme: %s"] = "Tema: %s",
  ["Reload now"] = "Recargar",
  ["One theme for every Tylesser addon (and Codex). It shows after a reload."] = "Un tema para todos los addons de Tylesser (y Codex). Se ve tras recargar.",
  ["Not during a fight: reload after it."] = "No en combate: recarga después.",
  ["Dark stone, gold borders and studs."] = "Piedra oscura, bordes dorados y tachuelas.",
  ["Warm wood with brass rivets."] = "Madera cálida con remaches de latón.",
  ["Close to the game's own colours."] = "Cerca de los colores del juego.",
  ["Flat, quiet and minimal."] = "Plano, tranquilo y mínimo.",
  ["Calm blue-grey, a soft teal, rounded corners."] = "Gris azulado tranquilo, verde azulado suave, esquinas redondeadas.",
  ["Near-black with a warm gold accent."] = "Casi negro con un acento dorado cálido.",
  ["Cool black with a soft teal."] = "Negro frío con un verde azulado suave.",
  ["Calm warm brown, thin bronze lines, the game's font."] = "Marrón cálido y tranquilo, líneas finas de bronce, la fuente del juego.",
})
T.Translations("ruRU", {
  ["Alt + drag: bigger or smaller"] = "Alt + перетаскивание: больше или меньше",
  ["Alt + right-click: normal size"] = "Alt + правый щелчок: обычный размер",
  ["Tylesser addons have a settings window of their own, with room for everything."] = "У аддонов Tylesser своё окно настроек, где всё помещается.",
  ["Open Tylesser settings"] = "Открыть настройки Tylesser",
  ["Press Ctrl+C to copy, then paste it into your browser."] = "Нажмите Ctrl+C, чтобы скопировать, и вставьте в браузер.",
  ["Found a bug or have an idea? Tell us on the Tylesser feedback page."] = "Нашли ошибку или есть идея? Напишите нам на странице отзывов Tylesser.",
  ["More Tylesser addons are on tylesser.com."] = "Другие аддоны Tylesser — на tylesser.com.",
  ["All Tylesser addons, with their features and changelogs, are on tylesser.com."] = "Все аддоны Tylesser с описанием и списком изменений — на tylesser.com.",
  ["Feedback"] = "Отзыв",
  ["More addons"] = "Другие аддоны",
  ["Theme"] = "Тема",
  ["Theme: %s"] = "Тема: %s",
  ["Reload now"] = "Перезагрузить",
  ["One theme for every Tylesser addon (and Codex). It shows after a reload."] = "Одна тема для всех аддонов Tylesser (и Codex). Видна после перезагрузки.",
  ["Not during a fight: reload after it."] = "Не в бою: перезагрузите после него.",
  ["Dark stone, gold borders and studs."] = "Тёмный камень, золотые рамки и заклёпки.",
  ["Warm wood with brass rivets."] = "Тёплое дерево с латунными заклёпками.",
  ["Close to the game's own colours."] = "Близко к цветам самой игры.",
  ["Flat, quiet and minimal."] = "Плоский, спокойный, минимальный.",
  ["Calm blue-grey, a soft teal, rounded corners."] = "Спокойный сине-серый, мягкий бирюзовый, скруглённые углы.",
  ["Near-black with a warm gold accent."] = "Почти чёрный с тёплым золотым акцентом.",
  ["Cool black with a soft teal."] = "Холодный чёрный с мягким бирюзовым.",
  ["Calm warm brown, thin bronze lines, the game's font."] = "Спокойный тёплый коричневый, тонкие бронзовые линии, шрифт игры.",
})
T.Translations("ptBR", {
  ["Alt + drag: bigger or smaller"] = "Alt + arrastar: maior ou menor",
  ["Alt + right-click: normal size"] = "Alt + clique direito: tamanho normal",
  ["Tylesser addons have a settings window of their own, with room for everything."] = "Os addons da Tylesser têm uma janela de configurações própria, com espaço para tudo.",
  ["Open Tylesser settings"] = "Abrir as configurações da Tylesser",
  ["Press Ctrl+C to copy, then paste it into your browser."] = "Pressione Ctrl+C para copiar e cole no seu navegador.",
  ["Found a bug or have an idea? Tell us on the Tylesser feedback page."] = "Encontrou um erro ou tem uma ideia? Conte para nós na página de feedback da Tylesser.",
  ["More Tylesser addons are on tylesser.com."] = "Mais addons da Tylesser em tylesser.com.",
  ["All Tylesser addons, with their features and changelogs, are on tylesser.com."] = "Todos os addons da Tylesser, com funções e novidades, estão em tylesser.com.",
  ["Feedback"] = "Feedback",
  ["More addons"] = "Mais addons",
  ["Theme"] = "Tema",
  ["Theme: %s"] = "Tema: %s",
  ["Reload now"] = "Recarregar",
  ["One theme for every Tylesser addon (and Codex). It shows after a reload."] = "Um tema para todos os addons Tylesser (e o Codex). Aparece depois de recarregar.",
  ["Not during a fight: reload after it."] = "Não em combate: recarregue depois.",
  ["Dark stone, gold borders and studs."] = "Pedra escura, bordas douradas e rebites.",
  ["Warm wood with brass rivets."] = "Madeira quente com rebites de latão.",
  ["Close to the game's own colours."] = "Perto das cores do próprio jogo.",
  ["Flat, quiet and minimal."] = "Plano, discreto e mínimo.",
  ["Calm blue-grey, a soft teal, rounded corners."] = "Cinza-azulado calmo, verde-azulado suave, cantos arredondados.",
  ["Near-black with a warm gold accent."] = "Quase preto com um destaque dourado quente.",
  ["Cool black with a soft teal."] = "Preto frio com um verde-azulado suave.",
  ["Calm warm brown, thin bronze lines, the game's font."] = "Marrom quente e calmo, linhas finas de bronze, a fonte do jogo.",
})
