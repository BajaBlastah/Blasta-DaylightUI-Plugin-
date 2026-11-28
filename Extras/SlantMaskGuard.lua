-- A texture takes at most three masks. DaylightUI's slanted ends add one mask
-- per angled end (two with a "stop" line) to every texture clipped to a frame,
-- and some layers already wear masks of their own: Blasta's bar effects carry
-- two for their angled edges. Switching a bar to angled ends at both sides
-- (Resource bar: Slant both ends) then asked for a fourth and DaylightUI's
-- layout stopped with "Texture already has the maximum number of mask
-- textures (3)".
--
-- Before each slant layout, a clip whose texture would go past three masks
-- keeps only the end it already has (its other end is cut by its own angled
-- edge anyway); once there's room again it gets both back.
local ADDON, extras = ...
local DUI = DaylightUI
local Style = DUI.Style
if not (Style and Style.LayoutSlant and Style.GetSlant) then return end

local MAX = 3
local ENDS = { "left", "right" }

local function attached(clip)
    local n = 0
    for _, list in ipairs({ clip.masked, clip.stopped }) do
        if type(list) == "table" then
            for _, end_ in ipairs(ENDS) do if list[end_] then n = n + 1 end end
        end
    end
    return n
end

-- The masks one end of this clip takes (its cut, and its stop line).
local function perEnd(clip) return clip.until_ and 2 or 1 end

local function cuts(clip, side, only, end_)
    return (side == end_ or side == "both") and (not only or only == end_)
end

local function check(clip, side)
    local tex = clip.tex
    if not (tex and tex.GetNumMaskTextures) then return end
    -- Undo a trim of ours first, then see whether it's still needed.
    -- Someone else set the clip's end since (Blasta's bar effects do): theirs.
    if clip.blastaTrim and clip.only ~= clip.blastaSet then clip.blastaTrim, clip.blastaPrev = nil, nil end
    local only = clip.only
    if clip.blastaTrim then only = clip.blastaPrev end
    local ok, n = pcall(tex.GetNumMaskTextures, tex)
    if not ok or type(n) ~= "number" then return end
    local other = n - attached(clip)
    local need = 0
    for _, end_ in ipairs(ENDS) do
        if cuts(clip, side, only, end_) then need = need + perEnd(clip) end
    end
    if other + need <= MAX then
        if clip.blastaTrim then
            clip.only, clip.blastaTrim, clip.blastaPrev, clip.blastaSet = clip.blastaPrev, nil, nil, nil
        end
        return
    end
    -- Too many: one end only, the one it wears now (else the left), or none.
    local keep
    if other + perEnd(clip) <= MAX then
        for _, end_ in ipairs(ENDS) do
            if cuts(clip, side, only, end_) and type(clip.masked) == "table" and clip.masked[end_] then keep = end_ end
        end
        if not keep then
            for _, end_ in ipairs(ENDS) do
                if not keep and cuts(clip, side, only, end_) then keep = end_ end
            end
        end
    end
    if not clip.blastaTrim then clip.blastaTrim, clip.blastaPrev = true, clip.only end
    clip.only = keep or "blastaNone"
    clip.blastaSet = clip.only
end

local layout = Style.LayoutSlant
function Style.LayoutSlant(frame, ...)
    local sl = frame and Style.GetSlant(frame)
    if sl and type(sl.clips) == "table" then
        local side = sl.side
        for _, clip in ipairs(sl.clips) do pcall(check, clip, side) end
    end
    return layout(frame, ...)
end

extras.Loaded("SlantMaskGuard")
