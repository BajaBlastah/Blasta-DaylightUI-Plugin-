-- Run from the repository root with Lua 5.1 or LuaJIT.
-- Exercise the production ghost handoff with deterministic frame/tween queues.
local file = assert(io.open("Extras/BlastaTooltips.lua", "r"))
local source = file:read("*a")
file:close()
local restoreSource = assert(source:match("(local function restore%(.-)\nlocal function comparisonRequested"))
local fadeSource = assert(source:match("(local Ghost = mod.ns.TipGhost.-)\n%-%- DaylightUI 2.0's own rich cards"))
local build = assert(loadstring([[local states, mod, DUI, C_Timer, InCombatLockdown, pinPanel = ...
local function unfit() end
]] .. restoreSource .. fadeSource .. "\nreturn restore"))

local function scenario(options)
    options = options or {}
    local timers, tweens, states = {}, {}, {}
    local combat = options.combat or false
    local originalCalls = 0
    local ghost = { Take = function() originalCalls = originalCalls + 1 end }
    local motion = {
        On = function() return not options.motionOff end,
        Tween = function(_, _, _, _, step, done)
            tweens[#tweens + 1] = { step = step, done = done }
        end,
    }
    if options.missingMotion then motion = nil end
    local restore = build(states, { ns = { TipGhost = ghost } }, { Motion = motion },
        { After = function(_, callback) timers[#timers + 1] = callback end },
        function() return combat end, function() end)
    local tip = { shown = false, SetAlpha = function() end }
    function tip:IsShown() return self.shown end
    local panel = { shown = true, alpha = 0.7 }
    function panel:IsShown() return self.shown end
    function panel:Hide() self.shown = false end
    function panel:GetAlpha() return self.alpha end
    function panel:SetAlpha(value) self.alpha = value end
    local state = { panel = panel, alpha = 1 }
    states[tip] = state
    return {
        tip = tip, panel = panel, state = state, timers = timers, tweens = tweens,
        hide = function()
            ghost.Take(tip)
            restore(tip, state) -- OnHide's queued refresh restores the native tip.
        end,
        combat = function() combat = true end,
        reopen = function()
            tip.shown, panel.shown, state.alpha = true, true, 1
            state.fading = nil -- refresh cancels any previous handoff/tween.
            panel:SetAlpha(1)
        end,
        originalCalls = function() return originalCalls end,
        ghost = ghost,
    }
end

local function closed(s)
    assert(not s.panel.shown, "orphaned tooltip card remains visible")
    assert(s.panel.alpha == 1, "next tooltip inherits faded alpha")
    assert(s.state.fading == nil, "stale fade token")
end

for _, options in ipairs({ { combat = true }, { motionOff = true }, { missingMotion = true } }) do
    local s = scenario(options)
    s.hide()
    s.timers[1]()
    closed(s)
end

local s = scenario()
s.hide()
s.combat() -- Combat starts during the deferred same-frame refill grace period.
s.timers[1]()
closed(s)

s = scenario()
s.hide()
s.timers[1]()
assert(s.panel.shown and s.state.fading, "normal fade should remain animated")
s.tweens[1].step(0.5)
assert(s.panel.alpha > 0 and s.panel.alpha < 0.7)
s.tweens[1].done()
closed(s)

s = scenario()
s.hide()
s.reopen()
s.timers[1]()
assert(s.panel.shown and s.panel.alpha == 1, "deferred hide closed a reopened tooltip")

s = scenario()
s.hide()
s.timers[1]()
s.reopen()
s.tweens[1].step(1)
s.tweens[1].done()
assert(s.panel.shown and s.panel.alpha == 1, "old tween closed a new tooltip")

s = scenario()
s.ghost.Take({})
assert(s.originalCalls() == 1, "unhandled tooltips must retain the original ghost path")
print("PASS: 8 tooltip lifecycle scenarios")
