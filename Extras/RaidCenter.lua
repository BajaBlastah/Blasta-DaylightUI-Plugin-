local ADDON, extras = ...
local DUI = DaylightUI
local API = DUI and DUI.API
local me = API and API.major == 1 and (API.minor or 0) >= 3 and API.For and API.For(ADDON)
local mod = DUI:GetModule("UnitFrames")
local ns = extras.Compatible("UnitFrames")
local Raid, Movers = ns and ns.Raid, DUI.Movers
if not (me and mod and Raid and Raid.Pin and Raid.OwnSpot and Raid.KeyFor
    and Movers and Movers.Corner and Movers.Save and Movers.Get) then return end

local KEY, OPTION = "unitframes.raid", "raid.blastaCenterSizes"
mod.defaults.raid.blastaCenterSizes = false

local label = "Keep raid sizes horizontally centered"
local desc = "Keeps Raid 10, 20 and 40 on one horizontal center, even when columns grow sideways. Requires both larger sizes to use Same as Raid 10 and neither to have its own position. Move the shared raid frame to choose the center."
extras.German[label] = "Raidgrößen horizontal zentrieren"
extras.German[desc] = "Hält Raid 10, 20 und 40 auf derselben horizontalen Mitte, auch wenn Spalten seitlich wachsen. Beide größeren Raids müssen Wie Raid 10 verwenden und dürfen keine eigene Position haben. Verschiebe den gemeinsamen Raidrahmen, um die Mitte festzulegen."

local function shared()
    local d = mod.db
    return d and Raid.KeyFor(d, 20) == "raid" and Raid.KeyFor(d, 40) == "raid"
        and not Raid.OwnSpot(20) and not Raid.OwnSpot(40)
end
-- Shared with the What's new page (WhatsNew.lua).
extras.RaidCenterShared = shared

local function enabled()
    return mod.db and mod.db.raid.blastaCenterSizes == true and shared()
end

extras.AddSetting(mod, "raid.growCenter", {
    type = "toggle", key = OPTION, label = label, desc = desc, blastaSince = "2.4.1",
    blastaDestination = { page = "UnitFrames", tab = "Raid", label = "Raid 10" },
    disabled = function(get) return get("raid.enabled") == false or not shared() end,
    get = function() return DUI:Get(mod.name, OPTION) == true end,
    set = function(value) DUI:Set(mod.name, OPTION, value == true) end,
})

-- Only change the holder's horizontal pin, not the secure headers' growth
-- direction or member ordering. Keep its native vertical anchor, including
-- vertical centering from Grow from the middle. The mover uses this same
-- point when dragging/saving, so moving or reloading retains the chosen center.
me.Wrap(Movers, "Corner", function(original, key)
    local at = original(key)
    if key ~= KEY or not enabled() then return at end
    if at and at:find("TOP", 1, true) then return "TOP" end
    if at and at:find("BOTTOM", 1, true) then return "BOTTOM" end
    return "CENTER"
end)

local centered = false
me.Wrap(Raid, "Pin", function(original, cfg)
    if InCombatLockdown() then return end
    original(cfg)
    local on = enabled()
    local entry = Movers.Get(KEY)
    -- Raid.Pin runs before resizing, out of combat. Re-save the current
    -- rectangle using its horizontal center, then native layout can resize
    -- around that pin. Also convert back when a custom setup disables us.
    -- A user-picked native anchor is preserved in General's settings.
    if (on or centered) and entry and not entry.suspended then Movers.Save(KEY, true) end
    centered = on
end)

extras.Loaded("RaidCenter")
