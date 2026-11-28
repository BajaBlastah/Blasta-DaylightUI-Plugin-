-- SPDX-License-Identifier: GPL-3.0-or-later
-- Which layer DaylightUI's raid marker (skull, star...) takes on a nameplate.
-- DaylightUI draws it on the plate itself, under the health bar's own frame,
-- so a marker placed on the bar hides behind it. Blasta can lift it onto a
-- small frame of its own over the bar (the name and its numbers stay in
-- front), or over everything on the plate. Position, size and nudges stay
-- DaylightUI's; only what lies in front of what changes. Nameplate pieces
-- aren't protected, so this holds in a fight too.
local _, extras = ...
local DUI = DaylightUI
local ns = extras.Compatible("Nameplates")
local Plate = ns and ns.Plate
local mod = DUI:GetModule("Nameplates")
local ANCHOR = "markerSize"
if not (Plate and Plate.UpdateMarker and mod and type(mod.defaults) == "table"
    and extras.FindSetting(mod, ANCHOR)) then return end

local KEY = "blastaMarkerLayer"
mod.defaults[KEY] = "under"
extras.AddSetting(mod, ANCHOR, {
    type = "dropdown", key = KEY, label = "Raid marker layer", blastaSince = "2.4.1",
    values = { under = "Behind the health bar", over = "Over the health bar", top = "Over everything" },
    order = { "under", "over", "top" },
    desc = "Behind the health bar is DaylightUI's own. Over the health bar puts the marker in front of the bar and its border, with the name and the numbers still in front of it. Over everything lifts it over the name and the auras too.",
})

-- Friendly raid markers on their own (Blasta's "Friendly raid markers" card).
-- DaylightUI already reads a friendly plate's settings from its "friendly"
-- table where one is set and the enemy's otherwise, the raid marker's size
-- and spot too; it just has no rows for them. Blasta keeps its friendly values
-- under keys of its own and hands them to DaylightUI's while the switch is on;
-- off, DaylightUI's are cleared and friendly plates look like enemies again,
-- with Blasta's values kept for next time. Each value follows the enemy one
-- until it's changed; its reset makes it follow again.
local SCOPE = mod.name or "Nameplates"
local Spots = DUI.Spots
local OWN = "friendly.blastaMarkerOwn"
local FIELDS = { markerSize = "blastaMarkerSize", markerPos = "blastaMarkerPos", markerX = "blastaMarkerX",
    markerY = "blastaMarkerY" }
local LAYERS = { under = "Behind the health bar", over = "Over the health bar", top = "Over everything" }
if type(mod.defaults.friendly) == "table" then mod.defaults.friendly.blastaMarkerOwn = false end

local function own() return DUI:Get(SCOPE, OWN) == true end
local function ownOff(get) return get(OWN) ~= true end

-- DaylightUI's friendly.marker* follow Blasta's while the switch is on.
local syncing
local function sync()
    if syncing then return end
    syncing = true
    local on = own()
    for field, mine in pairs(FIELDS) do
        local want = on and DUI:Get(SCOPE, "friendly." .. mine) or nil
        if DUI:Get(SCOPE, "friendly." .. field) ~= want then pcall(DUI.Set, DUI, SCOPE, "friendly." .. field, want) end
    end
    syncing = nil
end

local FOLLOW = " Until you change it, it follows the enemy setting; reset makes it follow again."
local function friendlyRow(row, field, mine)
    local key = "friendly." .. mine
    row.key, row.blastaSince, row.reset, row.hidden = key, "2.4.1", true, ownOff
    -- Name-only friendly plates show markers too: no need for the friendly health bar.
    row.blastaAnyParent = true
    row.get = function()
        local v = DUI:Get(SCOPE, key)
        if v == nil then v = DUI:Get(SCOPE, field) end
        return v
    end
    row.set = function(v) DUI:Set(SCOPE, key, v) end
    row.isSet = function() return DUI:Get(SCOPE, key) ~= nil end
    return row
end
local rows = {
    { type = "toggle", key = OWN, label = "Friendly raid markers on their own", blastaSince = "2.4.1", blastaAnyParent = true,
      desc = "Friendly plates get their own raid marker size, position, nudges and layer, so a marker on a friendly NPC or player can sit somewhere else than on enemies. Off: friendly plates use the enemy settings. The preview's Friendly chip shows a friendly plate with its marker; in Design mode you can drag it." },
    friendlyRow({ type = "slider", label = "Friendly raid marker size", min = 10, max = 48, step = 1, unit = "px",
        desc = "How big the raid marker is on friendly plates." .. FOLLOW }, "markerSize", FIELDS.markerSize),
}
if Spots and Spots.LABELS and Spots.ORDER then
    rows[#rows + 1] = friendlyRow({ type = "dropdown", label = "Friendly raid marker position",
        values = Spots.LABELS, order = Spots.ORDER,
        desc = "Where the raid marker sits on friendly plates: over, under, beside or on the health bar. On plates with just a name it lines up with the name." .. FOLLOW }, "markerPos", FIELDS.markerPos)
end
rows[#rows + 1] = friendlyRow({ type = "slider", label = "Friendly raid marker left / right", min = -50, max = 50, step = 1,
    unit = "px", desc = "Nudges the raid marker on friendly plates left or right, in pixels." .. FOLLOW }, "markerX", FIELDS.markerX)
rows[#rows + 1] = friendlyRow({ type = "slider", label = "Friendly raid marker up / down", min = -50, max = 50, step = 1,
    unit = "px", desc = "Nudges the raid marker on friendly plates up or down, in pixels." .. FOLLOW }, "markerY", FIELDS.markerY)
rows[#rows + 1] = friendlyRow({ type = "dropdown", label = "Friendly raid marker layer", values = LAYERS,
    order = { "under", "over", "top" },
    desc = "What lies in front of the raid marker on friendly plates, as Raid marker layer does for enemies." .. FOLLOW }, KEY, KEY)

-- A card of its own beside DaylightUI's Raid marker card (Blasta moves it to
-- its Nameplates page with the rest).
do
    local page, gi
    for _, pg in ipairs(mod.options and mod.options.pages or {}) do
        for i, group in ipairs(pg.groups or {}) do
            for _, row in ipairs(group.items or {}) do
                if row.key == ANCHOR then page, gi = pg, i end
            end
        end
    end
    if page and not extras.FindSetting(mod, OWN) then
        table.insert(page.groups, gi + 1, { label = "Friendly raid markers", items = rows })
        -- The preview of that tab gets a friendly plate beside the enemy one.
        if extras.AddTabPreview and ns.Sample and ns.Sample.New then
            extras.AddTabPreview("plates", page.label, "Friendly", "Enemy", function(parent)
                local S = ns.Sample
                local s = S.New("friendly", parent)
                local parts = s.Parts
                s.Parts = function(...)
                    local out = parts and parts(...) or {}
                    local p, marker = s.p, s.p and s.p.marker
                    if not (marker and marker:IsVisible() and own()) then return out end
                    local c = Plate.Cfg(p)
                    local part = { region = marker, label = "Friendly raid marker", scale = p:GetScale(),
                        keys = { OWN, "friendly." .. FIELDS.markerSize, "friendly." .. FIELDS.markerPos,
                            "friendly." .. FIELDS.markerX, "friendly." .. FIELDS.markerY, "friendly." .. KEY } }
                    if not (Plate.NameOnly and Plate.NameOnly(p, c)) and Plate.SpotBox and Spots and Spots.Dots then
                        local dots = Spots.Dots(Plate.SpotBox(p))
                        part.move = { spotKey = "friendly." .. FIELDS.markerPos, xKey = "friendly." .. FIELDS.markerX,
                            yKey = "friendly." .. FIELDS.markerY, owner = p.hp, dots = dots,
                            drop = function(x, y) return Spots.Drop(dots, x, y) end }
                        part.size = { keys = { s = "friendly." .. FIELDS.markerSize }, min = 10, max = 48, step = 1,
                            now = { s = c.markerSize or Plate.MARKER }, resize = S.Resize }
                    end
                    out[#out + 1] = part
                    return out
                end
                return s
            end, SCOPE)
        end
    end
end

local NAME_OVER = Plate.NAME_OVER or 11
local function mode(p)
    local db = mod.db
    local v = p and p.friendly and type(db and db.friendly) == "table" and db.friendly.blastaMarkerOwn == true
        and db.friendly[KEY] or nil
    if v == nil then v = db and db[KEY] end
    return (v == "over" or v == "top") and v or "under"
end

local function apply(p)
    local marker = p and p.marker
    if not marker then return end
    local want = mode(p)
    if want == "under" then
        if marker:GetParent() ~= p then marker:SetParent(p) end
        marker:SetDrawLayer("OVERLAY")
        return
    end
    if want == "over" and p.nameFrame then
        -- On DaylightUI's name frame, which sits just past the bar's border
        -- caps, in its lowest layer: over the bar, under the name's text.
        if marker:GetParent() ~= p.nameFrame then marker:SetParent(p.nameFrame) end
        marker:SetDrawLayer("BACKGROUND", 7)
        return
    end
    local host = p.blastaMarkerHost
    if not host then
        host = CreateFrame("Frame", nil, p)
        host:SetAllPoints(p)
        p.blastaMarkerHost = host
    end
    local holder = p.hp or p.health
    local level = (holder and holder:GetFrameLevel() or p:GetFrameLevel()) + NAME_OVER + 30
    if host:GetFrameLevel() ~= level then host:SetFrameLevel(level) end
    if marker:GetParent() ~= host then marker:SetParent(host) end
    marker:SetDrawLayer("OVERLAY", 7)
end

hooksecurefunc(Plate, "UpdateMarker", extras.SafeHook("NameplateMarkerLayer", function(p) apply(p) end))

-- The preview on DaylightUI's nameplate pages is a plate of its own that never
-- calls UpdateMarker; it lays its pieces out with PlaceSpots right after
-- showing the marker, so the layer is set there too (real plates as well).
-- A friendly preview has no marker of its own (DaylightUI hides it there);
-- while friendly markers are on their own it shows a star, laid out again
-- with room for it.
local FRIENDLY_SAMPLE_MARK = 1
local placing
local function sampleMark(p)
    if placing or not (p.isSample and p.friendly and p.marker) then return end
    local want = own()
    if want == p.marker:IsShown() then return end
    if want then
        p.marker:SetSpriteSheetCell(FRIENDLY_SAMPLE_MARK, Plate.MARKER_ROWS or 2, Plate.MARKER_COLS or 4)
        p.marker:SetAlpha(1)
    end
    p.marker:SetShown(want)
    placing = true
    pcall(Plate.PlaceSpots, p)
    placing = nil
end
if type(Plate.PlaceSpots) == "function" then
    hooksecurefunc(Plate, "PlaceSpots", extras.SafeHook("NameplateMarkerLayer", function(p)
        sampleMark(p)
        apply(p)
    end))
end

local function all()
    if ns.Manager and ns.Manager.Each then ns.Manager.Each(apply) end
end
local MINE = {}
for _, mine in pairs(FIELDS) do MINE["friendly." .. mine] = true end
DUI.On("SettingChanged", function(scope, path)
    if scope ~= SCOPE then return end
    if path == OWN or MINE[path] then sync() end
    if path == KEY or path == "friendly." .. KEY or path == OWN then all() end
end)
DUI.On("Login", function()
    -- 2.4.1 test builds wrote friendly.marker* directly: kept as Blasta's own,
    -- with the switch on, so nothing a player set moves.
    local f = mod.db and mod.db.friendly
    if type(f) == "table" and f.blastaMarkerOwn ~= true then
        local found
        for field, mine in pairs(FIELDS) do
            if f[field] ~= nil and f[mine] == nil then f[mine] = f[field]; found = true end
        end
        if f[KEY] ~= nil then found = true end
        if found then f.blastaMarkerOwn = true end
    end
    sync()
    all()
end)

extras.Loaded("NameplateMarkerLayer")
