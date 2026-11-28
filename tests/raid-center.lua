-- Run from the repository root with Lua 5.1 or LuaJIT.
local d = { raid = { enabled = true, blastaCenterSizes = true },
    raid20 = { follow = true }, raid40 = { follow = true } }
local combat = false
function InCombatLockdown() return combat end
local mod = { defaults = { raid = {} }, db = d, name = "UnitFrames" }
local anchor, picked, saved, saves = "TOPLEFT", nil, nil, 0
local rect = { x = 500, y = 300, w = 144, h = 140 }
local signs = { TOPLEFT = {-1, 1}, TOPRIGHT = {1, 1}, TOP = {0, 1},
    BOTTOMLEFT = {-1, -1}, BOTTOM = {0, -1}, LEFT = {-1, 0}, CENTER = {0, 0} }
local entry = {}
local M = {}
function M.Get() return entry end
function M.Corner() return picked or anchor end
function M.Save()
    saves = saves + 1
    local at = M.Corner("unitframes.raid")
    local s = assert(signs[at])
    saved = { at = at, x = rect.x + s[1] * rect.w / 2, y = rect.y + s[2] * rect.h / 2 }
end
local R = {}
function R.OwnSpot(size) return d["raid" .. size].ownSpot == true end
function R.KeyFor(_, size) return d["raid" .. size].follow ~= false and "raid" or "raid" .. size end
function R.Pin(cfg) anchor = cfg.at end
local row, loaded
local extras = {
    German = {}, Compatible = function() return { Raid = R } end,
    AddSetting = function(_, key, value) assert(key == "raid.growCenter"); row = value end,
    Loaded = function(name) loaded = name end,
}
DaylightUI = {
    Movers = M, GetModule = function() return mod end,
    API = { major = 1, minor = 3, For = function() return {
        Wrap = function(object, name, wrapper)
            local original = object[name]
            object[name] = function(...) return wrapper(original, ...) end
        end,
    } end },
    Get = function() return d.raid.blastaCenterSizes end,
    Set = function(_, _, _, value) d.raid.blastaCenterSizes = value end,
}
assert(loadfile("Extras/RaidCenter.lua"))("DaylightUI_Blasta", extras)
assert(loaded == "RaidCenter" and row and mod.defaults.raid.blastaCenterSizes == false)
local function layout(width, at)
    R.Pin({ at = at or "TOPLEFT" })
    rect.w = width
    if saved then
        local sign = signs[saved.at]
        rect.x = saved.x - sign[1] * rect.w / 2
        rect.y = saved.y - sign[2] * rect.h / 2
    end
end
for _, width in ipairs({ 144, 288, 576, 144, 576, 288 }) do
    layout(width)
    assert(rect.x == 500 and rect.y == 300, "raid size shifted the shared center")
    assert(saved.at == "TOP")
end
picked = "BOTTOMLEFT"
layout(576)
assert(saved.at == "BOTTOM" and picked == "BOTTOMLEFT", "custom native anchor was overwritten")
assert(M.Corner("other.frame") == "BOTTOMLEFT", "unrelated mover changed")
picked = nil
layout(288, "LEFT")
assert(saved.at == "CENTER", "vertical middle should stay centered")

local function disabled() return row.disabled(function() return true end) end
assert(not disabled())
d.raid20.follow = false
assert(disabled() and M.Corner("unitframes.raid") == "LEFT")
layout(288)
assert(saved.at == "TOPLEFT", "native pin not restored for independent Raid 20")
local count = saves
R.Pin({ at = "TOPLEFT" })
assert(saves == count, "inactive option must stop saving")
d.raid20.follow = true
d.raid40.follow = false
assert(disabled())
d.raid40.follow = true
d.raid40.ownSpot = true
assert(disabled())
d.raid40.ownSpot = false
d.raid20.ownSpot = true
assert(disabled())
d.raid20.ownSpot = false
row.set(true)
assert(row.get() and not disabled())
row.set(false)
assert(M.Corner("unitframes.raid") == "TOPLEFT")
combat = true
local before = saves
R.Pin({ at = "BOTTOMLEFT" })
assert(saves == before and M.Corner("unitframes.raid") == "TOPLEFT", "combat must not change the raid pin")
print("PASS: shared raid centering, native anchors, independent layouts and positions")
