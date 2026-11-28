-- SPDX-License-Identifier: GPL-3.0-or-later
-- DaylightUI's inspect window in the same layout as Blasta's character sheet
-- (equipment grid): the model on the left, the gear in two columns beside it
-- under Armor, Jewelry and Weapons headings, shirt and tabard as icons under the
-- model, and the average item level in the footer. Someone else's stats can't be
-- read, so the grid takes the room the stats have on your own sheet. Follows the
-- character sheet's layout setting: classic there, classic here.
local ADDON, extras = ...
local DUI = DaylightUI
local Char, Insp = DUI and DUI.Char, DUI and DUI.Inspect
local GP, IW = Insp and Insp.GearPage, Insp and Insp.Window
local Style, Win = DUI and DUI.Style, DUI and DUI.Win
if not (Char and Char.Slots and Char.Slots.Layout and Char.Gear and GP and GP.Place and IW and IW.W and IW.H
    and Style and Win and extras.CharacterGrid and DUI.Pixel and DUI.Pixel.Px) then return end

local T = extras.Translate
local function on()
    if DUI:Get(ADDON, "blastaWindows") == false then return false end
    local layout = DUI:Get(ADDON, "characterPanel.layout")
    return DUI:Get(ADDON, "characterPanel.enabled") == true
        and (layout == "grid" or (layout ~= "classic" and DUI:Get(ADDON, "characterPanel.refined") ~= false))
end

-- A little taller, like the character sheet, so the grid's rows keep full size
-- icons.
local TALL = 680

local base = setmetatable({}, { __mode = "k" })   -- slot -> { size, side }
local heads = setmetatable({}, { __mode = "k" })  -- page -> { key -> { text, line } }

local function line(parent)
    local t = parent:CreateTexture(nil, "ARTWORK")
    t:SetColorTexture(1, 1, 1, 0.12)
    return t
end

local function setSide(slot, side)
    if slot.side == side then return end
    slot.side = side
    local gradient = slot.blastaQualityGradient
    if gradient then
        gradient.blastaEdge = nil
        if gradient.SetVertexOffset then
            gradient:SetVertexOffset(2, 0, 0)
            gradient:SetVertexOffset(4, 0, 0)
        end
    end
    for _, fs in ipairs({ slot.name, slot.line, slot.enchant }) do
        if fs and fs.SetJustifyH then fs:SetJustifyH(side == "right" and "RIGHT" or "LEFT") end
    end
end

local function heading(page, group)
    heads[page] = heads[page] or {}
    local h = heads[page][group.key]
    if not h then
        h = { text = Style.Text(page, Char.CharacterPage and Char.CharacterPage.GROUP_SIZE or 14, "LEFT"), line = line(page) }
        heads[page][group.key] = h
    end
    local headH = Char.CharacterPage and Char.CharacterPage.GROUP_HEAD or 26
    h.text:ClearAllPoints()
    h.text:SetPoint("LEFT", page, "TOPLEFT", group.x, group.y - headH / 2)
    h.text:SetWidth(group.w)
    local title = Style.Upper and Style.Upper(T(group.key)) or T(group.key)
    if Char.Colors and Char.Colors.HeadText then Char.Colors.HeadText(h.text, "attributes", title) else h.text:SetText(title) end
    -- One physical pixel on a pixel row, like the sheet's headings.
    local px = DUI.Pixel.Px(page, 1)
    local ly = math.floor((group.y - headH) / px + 0.5) * px
    local lx = math.floor(group.x / px + 0.5) * px
    h.line:ClearAllPoints()
    h.line:SetPoint("BOTTOMLEFT", page, "TOPLEFT", lx, ly)
    h.line:SetPoint("BOTTOMRIGHT", page, "TOPLEFT", lx + math.floor(group.w / px + 0.5) * px, ly)
    h.line:SetHeight(px)
    if h.line.SetSnapToPixelGrid then h.line:SetSnapToPixelGrid(false) end
    if h.line.SetTexelSnappingBias then h.line:SetTexelSnappingBias(0) end
    h.line:SetColorTexture(1, 1, 1, 1)
    if Char.Colors and Char.Colors.Line then Char.Colors.Line(h.line, Char.CharacterPage and Char.CharacterPage.LINE_ALPHA or 0.85) end
    h.text:Show()
    h.line:Show()
end

local function classic(page)
    for slot, b in pairs(base) do
        if slot:GetParent() == page then slot.size = b.size; setSide(slot, b.side) end
    end
    for _, h in pairs(heads[page] or {}) do h.text:Hide(); h.line:Hide() end
    if page.blastaModelLine then page.blastaModelLine:Hide() end
end

local function place(page)
    if not (page and page.slots and page.model) then return end
    page.blastaGrid = true
    local w = IW.W
    local h = page.GetHeight and page:GetHeight() or 0
    if not (type(h) == "number" and h > 100) then h = IW.H - (Win.HEADER or 56) end
    local border = tonumber(DUI:Get(ADDON, "characterPanel.border")) or 3
    border = DUI.Pixel.Px(page, border)
    local grid = extras.CharacterGrid(w, h, 0, 0, Char.CharacterPage and Char.CharacterPage.GROUP_HEAD or 26, border)
    -- The model, left, as tall as the grid leaves it.
    page.model:ClearAllPoints()
    page.model:SetPoint("TOPLEFT", page, "TOPLEFT", grid.model.x, grid.model.y)
    page.model:SetSize(grid.model.w, grid.model.h)
    -- A soft rule between model and gear, like the sheet's.
    if not page.blastaModelLine then page.blastaModelLine = line(page) end
    local rule = page.blastaModelLine
    rule:ClearAllPoints()
    rule:SetColorTexture(1, 1, 1, 0.06)
    rule:SetPoint("TOPLEFT", page, "TOPLEFT", grid.gridX - 7, -GP.TOP)
    rule:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", grid.gridX - 7, 44)
    rule:SetWidth(DUI.Pixel.Px(page, 1))
    rule:Show()
    for _, group in ipairs(grid.groups) do heading(page, group) end
    for key, slot in pairs(page.slots) do
        local node = grid.slots[key]
        if node then
            base[slot] = base[slot] or { size = slot.size, side = slot.side }
            slot.size = math.min(base[slot].size, node.icon or base[slot].size)
            setSide(slot, "left")
            Char.Slots.Layout(slot, node.w, not node.cosmetic)
            slot:ClearAllPoints()
            slot:SetPoint("TOPLEFT", page, "TOPLEFT", node.x, node.y + (node.h - (slot.px or slot.size)) / -2)
            if Style.SetTextSize then
                Style.SetTextSize(slot.name, node.cosmetic and 11 or 13)
                Style.SetTextSize(slot.line, 11)
                if slot.enchant then Style.SetTextSize(slot.enchant, 11) end
                if Char.Slots.FitText then Char.Slots.FitText(slot) end
            end
        end
    end
    if page.note then
        page.note:ClearAllPoints()
        page.note:SetPoint("CENTER", page.model, "CENTER", 0, 0)
    end
end

GP.blastaNativePlace = GP.Place
function GP.Place(page, ...)
    local r = GP.blastaNativePlace(page, ...)
    if on() then
        place(page)
    elseif page and page.blastaGrid then
        page.blastaGrid = nil
        classic(page)
        r = GP.blastaNativePlace(page, ...)
    end
    return r
end

-- DaylightUI may build the inspect window before Blasta loads (its page then was
-- placed the classic way, and the window keeps the fill it was given). So the
-- built window is hooked, now or once it's built: its pages get the height, and
-- every fill of the gear page puts the slots on the grid.
local function hook(f)
    f = f or IW.frame
    if not (f and f.defs) then return end
    if on() then
        IW.H = math.max(IW.H, TALL)
        for _, def in pairs(f.defs) do
            if type(def) == "table" and type(def.h) == "number" and def.h < TALL then def.h = TALL end
        end
    end
    local def = f.defs.gear
    if def and type(def.Fill) == "function" and not def.blastaGrid then
        def.blastaGrid = true
        local fill = def.Fill
        def.Fill = function(page, ...)
            if page and on() and extras.AdoptCharacterSlots then extras.AdoptCharacterSlots(page.slots) end
            local r = fill(page, ...)
            GP.Place(page)
            return r
        end
    end
    local page = f.pages and f.pages.gear
    if page then
        if on() and extras.AdoptCharacterSlots then extras.AdoptCharacterSlots(page.slots) end
        GP.Place(page)
    end
    -- Scaled (Ctrl + mouse wheel, or the setting): icons and their borders are
    -- snapped to the screen's pixels at a scale, so lay them out again.
    if not f.blastaScaleHook and f.SetScale then
        f.blastaScaleHook = true
        local pending
        hooksecurefunc(f, "SetScale", function()
            if pending then return end
            pending = true
            C_Timer.After(0, function()
                pending = false
                local pg = f.pages and f.pages.gear
                if not pg then return end
                GP.Place(pg)
                if extras.SlotBorder then
                    for _, slot in pairs(pg.slots or {}) do extras.SlotBorder(slot) end
                end
            end)
        end)
    end
end
-- Before the window exists the page list is what it's built from.
for _, p in ipairs(Insp.PAGES or {}) do
    if p.id == "gear" and type(p.Fill) == "function" and not p.blastaGrid then
        p.blastaGrid = true
        local fill = p.Fill
        p.Fill = function(page, ...)
            local r = fill(page, ...)
            GP.Place(page)
            return r
        end
    end
end
if type(IW.Build) == "function" then
    local build = IW.Build
    function IW.Build(...)
        if on() then IW.H = math.max(IW.H, TALL) end
        local f = build(...)
        hook(f)
        return f
    end
end
hook()
if DUI.On then DUI.On("Login", function() hook() end) end

extras.Loaded("InspectSheet")
