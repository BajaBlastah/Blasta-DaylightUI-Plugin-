-- SPDX-License-Identifier: GPL-3.0-or-later
-- Group finder: picking a category that lists zones (Quests & Zones and the
-- like) starts on the zone you're in. Find a group narrows the list to it, List
-- yourself ticks it. Only when the category has an activity named like your zone,
-- and never for dungeons (Blasta's dungeon filters handle those). Picking another
-- activity afterwards works as before.
local ADDON, extras = ...
local DUI = DaylightUI
local lfg = DUI and DUI.Lfg
local browse, listing, data = lfg and lfg.Browse, lfg and lfg.Listing, lfg and lfg.Data
if not (data and data.Groups and (browse and browse.PickCat or listing and listing.PickCat)) then return end

local key = "lfgZoneDefault"
local function enabled() return DUI:Get(ADDON, key) ~= false end
local T = extras.Translate
local G = extras.German
G["Start on your zone"] = "Mit deiner Zone beginnen"
G["Picking Quests & Zones (or another category that lists zones) in the group finder starts on the zone you're in: Find a group shows only its groups, List yourself ticks it."] =
    "Wählst du im Gruppenbrowser Quests & Zonen (oder eine andere Kategorie mit Zonen), ist die Zone schon gewählt, in der du gerade bist: Gruppe finden zeigt nur ihre Gruppen, Selbst eintragen hakt sie an."
extras.ZoneActivityGroup = { label = "Quests & zones", items = {
    { type = "toggle", key = key, label = "Start on your zone", blastaSince = "2.4.2",
        desc = "Picking Quests & Zones (or another category that lists zones) in the group finder starts on the zone you're in: Find a group shows only its groups, List yourself ticks it." },
} }

local DUNGEONS = GROUP_FINDER_CATEGORY_ID_DUNGEONS or 2

local function norm(s)
    if type(s) ~= "string" then return nil end
    s = s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):lower()
    s = s:match("^%s*(.-)%s*$")
    return s ~= "" and s or nil
end

-- The zone names you're in, most exact first (the zone, then the map's name).
local function here()
    local out = {}
    for _, fn in ipairs({ GetRealZoneText, GetZoneText }) do
        if type(fn) == "function" then
            local ok, z = pcall(fn)
            z = ok and norm(z)
            if z then out[#out + 1] = z end
        end
    end
    if C_Map and C_Map.GetBestMapForUnit and C_Map.GetMapInfo then
        local ok, id = pcall(C_Map.GetBestMapForUnit, "player")
        local info = ok and id and C_Map.GetMapInfo(id)
        local z = info and norm(info.name)
        if z then out[#out + 1] = z end
    end
    return out
end

-- The category's activity for where you are: its name is the zone's, or starts
-- with it (an activity can carry more, "Stranglethorn Vale (30-45)").
function extras.ZoneActivity(cat)
    if not cat or cat == DUNGEONS then return nil end
    local ok, groups = pcall(data.Groups, cat)
    if not ok or type(groups) ~= "table" then return nil end
    local zones = here()
    if #zones == 0 then return nil end
    local starts
    for _, z in ipairs(zones) do
        for _, g in ipairs(groups) do
            for _, a in ipairs(g.acts or {}) do
                local n = norm(a.name)
                if n == z then return a.id end
                if n and not starts and n:sub(1, #z) == z then starts = a.id end
            end
        end
    end
    return starts
end

if browse and browse.PickCat then
    local native = browse.PickCat
    function browse.PickCat(id, ...)
        local fresh = id ~= browse.cat
        native(id, ...)
        if not (fresh and enabled()) or browse.act then return end
        local act = extras.ZoneActivity(id)
        if act and browse.PickActivity then pcall(browse.PickActivity, act) end
    end
end

if listing and listing.PickCat then
    local native = listing.PickCat
    function listing.PickCat(id, ...)
        local fresh = id ~= listing.cat
        native(id, ...)
        if not (fresh and enabled()) or type(listing.sel) ~= "table" or next(listing.sel) ~= nil then return end
        local act = extras.ZoneActivity(id)
        if act and listing.Toggle then pcall(listing.Toggle, act) end
    end
end

extras.Loaded("ZoneActivity")
