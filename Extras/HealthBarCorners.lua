-- SPDX-License-Identifier: GPL-3.0-or-later
local _, extras = ...
local DUI = DaylightUI
local mod = DUI:GetModule("UnitFrames")
local UF = mod and mod.ns and mod.ns.UF
local Style = DUI.Style
if not (UF and UF.FrameEnds and UF.Layout and Style.GetSlant and extras.CutPanelCorner) then return end

local field = "blastaHealthCorner"
local size = 7
local units = {}
for _, unit in ipairs({ "player", "target", "targettarget", "party", "raid" }) do
    local anchor = unit .. ".slant"
    if mod.defaults[unit] and extras.FindSetting(mod, anchor) then
        units[unit] = true
        mod.defaults[unit][field] = "off"
        extras.AddSetting(mod, anchor, {
            type = "dropdown", key = unit .. "." .. field, label = "Health bar corner cut",
            desc = "Cuts a small corner on the chosen end of the health frame. An integrated power bar shares the corner.",
            blastaDestination = unit == "targettarget" and { tab = "Target", label = "Target of Target" } or nil,
            values = { off = "Off", left = "Bottom left", right = "Bottom right" },
            order = { "off", "left", "right" },
        })
    end
end
if not next(units) then return end
if units.raid then
    for _, unit in ipairs({ "raid20", "raid40" }) do
        if mod.defaults[unit] then mod.defaults[unit][field] = "off" end
    end
end

local function corner(f, cfg)
    local spec = f.spec
    local unit = spec and (spec.group or spec.unit)
    if not units[unit] then return end
    local side = cfg[field]
    if side == "left" or side == "right" then return side end
end

local frameEnds = UF.FrameEnds
function UF.FrameEnds(f, cfg)
    local ends, under, inner, outer = frameEnds(f, cfg)
    local side = corner(f, cfg)
    if not side or not f.spec.slant then return ends, under, inner, outer end
    local innerSide = f.spec.slant
    if side == innerSide then inner = false else outer = false end
    local left = innerSide == "left"
    local leftOn, rightOn, leftFlip, rightFlip
    if left then
        leftOn, rightOn, leftFlip, rightFlip = inner, outer, cfg.slantUnder, cfg.slantUnderOuter
    else
        leftOn, rightOn, leftFlip, rightFlip = outer, inner, cfg.slantUnderOuter, cfg.slantUnder
    end
    ends, under = Style.EndsOf(leftOn, leftFlip == true, rightOn, rightFlip == true)
    return ends, under, inner, outer
end

local function apply(f)
    local side = f.blastaHealthCornerSide
    if not side then
        extras.CutPanelCorner(f)
        Style.LayoutSlant(f)
        return
    end
    local textures = {}
    local slant = Style.GetSlant(f)
    for _, clip in ipairs(slant and slant.clips or {}) do
        if clip.inset == "inner" and not clip.until_ then
            textures[#textures + 1] = clip.tex
        end
    end
    extras.CutPanelCorner(f, side, size, nil, textures)
end

hooksecurefunc(UF, "Layout", extras.SafeHook("HealthBarCorners", function(f, cfg)
    local side = corner(f, cfg)
    if side or f.blastaHealthCornerSide then
        f.blastaHealthCornerSide = side
        f.blastaHealthCornerPixels = side and size or nil
        apply(f)
    end
end))
-- Fill effects can register new textures after the frame itself lays out.
hooksecurefunc(Style, "LayoutSlant", extras.SafeHook("HealthBarCorners", function(f)
    if f and f.blastaHealthCornerSide then apply(f) end
end))

local parts = mod.ns.GroupParts
if parts and parts.LayoutTargetMark then
    hooksecurefunc(parts, "LayoutTargetMark", extras.SafeHook("HealthBarCorners", function(f)
        local mark = f.targetMark
        local side = f.blastaHealthCornerSide
        if not mark or not (side or mark.blastaHealthCornerSide) then return end
        mark.blastaHealthCornerSide = side
        extras.CutPanelCorner(mark, side, f.blastaHealthCornerPixels)
    end))
end

extras.Loaded("HealthBarCorners")
