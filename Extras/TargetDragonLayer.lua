-- SPDX-License-Identifier: GPL-3.0-or-later
local _, extras = ...
local DUI = DaylightUI
local mod = DUI:GetModule("UnitFrames")
local ns = mod and mod.ns
local UF = ns and ns.UF
local key = "target.blastaDragonBehind"
if not (UF and UF.LayoutPortrait and UF.Pulse and ns.Layers and ns.Layers.ApplyTo
    and mod.defaults.target and extras.FindSetting(mod, "target.showClassification")) then return end

mod.defaults.target.blastaDragonBehind = false
extras.AddSetting(mod, "target.showClassification", {
    type = "toggle", key = key, label = "Dragon behind the target frame",
    desc = "Draws the elite and rare portrait decoration behind the target frame, its portrait and the target of target.",
    disabled = function(get) return get("target.showClassification") == false end,
})

local _, dragonOptions, dragonIndex = extras.FindSetting(mod, key)
if DUI.SetTestSolo and dragonOptions then
    local preview
    table.insert(dragonOptions, dragonIndex + 1, {
        type = "button", label = "Test the target dragon", text = "Preview",
        blastaJumpAnchor = "target.showClassification",
        desc = "Shows an elite target so you can compare both dragon layers. Click again to end the preview.",
        disabled = function(get)
            return get("target.enabled") == false or get("target.showClassification") == false
                or get("target.portrait") == "none"
        end,
        func = function()
            if preview and DUI.testSolo == preview then
                DUI.SetTestSolo(nil)
                preview = nil
            elseif DUI.SetTestSolo({ "target", "targettarget" }) then
                preview = DUI.testSolo
            end
        end,
    })
end

local function syncPulse(p, on)
    local layer = p.blastaDragonLayer
    if not layer or not layer.behind then return end
    local visible = p.pulseHold:IsShown()
    if visible then
        if DUI.IsSecret(on) then
            layer.pulseGate:SetAlphaFromBoolean(on, 1, 0)
        else
            layer.pulseGate:SetAlpha(1)
        end
        if not layer.pulseAnim:IsPlaying() then layer.pulseAnim:Play() end
    elseif layer.pulseAnim:IsPlaying() then
        layer.pulseAnim:Stop()
    end
    layer.pulseGate:SetShown(visible)
end

local function makeLayer(f, p)
    local layer = CreateFrame("Frame", nil, f)
    layer:SetAllPoints(f)
    layer:Hide()
    layer.pulseHome = p.pulseEye:GetParent()
    local gate = CreateFrame("Frame", nil, layer)
    gate:SetAllPoints(layer)
    gate:Hide()
    local glow = CreateFrame("Frame", nil, gate)
    glow:SetAllPoints(gate)
    local anim = glow:CreateAnimationGroup()
    local fade = anim:CreateAnimation("Alpha")
    fade:SetFromAlpha(0)
    fade:SetToAlpha(UF.PULSE_ALPHA)
    fade:SetDuration(UF.PULSE_TIME)
    fade:SetSmoothing("IN_OUT")
    anim:SetLooping("BOUNCE")
    layer.pulseGate, layer.pulseGlow, layer.pulseAnim = gate, glow, anim
    p:HookScript("OnShow", function() layer:SetShown(layer.behind == true) end)
    p:HookScript("OnHide", function() layer:Hide() end)
    p.blastaDragonLayer = layer
    return layer
end

local strata = { "BACKGROUND", "LOW", "MEDIUM", "HIGH", "DIALOG", "FULLSCREEN", "FULLSCREEN_DIALOG", "TOOLTIP" }
local rank = {}
for i, name in ipairs(strata) do rank[name] = i end

local function placeBehind(layer, f, portrait)
    local order, level = rank[f:GetFrameStrata()] or 1, f:GetFrameLevel()
    local function include(frame)
        local candidate = rank[frame:GetFrameStrata()] or order
        if candidate < order then
            order, level = candidate, frame:GetFrameLevel()
        elseif candidate == order then
            level = math.min(level, frame:GetFrameLevel())
        end
    end
    include(portrait)
    local targetOfTarget = f == ns.frames.target and ns.frames.targettarget
    if targetOfTarget then include(targetOfTarget) end
    if level < 3 and order > 1 then
        order, level = order - 1, 3
    end
    layer:SetFrameStrata(strata[order])
    layer:SetFrameLevel(math.max(0, level - 3))
    layer.pulseGate:SetFrameLevel(math.max(0, level - 2))
    layer.pulseGlow:SetFrameLevel(math.max(0, level - 1))
end

local function apply(f)
    local p = f and f.portrait
    if not (f and f.spec and f.spec.unit == "target" and p and p.elite and p.pulseEye) then return end
    local behind = DUI:Get("UnitFrames", key) == true
    local layer = p.blastaDragonLayer
    if not behind and not layer then return end
    if InCombatLockdown() then
        if f == ns.frames.target then
            DUI.AfterCombat(function() apply(f) end, "blasta:targetDragonLayer")
        end
        return
    end
    layer = layer or makeLayer(f, p)
    if behind then placeBehind(layer, f, p) end
    if layer.behind ~= behind then
        layer.behind = behind
        local home = behind and layer or p.top
        p.elite:SetParent(home)
        p.eye:SetParent(home)
        p.eyeCore:SetParent(home)
        p.pulseEye:SetParent(behind and layer.pulseGlow or layer.pulseHome)
        if behind then syncPulse(p, f.threatFlag) else layer.pulseAnim:Stop() end
    end
    layer:SetShown(behind and p:IsShown())
end

hooksecurefunc(UF, "LayoutPortrait", extras.SafeHook("TargetDragonLayer", apply))
hooksecurefunc(ns.Layers, "ApplyTo", extras.SafeHook("TargetDragonLayer", function(f, unit)
    if unit == "targettarget" and f and f == ns.frames.targettarget then
        apply(ns.frames.target)
    else
        apply(f)
    end
end))
if ns.ApplyStrata then
    hooksecurefunc(ns, "ApplyStrata", extras.SafeHook("TargetDragonLayer", function() apply(ns.frames.target) end))
end
hooksecurefunc(UF, "Pulse", extras.SafeHook("TargetDragonLayer", syncPulse))
DUI.On("SettingChanged", function(scope, path)
    if scope == "UnitFrames" and path == key then apply(ns.frames.target) end
end)

extras.Loaded("TargetDragonLayer")
