-- Blasta's cut corner on DaylightUI's row of missing buffs (/dui buffs >
-- Missing buffs). Blasta's own buff reminder is gone since 2.4.3: DaylightUI's
-- covers the same buffs and more. This keeps the look it had: the icon and its
-- border cut at the bottom right, the count moved out of the cut.
local ADDON, extras = ...
local DUI = DaylightUI
local Style = DUI.Style
local KEY = "missingBuffCut"
local CUT = "Interface\\AddOns\\" .. ADDON .. "\\Media\\TooltipIconCut.tga"
local LABEL = "Cut bottom-right corner of missing buffs"
local DESC = "DaylightUI's missing buffs (/dui buffs > Missing buffs) get Blasta's cut corner, as Blasta's own buff reminder had. Only with the square or cropped shape."

extras.German["Missing buffs"] = "Fehlende Buffs"
extras.German[LABEL] = "Ecke unten rechts bei fehlenden Buffs abschrägen"
extras.German[DESC] = "Die fehlenden Buffs von DaylightUI (/dui buffs > Missing buffs) bekommen Blastas abgeschrägte Ecke, wie Blastas eigene Buff-Erinnerung sie hatte. Nur mit der quadratischen oder beschnittenen Form."

-- Nothing to cut while DaylightUI's row is off, wears a shape of its own
-- (circle, diamond...) or Blasta's own reminder shows the buffs instead.
local SHAPED = { circle = true, diamond = true, hexagon = true, octagon = true, shield = true }
local function offFor()
    if DUI:Get("Buffs", "settings.reminder.enabled") == false then return true end
    local shape = DUI:Get("Buffs", "settings.reminder.shape")
    if SHAPED[shape] then return true end
    return DUI:Get(ADDON, "auraReminder.enabled") == true
end

function extras.MissingBuffCornerGroup()
    return { label = "Missing buffs", items = {
        { type = "toggle", key = KEY, blastaSince = "2.4.3", label = LABEL, desc = DESC,
            disabled = function() return offFor() end },
    } }
end

local mod = DUI:GetModule("Buffs")
local BL = mod and mod.ns
local Row = BL and BL.ReminderRow
if not (Row and Row.Set and Row.Relayout and Row.tiles and Style) then return end

local function setting(path, default)
    local v = DUI:Get("Buffs", "settings.reminder." .. path)
    if v == nil then return default end
    return v
end

local function enabled()
    if DUI:Get(ADDON, KEY) == false then return false end
    local shape = setting("shape", "none")
    return not (Row.SHAPES and Row.SHAPES[shape])
end

local function side(region)
    local w, h = region:GetSize()
    if type(w) ~= "number" or type(h) ~= "number" or w <= 0 or h <= 0 then return nil end
    return math.min(w, h)
end

-- A square mask in the region's bottom right corner; CLAMP keeps the rest of
-- a cropped (wider than tall) icon visible.
local function fit(mask, region)
    local s = side(region)
    mask:ClearAllPoints()
    if s then
        mask:SetPoint("BOTTOMRIGHT", region, "BOTTOMRIGHT")
        mask:SetSize(s, s)
    else
        mask:SetAllPoints(region)
    end
    return s
end

local function build(t)
    if t.blastaCutBack then return end
    t.blastaCutBack = t.art:CreateTexture(nil, "BACKGROUND")
    t.blastaCutBack:SetAllPoints(t)
    t.blastaCutBack:SetTexture("Interface\\Buttons\\WHITE8X8")
    t.blastaCutOuter = t.art:CreateMaskTexture()
    t.blastaCutOuter:SetTexture(CUT, "CLAMP", "CLAMP")
    t.blastaCutBack:AddMaskTexture(t.blastaCutOuter)
    t.blastaCutInner = t.art:CreateMaskTexture()
    t.blastaCutInner:SetTexture(CUT, "CLAMP", "CLAMP")
end

local function off(t)
    if not t.blastaCut then return end
    t.blastaCut = nil
    t.icon:RemoveMaskTexture(t.blastaCutInner)
    if t.dim then t.dim:RemoveMaskTexture(t.blastaCutInner) end
    t.blastaCutBack:Hide()
    -- The shell and the count come back with DaylightUI's next paint.
end

local function apply(t)
    if not (t and t.icon and t.art and t.edge) then return end
    if not enabled() then return off(t) end
    build(t)
    if not t.blastaCut then
        t.icon:AddMaskTexture(t.blastaCutInner)
        if t.dim then t.dim:AddMaskTexture(t.blastaCutInner) end
        t.blastaCut = true
    end
    -- DaylightUI's shell is square: the cut border takes its place.
    t.edge:Hide()
    fit(t.blastaCutOuter, t)
    local inner = fit(t.blastaCutInner, t.icon) or 0
    local border = setting("border", "daylight")
    local px = tonumber(setting("borderPx", 3)) or 3
    local c = setting("borderColor", nil)
    if type(c) ~= "table" then c = Style.BORDER end
    t.blastaCutBack:SetVertexColor(c[1] or 0, c[2] or 0, c[3] or 0, 1)
    t.blastaCutBack:SetShown(border ~= "none" and px > 0)
    if t.count then
        t.count:ClearAllPoints()
        t.count:SetPoint("BOTTOMRIGHT", t.icon, "BOTTOMRIGHT",
            (tonumber(setting("countX", 0)) or 0) - math.max(1, inner * 14 / 64 - 3),
            tonumber(setting("countY", 0)) or 0)
    end
end

local previews = setmetatable({}, { __mode = "k" })

local function each()
    for _, t in ipairs(Row.tiles) do apply(t) end
    for _, t in ipairs(Row.cursorTiles or {}) do apply(t) end
    for box in pairs(previews) do
        for _, t in ipairs(box.tiles or {}) do apply(t) end
    end
end

hooksecurefunc(Row, "Set", each)
hooksecurefunc(Row, "Relayout", each)

if Row.Preview then
    local preview = Row.Preview
    function Row.Preview(...)
        local box = preview(...)
        if type(box) == "table" and box.tiles then
            previews[box] = true
            if box.Layout then
                local layout = box.Layout
                function box.Layout(...)
                    layout(...)
                    for _, t in ipairs(box.tiles) do apply(t) end
                end
            end
            for _, t in ipairs(box.tiles) do apply(t) end
        end
        return box
    end
end

DUI.On("SettingChanged", function(scope, key)
    if scope ~= ADDON or key ~= KEY then return end
    -- Repaint by DaylightUI's own layout, then cut (or not) again.
    if Row.holder then Row.Relayout() end
    for box in pairs(previews) do
        if box.Layout then box.Layout() end
    end
end)

extras.Loaded("MissingBuffCorner")
