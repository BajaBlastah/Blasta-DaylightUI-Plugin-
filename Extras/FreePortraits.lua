-- Portraits on their own for the small frames: pet, target of target and focus
-- target. DaylightUI frees the player's, the target's and the focus's portrait
-- (Portrait position: On its own); the same holder, mover and click button
-- are given to these frames too, so their portrait can be moved in unlock mode.
local ADDON, extras = ...
local DUI = DaylightUI
local ns = extras.Compatible("UnitFrames")
local UF = ns and ns.UF
local mod = DUI:GetModule("UnitFrames")
if not (mod and UF and UF.PORTRAIT_FREE and UF.CreatePortraitHolder and UF.PlacePortraitClick
    and ns.Build and ns.frames and ns.Refresh and DUI.Movers and DUI.Movers.Register) then return end

local UNITS = {
    { unit = "pet", label = "Pet Portrait" },
    { unit = "targettarget", label = "Target of Target Portrait" },
    { unit = "focustarget", label = "Focus Target Portrait" },
}
extras.German["Pet Portrait"] = "Begleiter-Porträt"
extras.German["Target of Target Portrait"] = "Porträt Ziel des Ziels"
extras.German["Focus Target Portrait"] = "Porträt Fokusziel"
local positionDesc = "On its own, the portrait leaves the frame and you can move it anywhere in unlock mode. The frame is then all bars."
local iconsDesc = "With the portrait on its own, the crown, PvP flag and level badge stay on the frame instead of going with it."
extras.German[positionDesc] = "Für sich allein verlässt das Porträt den Rahmen und lässt sich im Entsperrmodus frei verschieben. Der Rahmen besteht dann nur aus Leisten."
extras.German[iconsDesc] = "Steht das Porträt für sich allein, bleiben Krone, PvP-Symbol und Stufenabzeichen am Rahmen, statt mitzuwandern."

local wanted = {}
for _, u in ipairs(UNITS) do
    local unit = u.unit
    local defaults = mod.defaults[unit]
    if defaults and not UF.PORTRAIT_FREE[unit] and extras.FindSetting(mod, unit .. ".portrait")
        and not extras.HasSetting(mod, unit .. ".portraitAt") then
        defaults.portraitAt = defaults.portraitAt or "frame"
        if defaults.portraitIconsStay == nil then defaults.portraitIconsStay = false end
        local key = unit .. ".portraitAt"
        local function portraitOff(get) return get(unit .. ".portrait") == "none" end
        extras.AddSetting(mod, unit .. ".portrait", {
            type = "dropdown", key = key, label = "Portrait position", blastaSince = "2.4.4",
            values = { frame = "On the frame", free = "On its own (unlock to move)" }, order = { "frame", "free" },
            desc = positionDesc, disabled = portraitOff,
        })
        extras.AddSetting(mod, key, {
            type = "toggle", key = unit .. ".portraitIconsStay", label = "Icons stay on the frame", blastaSince = "2.4.4",
            desc = iconsDesc,
            disabled = function(get) return portraitOff(get) or get(key) ~= "free" end,
        })
        wanted[#wanted + 1] = u
    end
end
if #wanted == 0 then return end

local done = false
local function free()
    if done then return end
    local made = false
    for _, u in ipairs(wanted) do
        local f = ns.frames[u.unit]
        if f and f.portrait and not f.portraitHolder then
            local moverKey = "unitframes." .. u.unit .. "Portrait"
            UF.PORTRAIT_FREE[u.unit] = moverKey
            local h = UF.CreatePortraitHolder(f)
            h.fadeOf = f
            if type(f.pieces) == "table" then f.pieces[#f.pieces + 1] = h end
            -- First beside the frame's outer end, like DaylightUI's own.
            local outerRight = f.spec and f.spec.slant == "left"
            local spot = outerRight and { "LEFT", "DaylightUIFrame_" .. u.unit, "RIGHT", 12, 0 }
                or { "RIGHT", "DaylightUIFrame_" .. u.unit, "LEFT", -12, 0 }
            DUI.Movers.Register(h, moverKey, extras.Translate(u.label), spot)
            DUI.On("MoverApplied", function(key)
                if key == moverKey then UF.PlacePortraitClick(f) end
            end)
            made = true
        end
    end
    if not next(ns.frames) then return end
    done = true
    if made then ns.Refresh(mod) end
end

-- After DaylightUI builds its frames (its own build waits for combat to end,
-- and this queues behind it), or now if they're there already.
hooksecurefunc(ns, "Build", function() DUI.AfterCombat(free, "blasta:freePortraits") end)
if next(ns.frames) then DUI.AfterCombat(free, "blasta:freePortraits") end

extras.Loaded("FreePortraits")
