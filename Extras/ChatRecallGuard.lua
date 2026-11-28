-- SPDX-License-Identifier: GPL-3.0-or-later
-- DaylightUI's chat recalls sent lines with the arrow keys. It leaves out the
-- game's secure commands (/cast ...), but a few plain-looking commands also call
-- protected functions: /pvp (TogglePVP), /follow (FollowUnit). Put back into the
-- box by addon code, Enter then ends in "DaylightUI_Chat tried to call the
-- protected function TogglePVP()". Blasta drops those lines from the recall list
-- right after they're sent, so the arrows never bring them back. Typing them
-- yourself works as always.
local _, extras = ...
local DUI = DaylightUI
if not (DUI and DUI.GetModule and DUI.On) then return end

-- The game's own names for these commands, every language and alias (SLASH_PVP1, ...).
local SLASHES = { "PVP", "FOLLOW" }
local blocked

local function collect()
    local out = {}
    for _, name in ipairs(SLASHES) do
        for i = 1, 9 do
            local cmd = _G["SLASH_" .. name .. i]
            if type(cmd) == "string" then out[cmd:lower()] = true end
        end
    end
    out["/pvp"], out["/follow"], out["/f"] = true, true, true
    return out
end

local function purge(lines)
    if type(lines) ~= "table" then return end
    blocked = blocked or collect()
    for i = #lines, 1, -1 do
        local cmd = type(lines[i]) == "string" and lines[i]:match("^%s*(/%S+)")
        if cmd and blocked[cmd:lower()] then table.remove(lines, i) end
    end
end

local function hook()
    local ok, mod = pcall(DUI.GetModule, DUI, "Chat")
    local Recall = ok and mod and mod.ns and mod.ns.Recall
    if not (Recall and type(Recall.OnSend) == "function" and type(Recall.Lines) == "function") or Recall.blastaGuard then return end
    Recall.blastaGuard = true
    local onSend = Recall.OnSend
    function Recall.OnSend(...)
        local r = onSend(...)
        pcall(purge, Recall.Lines())
        return r
    end
    pcall(purge, Recall.Lines())
end

hook()
DUI.On("Login", hook)

extras.Loaded("ChatRecallGuard")
