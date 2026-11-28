local combat, starts = false, 0
function InCombatLockdown() return combat end
local hooks, events, handles = {}, {}, {}
local function handle()
    local h = { scripts = { OnDragStart = function(self, button)
        assert(not combat, "protected StartMoving reached during combat")
        assert(button == "LeftButton")
        self.dragging = true
        starts = starts + 1
    end } }
    function h:GetScript(key) return self.scripts[key] end
    function h:SetScript(key, value) self.scripts[key] = value end
    return h
end
DaylightUI = {
    Movers = { Handle = function(key) return handles[key] end },
    On = function(key, fn) hooks[key] = fn end,
    RegisterEvent = function(key, fn) events[key] = fn end,
}
assert(loadfile("Extras/RaidMoverGuard.lua"))("DaylightUI_Blasta", { Loaded = function() end })
hooks.Login() -- Handles have not been created yet.
handles["unitframes.raid"] = handle()
hooks.UnlockChanged(true)
local h = handles["unitframes.raid"]
local wrapped = h:GetScript("OnDragStart")
hooks.UnlockChanged(true)
assert(wrapped == h:GetScript("OnDragStart"), "handler wrapped twice")
wrapped(h, "LeftButton")
assert(starts == 1)
h.dragging = false
combat = true
wrapped(h, "LeftButton")
assert(starts == 1 and not h.dragging, "blocked drag changed native state")
combat = false
handles["unitframes.raid20"] = handle()
hooks.UnlockAreaChanged()
combat = true
handles["unitframes.raid20"]:GetScript("OnDragStart")(handles["unitframes.raid20"], "LeftButton")
assert(starts == 1)
combat = false
events.PLAYER_REGEN_ENABLED()
wrapped(h, "LeftButton")
assert(starts == 2)
print("PASS: raid drag blocked in combat, normal dragging retained, late handles guarded")
