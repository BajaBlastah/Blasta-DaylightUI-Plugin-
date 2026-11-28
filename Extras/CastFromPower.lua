-- The target's and the focus's cast bar can slide out from under their power
-- bar, as DaylightUI already lets your own one do ("Your cast bar slides out
-- from: The power bar"). With the power bar on its own (Target or Focus >
-- Power bar > On its own) and the cast bar "Under the frame (slides out)",
-- the cast bar hangs under the power bar instead: its width, its angled ends
-- (flipped ones too) and its slide come from that bar.
local ADDON, extras = ...
local DUI = DaylightUI
local ns = extras.Compatible("UnitFrames")
local CB = ns and ns.CastBar
local mod = DUI:GetModule("UnitFrames")
if not (mod and CB and CB.Layout and ns.frames) then return end

local label = "Cast bar slides out from"
local desc = "With the power bar on its own (Power bar > On its own) and the cast bar under the frame, the cast bar can slide out from under the power bar instead of the frame. It takes the power bar's width and angled ends."
extras.German[label] = "Zauberleiste fährt aus unter"
extras.German[desc] = "Steht die Ressourcenleiste für sich allein (Ressourcenleiste > Für sich allein) und hängt die Zauberleiste unter dem Rahmen, kann sie stattdessen unter der Ressourcenleiste ausfahren. Sie übernimmt deren Breite und schräge Enden."
extras.German["The frame"] = "Dem Rahmen"
extras.German["The power bar"] = "Der Ressourcenleiste"

local units = {}
for _, unit in ipairs({ "target", "focus" }) do
    local prefix = unit .. "Castbar"
    local defaults = mod.defaults[prefix]
    if defaults and extras.FindSetting(mod, prefix .. ".at") then
        defaults.blastaFrom = defaults.blastaFrom or "frame"
        units[unit] = prefix
        extras.AddSetting(mod, prefix .. ".at", {
            type = "dropdown", key = prefix .. ".blastaFrom", label = label, desc = desc, blastaSince = "2.4.4",
            values = { frame = "The frame", power = "The power bar" }, order = { "frame", "power" },
            disabled = function(get)
                return get(prefix .. ".enabled") == false or get(prefix .. ".at") ~= "slide"
                    or get(unit .. ".powerAt") ~= "free"
            end,
        })
    end
end
if not next(units) then return end

local homes = setmetatable({}, { __mode = "k" })   -- cast bar -> the frame it hangs under by default
local layout = CB.Layout
CB.Layout = function(h, cfg, ...)
    local unit = type(h) == "table" and h.kind
    if units[unit] and not h.preview and h.hangAt == "slide" and type(cfg) == "table" then
        local f = ns.frames[unit]
        if not homes[h] then homes[h] = h.under end
        local home = homes[h] or f
        local pb = f and f.freePower
        local db = ns.module and ns.module.db
        -- DaylightUI hands this bar a table it builds from the settings, not the
        -- settings themselves: the choice is read from the saved settings.
        local own = type(db) == "table" and db[units[unit]]
        local pick = type(own) == "table" and own.blastaFrom or cfg.blastaFrom
        local onPower = pick == "power" and type(pb) == "table" and pb.want == true
            and type(db) == "table" and type(db[unit]) == "table" and db[unit].powerAt == "free"
        h.under = onPower and pb or home
    end
    return layout(h, cfg, ...)
end

extras.Loaded("CastFromPower")
