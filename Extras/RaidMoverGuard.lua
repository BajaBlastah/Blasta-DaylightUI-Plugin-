local _, extras = ...
local DUI = DaylightUI
local Movers = DUI and DUI.Movers
if not (Movers and Movers.Handle) then return end

-- Unlock checks combat, but its already visible handles can still receive
-- OnDragStart at the combat boundary. Gate before the native handler changes
-- drag state, detaches the holder, or calls protected StartMoving.
local guarded = setmetatable({}, { __mode = "k" })
local function attach()
    if InCombatLockdown() then return end
    for _, key in ipairs({ "unitframes.raid", "unitframes.raid20", "unitframes.raid40" }) do
        local handle = Movers.Handle(key)
        if handle and not guarded[handle] then
            local start = handle:GetScript("OnDragStart")
            if start then
                handle:SetScript("OnDragStart", function(...)
                    if InCombatLockdown() then return end
                    return start(...)
                end)
                guarded[handle] = true
            end
        end
    end
end

DUI.On("UnlockChanged", attach)
DUI.On("UnlockAreaChanged", attach)
DUI.On("Login", attach)
DUI.RegisterEvent("PLAYER_REGEN_ENABLED", attach)
extras.Loaded("RaidMoverGuard")
