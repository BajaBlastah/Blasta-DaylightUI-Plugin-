-- A cast bar's spell name, cut short where the time begins, kept steady.
-- DaylightUI ends the name at the time's edge. The time's width changes as it
-- counts down, so a long name gained and lost letters while it was cast. The
-- name now stops at the room the cast's widest time takes ("8.8" for a cast
-- under ten seconds, "88.8" for a longer one), fixed when the cast starts.
local ADDON, extras = ...
local DUI = DaylightUI
local ns = extras.Compatible("UnitFrames")
local CB = ns and ns.CastBar
if not (CB and CB.Layout and CB.WriteTime) then return end

local GAP = 4
local SHORT, LONG = { "8.8", "0.0" }, { "88.8", "00.0" }
local SHORT_TOTAL, LONG_TOTAL = { "8.8 / 8.8", "0.0 / 0.0" }, { "88.8 / 88.8", "00.0 / 00.0" }
local probes = setmetatable({}, { __mode = "k" })
local secret = DUI.IsSecret or function() return false end

-- Under ten seconds when the cast's length can be read; else the long kind.
local function isShort(d)
    if not (d and d.GetTotalDuration) then return false end
    local ok, total = pcall(d.GetTotalDuration, d)
    return ok and type(total) == "number" and not secret(total) and total < 9.95
end

-- How wide the time gets at most for this cast, in its own font.
local function reserve(h)
    local time = h.time
    local probe = probes[h]
    if not probe then
        probe = time:GetParent():CreateFontString(nil, "BACKGROUND")
        probe:Hide()
        probes[h] = probe
    end
    local font, size, flags = time:GetFont()
    if not font then return nil end
    probe:SetFont(font, size, flags)
    local cfg = h.timeCfg
    local total = type(cfg) == "table" and cfg.format == "total"
    local short = isShort(h.duration)
    local list = total and (short and SHORT_TOTAL or LONG_TOTAL) or (short and SHORT or LONG)
    local widest = 0
    for _, s in ipairs(list) do
        probe:SetText(s)
        widest = math.max(widest, probe:GetStringWidth() or 0)
    end
    return widest > 0 and math.ceil(widest) or nil
end

local function place(h)
    local fit = h.blastaFit
    local room = fit and reserve(h)
    if not room then return end
    local anchor = h.blastaCastTextAnchor or h.bar
    h.text:ClearAllPoints()
    if fit.side == "right" then
        h.text:SetPoint("LEFT", anchor, "LEFT", fit.lx, fit.y)
        h.text:SetPoint("RIGHT", anchor, "RIGHT", fit.tx - room - GAP, fit.y)
    else
        h.text:SetPoint("LEFT", anchor, "LEFT", fit.tx + room + GAP, fit.y)
        h.text:SetPoint("RIGHT", anchor, "RIGHT", fit.rx, fit.y)
    end
end

-- After DaylightUI's layout: a name anchored to the time is taken off it.
local function fit(h)
    if type(h) ~= "table" or not (h.text and h.time and h.bar) then return end
    h.blastaFit = nil
    local point, rel, _, x = h.time:GetPoint(1)
    if rel ~= h.bar then return end
    local lp, lrel, _, lx, ly = h.text:GetPoint(1)
    local rp, rrel, _, rx, ry = h.text:GetPoint(2)
    if rp == "RIGHT" and rrel == h.time and point == "RIGHT" then
        h.blastaFit = { side = "right", lx = lx, y = ly, tx = x }
    elseif lp == "LEFT" and lrel == h.time and point == "LEFT" then
        h.blastaFit = { side = "left", rx = rx, y = ry, tx = x }
    end
    if h.blastaFit then place(h) end
end

hooksecurefunc(CB, "Layout", function(h) pcall(fit, h) end)
-- A new cast (a new duration): the room for its time, then steady.
hooksecurefunc(CB, "WriteTime", function(h, d)
    if type(h) ~= "table" or not h.blastaFit or h.blastaCast == d then return end
    h.blastaCast = d
    pcall(place, h)
end)

extras.Loaded("CastNameFit")
