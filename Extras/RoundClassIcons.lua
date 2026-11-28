-- SPDX-License-Identifier: GPL-3.0-or-later
-- Class icons round everywhere a person's card shows one: DaylightUI's cards
-- beside the Friends, Allies, Who and Find a group lists, and Blasta's guild
-- window, like the guild window's lists. The icon is zoomed a little past the
-- art's own frame and cut to a circle, so no square or grey corner is left.
local ADDON, extras = ...
local DUI = DaylightUI
local Detail = DUI and DUI.Social and DUI.Social.Detail
if not (Detail and type(Detail.Set) == "function") then return end

local MASK = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
local ZOOM = 0.09   -- of the icon's width, cut from each side

local function round(icon)
    if icon.blastaRound or not icon.AddMaskTexture then return end
    local parent = icon:GetParent()
    local mask = parent and parent.CreateMaskTexture and parent:CreateMaskTexture()
    if not mask then return end
    mask:SetTexture(MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    mask:SetAllPoints(icon)
    icon:AddMaskTexture(mask)
    icon.blastaRound = mask
end

local set = Detail.Set
function Detail:Set(spec, ...)
    local r = set(self, spec, ...)
    local f = self.frame
    local icon = spec and spec.icon
    -- Blasta's window style off: DaylightUI's square icon as it drew it.
    if DUI:Get(ADDON, "blastaWindows") == false then
        if f and f.icon and f.icon.blastaRound then
            f.icon:RemoveMaskTexture(f.icon.blastaRound)
            f.icon.blastaRound = nil
        end
        return r
    end
    if f and f.icon and icon and icon[1] and f.icon:IsShown() then
        round(f.icon)
        if not spec.blastaZoomed then
            local l, rr, t, b = icon[2] or 0, icon[3] or 1, icon[4] or 0, icon[5] or 1
            local zx, zy = (rr - l) * ZOOM, (b - t) * ZOOM
            f.icon:SetTexCoord(l + zx, rr - zx, t + zy, b - zy)
        end
    end
    return r
end

extras.Loaded("RoundClassIcons")
