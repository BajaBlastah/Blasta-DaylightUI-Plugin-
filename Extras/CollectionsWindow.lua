-- SPDX-License-Identifier: GPL-3.0-or-later
-- Blasta's collections window: a DaylightUI window (DUI.Win, built like the
-- guild window and DaylightUI's Friends window) in place of the game's account
-- collections. Four tabs, each a list on the left and the picked entry on the
-- right (its model, what it is, where it comes from, and what you can do with it):
--   Mounts      summon or dismount, favorites;
--   Pets        summon or put away, favorites;
--   Toys        use (a secure button, out of combat), favorites;
--   Heirlooms   create.
-- Appearances (the wardrobe with its slots and 3D models) stays the game's: its
-- tab opens the game's window on that page. The game's window still runs its
-- own: the micro button, Shift+P and links open it, and it is parked out of
-- sight (Win.Follow) while this one shows in its place. In a fight or with the
-- switch off, the game's window shows as itself. Nothing of the game's code is
-- changed.
local ADDON, extras = ...
local DUI = DaylightUI
local Win, Style, W = DUI and DUI.Win, DUI and DUI.Style, DUI and DUI.Widgets
local Parts = Win and Win.Parts
if not (Win and Win.New and Win.Follow and Win.Followers and Win.Tabs and Win.AddPage and Win.Spot and Parts
    and Parts.Stack and Parts.Tone and Style and Style.INK and Style.Text and W and W.Input and W.Button
    and W.Link and W.OpenMenu and C_Timer) then return end

local key = "collectionsWindow"
local function enabled() return DUI:Get(ADDON, key) ~= false and DUI:Get(ADDON, "blastaWindows") ~= false end
local T = extras.Translate
local G = extras.German
G["Collections"] = "Sammlungen"
G["Account collections"] = "Accountsammlungen"
G["Blasta collections window (test)"] = "Blasta-Sammlungsfenster (Test)"
G["Shift+P and the collections button open Blasta's own window in DaylightUI's look: mounts, pets, toys and heirlooms, each as a list with the picked one beside it (its model, where it comes from) and buttons to summon, use or create it. Appearances open the game's window. Needs a reload."] =
    "Umschalt+P und der Sammlungsknopf öffnen Blastas eigenes Fenster im DaylightUI-Look: Reittiere, Haustiere, Spielzeug und Erbstücke, jeweils als Liste mit dem gewählten Eintrag daneben (Modell, Herkunft) und Knöpfen zum Beschwören, Benutzen oder Erschaffen. Vorlagen öffnen das Fenster des Spiels. Braucht ein Neuladen."
G["Mounts"] = "Reittiere"
G["Pets"] = "Haustiere"
G["Toys"] = "Spielzeug"
G["Heirlooms"] = "Erbstücke"
G["Appearances"] = "Vorlagen"
G["Search …"] = "Suchen …"
G["Favorites"] = "Favoriten"
G["Collected"] = "Gesammelt"
G["Not collected"] = "Nicht gesammelt"
G["Show not collected"] = "Nicht gesammelte zeigen"
G["Hide not collected"] = "Nicht gesammelte ausblenden"
G["%d / %d collected"] = "%d / %d gesammelt"
G["Summon"] = "Beschwören"
G["Dismount"] = "Absitzen"
G["Put away"] = "Wegschicken"
G["Use"] = "Benutzen"
G["Create"] = "Erschaffen"
G["Favorite"] = "Favorit"
G["Remove favorite"] = "Kein Favorit mehr"
G["Link in chat"] = "Im Chat verlinken"
G["Pick something on the left."] = "Wähle links einen Eintrag."
G["Nothing found."] = "Nichts gefunden."
G["%d more: search to narrow the list"] = "%d weitere: Suche grenzt die Liste ein"
G["Show more"] = "Mehr zeigen"
G["Level %d"] = "Stufe %d"
G["Level %d to %d"] = "Stufe %d bis %d"
G["Upgrade %d / %d"] = "Aufwertung %d / %d"
G["Not in combat."] = "Nicht im Kampf."
G["The game's collections window"] = "Sammlungsfenster des Spiels"
extras.CollectionsWindowGroup = { label = "Collections", items = {
    { type = "toggle", key = key, label = "Blasta collections window (test)", blastaSince = "2.4.2", reload = true,
        disabled = function() return DUI:Get(ADDON, "blastaWindows") == false end,
        desc = "Shift+P and the collections button open Blasta's own window in DaylightUI's look: mounts, pets, toys and heirlooms, each as a list with the picked one beside it (its model, where it comes from) and buttons to summon, use or create it. Appearances open the game's window. Needs a reload." },
} }

local INK, SIZE = Style.INK, Style.SIZE
local secret = DUI.IsSecret or function(v) return issecretvalue ~= nil and issecretvalue(v) == true end
local function plain(v) if not secret(v) then return v end end
local function call(fn, ...)
    if type(fn) ~= "function" then return nil end
    local function back(ok, ...) if ok then return ... end end
    return back(pcall(fn, ...))
end
local function api(space, name) local t = _G[space]; return type(t) == "table" and t[name] or nil end

local CW = { W = 900, H = 580, LIST = 380, NAME = "DaylightBlastaCollections",
    ICON = "Interface\\Icons\\MountJournalPortrait", MODEL_H = 260, CAP = 250, STEP = 250 }
extras.CollectionsWindow = CW
CW.picked, CW.cap, CW.showMissing = {}, {}, true

local function Game()
    local g = _G.CollectionsJournal
    return type(g) == "table" and g or nil
end

-- A text the game marks up (sources: "|cFFFFD200Drop:|r Ragnaros|n..."): plain,
-- first line only for a list, all lines for the card.
local function bare(s)
    if type(s) ~= "string" then return nil end
    s = s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", ""):gsub("|A.-|a", "")
    s = s:gsub("|n", "\n"):gsub("\r", "")
    s = s:match("^%s*(.-)%s*$")
    return s ~= "" and s or nil
end
local function firstLine(s)
    s = bare(s)
    return s and s:match("^[^\n]*") or nil
end

-- ---------------------------------------------------------------------
-- Data, one table per kind. list() returns entries { key, name, icon,
-- collected, favorite, sub, ... } in the game's order; card(e) what the right
-- side shows; act(e) its buttons.
-- ---------------------------------------------------------------------
local KINDS = {}
local sources = {}   -- by kind..id: the source's first line, read once

-- Mounts
KINDS.mounts = { title = "Mounts", icon = "Interface\\Icons\\Ability_Mount_RidingHorse" }
function KINDS.mounts.ready() return api("C_MountJournal", "GetMountIDs") ~= nil end
function KINDS.mounts.list()
    local out = {}
    local ids = call(C_MountJournal.GetMountIDs)
    for _, id in ipairs(type(ids) == "table" and ids or {}) do
        local name, spellID, icon, active, usable, _, favorite, _, _, hide, collected = call(C_MountJournal.GetMountInfoByID, id)
        name = plain(name)
        if type(name) == "string" and plain(hide) ~= true then
            local s = sources["m" .. id]
            if s == nil then
                local _, _, source = call(C_MountJournal.GetMountInfoExtraByID, id)
                s = firstLine(plain(source)) or false
                sources["m" .. id] = s
            end
            out[#out + 1] = { key = "m" .. id, id = id, name = name, icon = plain(icon), spellID = plain(spellID),
                active = plain(active) == true, usable = plain(usable) == true, favorite = plain(favorite) == true,
                collected = plain(collected) == true, sub = s or nil }
        end
    end
    return out
end
function KINDS.mounts.card(e)
    local display, lore, source, _, _, scene = call(C_MountJournal.GetMountInfoExtraByID, e.id)
    display = plain(display)
    if not display and C_MountJournal.GetMountAllCreatureDisplayInfoByID then
        local all = call(C_MountJournal.GetMountAllCreatureDisplayInfoByID, e.id)
        local first = type(all) == "table" and all[1]
        display = first and plain(first.creatureDisplayID)
    end
    return { model = display and { display = display, scene = plain(scene) } or nil,
        sub = e.collected and T("Collected") or T("Not collected"), text = bare(plain(lore)), source = bare(plain(source)) }
end
function KINDS.mounts.act(e)
    local out = {}
    if e.collected then
        if e.active then
            out[#out + 1] = { text = T("Dismount"), primary = true, onClick = function() call(C_MountJournal.Dismiss) end }
        else
            out[#out + 1] = { text = T("Summon"), primary = true, off = not e.usable,
                onClick = function() call(C_MountJournal.SummonByID, e.id) end }
        end
    end
    return out
end
-- The game sets a mount's favorite by its place in the filtered list.
function KINDS.mounts.SetFavorite(e, on)
    local n = call(C_MountJournal.GetNumDisplayedMounts) or 0
    for i = 1, n do
        if call(C_MountJournal.GetDisplayedMountID, i) == e.id then
            call(C_MountJournal.SetIsFavorite, i, on)
            return
        end
    end
end
function KINDS.mounts.link(e) return e.spellID and call(C_MountJournal.GetMountLink, e.spellID) or nil end

-- Pets
KINDS.pets = { title = "Pets", icon = "Interface\\Icons\\INV_Box_PetCarrier_01" }
function KINDS.pets.ready() return api("C_PetJournal", "GetNumPets") ~= nil end
function KINDS.pets.prepare()
    local f = C_PetJournal
    if f.SetSearchFilter then call(f.SetSearchFilter, "") elseif f.ClearSearchFilter then call(f.ClearSearchFilter) end
    if f.SetFilterChecked and LE_PET_JOURNAL_FILTER_COLLECTED then
        call(f.SetFilterChecked, LE_PET_JOURNAL_FILTER_COLLECTED, true)
        call(f.SetFilterChecked, LE_PET_JOURNAL_FILTER_NOT_COLLECTED, true)
    end
end
function KINDS.pets.list()
    local out = {}
    local n = call(C_PetJournal.GetNumPets) or 0
    local out_ = call(C_PetJournal.GetSummonedPetGUID)
    for i = 1, n do
        local petID, species, owned, custom, level, favorite, _, name, icon = call(C_PetJournal.GetPetInfoByIndex, i)
        species, name = plain(species), plain(name)
        if type(name) == "string" and species then
            petID, custom = plain(petID), plain(custom)
            local s = sources["p" .. species]
            if s == nil then
                local _, _, _, _, source = call(C_PetJournal.GetPetInfoBySpeciesID, species)
                s = firstLine(plain(source)) or false
                sources["p" .. species] = s
            end
            local sub = s or nil
            if custom and custom ~= "" then sub = name end
            out[#out + 1] = { key = petID and ("p" .. petID) or ("s" .. species .. ":" .. i), petID = petID, species = species,
                name = (custom and custom ~= "") and custom or name, speciesName = name, icon = plain(icon),
                level = plain(level), favorite = plain(favorite) == true, collected = plain(owned) == true,
                out = petID ~= nil and petID == out_, sub = sub }
        end
    end
    return out
end
function KINDS.pets.card(e)
    local _, _, _, _, source, lore, _, _, _, _, _, display = call(C_PetJournal.GetPetInfoBySpeciesID, e.species)
    local scene = C_PetJournal.GetPetModelSceneInfoBySpeciesID and call(C_PetJournal.GetPetModelSceneInfoBySpeciesID, e.species)
    display = plain(display)
    local sub = e.collected and T("Collected") or T("Not collected")
    if e.speciesName ~= e.name then sub = e.speciesName end
    return { model = display and { display = display, scene = plain(scene) } or nil, sub = sub,
        text = bare(plain(lore)), source = bare(plain(source)) }
end
function KINDS.pets.act(e)
    if not (e.collected and e.petID) then return {} end
    local can = call(C_PetJournal.PetIsSummonable, e.petID) ~= false
    return { { text = e.out and T("Put away") or T("Summon"), primary = true, off = not can and not e.out,
        onClick = function() call(C_PetJournal.SummonPetByGUID, e.petID) end } }
end
function KINDS.pets.SetFavorite(e, on)
    if e.petID then call(C_PetJournal.SetFavorite, e.petID, on and 1 or 0) end
end
function KINDS.pets.link(e)
    if e.petID then return call(C_PetJournal.GetBattlePetLink, e.petID) end
end

-- Toys
KINDS.toys = { title = "Toys", icon = "Interface\\Icons\\INV_Misc_Toy_10" }
function KINDS.toys.ready() return api("C_ToyBox", "GetNumFilteredToys") ~= nil end
function KINDS.toys.prepare()
    local t = C_ToyBox
    call(t.SetFilterString, "")
    call(t.SetCollectedShown, true)
    call(t.SetUncollectedShown, true)
    if t.ForceToyRefilter then call(t.ForceToyRefilter) end
end
function KINDS.toys.list()
    local out = {}
    local n = call(C_ToyBox.GetNumFilteredToys) or 0
    for i = 1, n do
        local item = plain(call(C_ToyBox.GetToyFromIndex, i))
        if type(item) == "number" and item > 0 then
            local _, name, icon, favorite = call(C_ToyBox.GetToyInfo, item)
            name = plain(name)
            out[#out + 1] = { key = "t" .. item, item = item, name = type(name) == "string" and name or ("…" .. item),
                icon = plain(icon), favorite = plain(favorite) == true, collected = call(PlayerHasToy, item) == true }
        end
    end
    return out
end
-- What the toy does: its tooltip's lines, without the name.
local function tipLines(info)
    if type(info) ~= "table" or type(info.lines) ~= "table" then return nil end
    local out = {}
    for i = 2, #info.lines do
        local l = info.lines[i]
        local text = l and plain(l.leftText)
        if type(text) == "string" and text ~= "" then out[#out + 1] = text end
    end
    return #out > 0 and table.concat(out, "\n") or nil
end
function KINDS.toys.card(e)
    local info = C_TooltipInfo and C_TooltipInfo.GetToyByItemID and call(C_TooltipInfo.GetToyByItemID, e.item)
    return { sub = e.collected and T("Collected") or T("Not collected"), text = tipLines(info) }
end
function KINDS.toys.act(e)
    if not e.collected then return {} end
    return { { text = T("Use"), primary = true, toy = e.item } }
end
function KINDS.toys.SetFavorite(e, on) call(C_ToyBox.SetIsFavorite, e.item, on) end
function KINDS.toys.link(e) return call(C_ToyBox.GetToyLink, e.item) end

-- Heirlooms
KINDS.heirlooms = { title = "Heirlooms", icon = "Interface\\Icons\\INV_Sword_43", noFavorite = true }
function KINDS.heirlooms.ready()
    if api("C_Heirloom", "GetNumDisplayedHeirlooms") == nil then return false end
    local avail = api("C_HeirloomInfo", "HeirloomsAvailable")
    return not avail or call(avail) ~= false
end
function KINDS.heirlooms.prepare()
    local h = C_Heirloom
    call(h.SetSearch, "")
    call(h.SetCollectedHeirloomFilter, true)
    call(h.SetUncollectedHeirloomFilter, true)
end
function KINDS.heirlooms.list()
    local out = {}
    local n = call(C_Heirloom.GetNumDisplayedHeirlooms) or 0
    for i = 1, n do
        local item = plain(call(C_Heirloom.GetHeirloomItemIDFromDisplayedIndex, i))
        if type(item) == "number" then
            local name, _, _, icon, upgrade, source, _, _, minLevel, maxLevel = call(C_Heirloom.GetHeirloomInfo, item)
            name = plain(name)
            if type(name) == "string" then
                minLevel, maxLevel = plain(minLevel), plain(maxLevel)
                local sub
                if minLevel and maxLevel then sub = string.format(T("Level %d to %d"), minLevel, maxLevel) end
                out[#out + 1] = { key = "h" .. item, item = item, name = name, icon = plain(icon), upgrade = plain(upgrade),
                    source = plain(source), collected = call(C_Heirloom.PlayerHasHeirloom, item) == true, sub = sub }
            end
        end
    end
    return out
end
function KINDS.heirlooms.card(e)
    local sub = e.sub
    local max = call(C_Heirloom.GetHeirloomMaxUpgradeLevel, e.item)
    if e.collected and type(e.upgrade) == "number" and type(max) == "number" and max > 0 then
        sub = (sub and sub .. "  ·  " or "") .. string.format(T("Upgrade %d / %d"), e.upgrade, max)
    end
    return { sub = sub or (e.collected and T("Collected") or T("Not collected")), source = bare(e.source) }
end
function KINDS.heirlooms.act(e)
    if not e.collected then return {} end
    return { { text = T("Create"), primary = true, onClick = function() call(C_Heirloom.CreateHeirloom, e.item) end } }
end
function KINDS.heirlooms.link(e) return call(C_Heirloom.GetHeirloomLink, e.item) end

local ORDER = { "mounts", "pets", "toys", "heirlooms" }
-- A tab shows when the game would show it (CollectionsJournal_ValidateTab: an
-- empty collection's tab is hidden when only collected things are shown,
-- heirlooms only where the game has them).
local ALL = { "mounts", "pets", "toys", "heirlooms", "appearances" }
local function shows(id)
    if id == "appearances" then
        if not (CW.Wardrobe and CW.Wardrobe.ready()) then return false end
    elseif not KINDS[id].ready() then return false end
    local n = ({ mounts = 1, pets = 2, toys = 3, heirlooms = 4, appearances = 5 })[id]
    if type(CollectionsJournal_ValidateTab) == "function" then
        local ok, yes = pcall(CollectionsJournal_ValidateTab, n)
        if ok then return yes ~= false end
    end
    return true
end
local GAME_TAB = { mounts = 1, pets = 2, toys = 3, heirlooms = 4, appearances = 5 }
local OUR_TAB = { [1] = "mounts", [2] = "pets", [3] = "toys", [4] = "heirlooms", [5] = "appearances" }
local APPEARANCES = 5

-- ---------------------------------------------------------------------
-- The game's window for the appearances (or for a while, by the header icon)
-- ---------------------------------------------------------------------
local function loadGame()
    if Game() then return Game() end
    local load = (C_AddOns and C_AddOns.LoadAddOn) or LoadAddOn
    if load then pcall(load, "Blizzard_Collections") end
    return Game()
end

local function shut(f)
    local tip = GameTooltip
    local owner = tip and tip:IsShown() and tip:GetOwner()
    while owner do
        if owner == f then tip:Hide(); break end
        owner = owner:GetParent()
    end
    if W.CloseMenu then W.CloseMenu() end
    if CW.HideToy then CW.HideToy() end
    Win.Close(f)
end

-- The game's window shows as itself, on tab (or where it was), this one closes.
function CW.LendGame(tab)
    if InCombatLockdown() then return end
    local g = loadGame()
    if not (CW.follow and g) then return end
    if CW.frame and Win.IsOpen(CW.frame) then shut(CW.frame) end
    if tab and type(CollectionsJournal_SetTab) == "function" then pcall(CollectionsJournal_SetTab, g, tab) end
    -- Once the appearances close, the game's window is set back to our tab, or
    -- the next Shift+P would open the appearances again.
    if tab == APPEARANCES then
        CW.backTab = GAME_TAB[CW.page] or 1
        if not CW.hooked then
            CW.hooked = true
            g:HookScript("OnHide", function(self)
                local back = CW.backTab
                CW.backTab = nil
                if back and not InCombatLockdown() and type(CollectionsJournal_SetTab) == "function" then
                    pcall(CollectionsJournal_SetTab, self, back)
                end
            end)
        end
    end
    if g:IsShown() then
        Win.Followers.Lend(CW.follow, "collections")
    else
        Win.Followers.Release(CW.follow, "collections")
        ShowUIPanel(g)
    end
end

-- ---------------------------------------------------------------------
-- The right side: the picked entry
-- ---------------------------------------------------------------------
local WHITE = "Interface\\Buttons\\WHITE8X8"
local function fill(parent, layer, c)
    local t = parent:CreateTexture(nil, layer)
    t:SetTexture(WHITE)
    t:SetVertexColor(c[1], c[2], c[3], c[4] or 1)
    return t
end

local function makeScene(parent)
    local ok, scene = pcall(CreateFrame, "ModelScene", nil, parent, "ModelSceneMixinTemplate")
    if not ok or type(scene) ~= "table" or not scene.TransitionToModelSceneID then return nil end
    return scene
end

local function buildCard(page)
    local c = CreateFrame("Frame", nil, page)
    c:SetPoint("TOPLEFT", page, "TOPLEFT", CW.LIST + 1, 0)
    c:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", 0, 0)
    page.card = c
    local rule = Parts.Rule and Parts.Rule(page, true)
    if rule then
        rule:SetPoint("TOPRIGHT", c, "TOPLEFT", 0, -12)
        rule:SetPoint("BOTTOMRIGHT", c, "BOTTOMLEFT", 0, 12)
    end
    -- The stage: the model, or the icon when there's none.
    c.stage = CreateFrame("Frame", nil, c)
    c.stage:SetPoint("TOPLEFT", c, "TOPLEFT", 16, -12)
    c.stage:SetPoint("TOPRIGHT", c, "TOPRIGHT", -16, -12)
    c.stage:SetHeight(CW.MODEL_H)
    c.stage.back = fill(c.stage, "BACKGROUND", { 1, 1, 1, 0.035 })
    c.stage.back:SetAllPoints(c.stage)
    c.scene = makeScene(c.stage)
    if c.scene then
        c.scene:SetPoint("TOPLEFT", c.stage, "TOPLEFT", 1, -1)
        c.scene:SetPoint("BOTTOMRIGHT", c.stage, "BOTTOMRIGHT", -1, 1)
        c.scene:Hide()
    end
    c.edge = fill(c.stage, "ARTWORK", { 0.23, 0.23, 0.26, 1 })
    c.edge:SetSize(66, 66)
    c.edge:SetPoint("CENTER", c.stage, "CENTER", 0, 0)
    c.icon = c.stage:CreateTexture(nil, "OVERLAY")
    c.icon:SetPoint("TOPLEFT", c.edge, "TOPLEFT", 1, -1)
    c.icon:SetPoint("BOTTOMRIGHT", c.edge, "BOTTOMRIGHT", -1, 1)
    c.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    -- Name, what it is, what it says, where it comes from.
    c.title = Style.Text(c, SIZE.head, "LEFT")
    c.title:SetPoint("TOPLEFT", c.stage, "BOTTOMLEFT", 0, -14)
    c.title:SetPoint("TOPRIGHT", c.stage, "BOTTOMRIGHT", 0, -14)
    c.title:SetWordWrap(false)
    c.sub = Style.Text(c, SIZE.small, "LEFT")
    c.sub:SetPoint("TOPLEFT", c.title, "BOTTOMLEFT", 0, -4)
    c.sub:SetPoint("TOPRIGHT", c.title, "BOTTOMRIGHT", 0, -4)
    c.sub:SetWordWrap(false)
    c.text = Style.Text(c, SIZE.small, "LEFT")
    c.text:SetPoint("TOPLEFT", c.sub, "BOTTOMLEFT", 0, -10)
    c.text:SetPoint("TOPRIGHT", c.sub, "BOTTOMRIGHT", 0, -10)
    c.text:SetWordWrap(true)
    c.text:SetSpacing(2)
    if c.text.SetMaxLines then c.text:SetMaxLines(5) end
    c.source = Style.Text(c, SIZE.small, "LEFT")
    c.source:SetPoint("TOPLEFT", c.text, "BOTTOMLEFT", 0, -8)
    c.source:SetPoint("TOPRIGHT", c.text, "BOTTOMRIGHT", 0, -8)
    c.source:SetWordWrap(true)
    c.source:SetSpacing(2)
    if c.source.SetMaxLines then c.source:SetMaxLines(4) end
    c.empty = Style.Text(c, SIZE.body, "CENTER")
    c.empty:SetPoint("CENTER", c, "CENTER", 0, 0)
    c.empty:SetText(T("Pick something on the left."))
    if Style.InkText then Style.InkText(c.empty, "LABEL") end
    -- The buttons: the main one and Favorite, from the right.
    c.main = W.Button(c, "", 28)
    c.main:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", -16, 14)
    c.main:SetScript("OnClick", function(self)
        if self.spec and not self.spec.off and self.spec.onClick then
            self.spec.onClick()
            C_Timer.After(0.3, CW.Refresh)
        end
    end)
    c.fav = W.Button(c, "", 28)
    c.fav:SetPoint("RIGHT", c.main, "LEFT", -8, 0)
    c.fav:SetScript("OnClick", function(self)
        local e, kind = self.entry, self.kind
        if e and kind and kind.SetFavorite then
            kind.SetFavorite(e, not e.favorite)
            C_Timer.After(0.1, CW.Refresh)
        end
    end)
    c:Hide()
    return c
end

local function dressButton(b, text, min)
    b.text:SetText(text or "")
    if b.FitWidth then b.FitWidth(min or 110) else b:SetWidth(140) end
end

-- The toy's Use: a secure button laid over the card's (UseToy only works from a
-- secure click). Out of combat only: a fight starts, it comes off the window so
-- the window stays free to move and close.
function CW.ToyButton()
    if CW.toy or InCombatLockdown() then return CW.toy end
    local b = CreateFrame("Button", "DaylightBlastaToyUse", UIParent, "SecureActionButtonTemplate")
    b:RegisterForClicks("AnyUp", "AnyDown")
    b:SetAttribute("useOnKeyDown", false)
    b:SetAttribute("type", "toy")
    b:Hide()
    b:SetScript("OnEnter", function(self)
        local fn = self.under and self.under:GetScript("OnEnter")
        if fn then fn(self.under) end
    end)
    b:SetScript("OnLeave", function(self)
        local fn = self.under and self.under:GetScript("OnLeave")
        if fn then fn(self.under) end
    end)
    b:SetScript("PostClick", function(_, _, down)
        if down then return end
        if DUI.Sound and DUI.Sound.Play then DUI.Sound.Play("click") end
        C_Timer.After(0.3, CW.Refresh)
    end)
    CW.toy = b
    return b
end

function CW.HideToy()
    local b = CW.toy
    if not b or InCombatLockdown() then return end
    b:ClearAllPoints()
    b:Hide()
    b.under = nil
end

local function placeToy(under, item)
    if InCombatLockdown() then return end
    local b = CW.ToyButton()
    if not b then return end
    b:SetAttribute("toy", item)
    b.under = under
    b:ClearAllPoints()
    b:SetAllPoints(under)
    b:SetFrameStrata(under:GetFrameStrata())
    b:SetFrameLevel(under:GetFrameLevel() + 10)
    b:Show()
end

CW.LIFT = 0.18   -- of the model's height
function CW.Lift(actor)
    if not (actor.GetActiveBoundingBox and actor.GetPosition and actor.SetPosition) then return end
    local x1, y1, z1, x2, y2, z2 = actor:GetActiveBoundingBox()
    if type(z1) ~= "number" or type(z2) ~= "number" then return end
    local x, y, z = actor:GetPosition()
    actor:SetPosition(x, y, z + (z2 - z1) * CW.LIFT)
end

function CW.PaintCard(id)
    local f = CW.frame
    local page = f and f.pages[id]
    local c = page and page.card
    if not c then return end
    local kind, e = KINDS[id], nil
    for _, x in ipairs(page.entries or {}) do if x.key == CW.picked[id] then e = x; break end end
    if f.current == id then CW.HideToy() end
    c.empty:SetShown(e == nil)
    for _, part in ipairs({ c.stage, c.title, c.sub, c.text, c.source, c.main, c.fav }) do part:SetShown(e ~= nil) end
    c:Show()
    if not e then return end
    local info = kind.card(e) or {}
    c.title:SetText(e.name)
    local ink = e.collected and INK.VALUE or INK.OFF
    c.title:SetTextColor(ink[1], ink[2], ink[3])
    c.sub:SetText(info.sub or "")
    c.sub:SetTextColor(INK.LABEL[1], INK.LABEL[2], INK.LABEL[3])
    c.text:SetText(info.text or "")
    c.text:SetTextColor(INK.TEXT[1], INK.TEXT[2], INK.TEXT[3])
    c.source:SetText(info.source or "")
    c.source:SetTextColor(INK.LABEL[1], INK.LABEL[2], INK.LABEL[3])
    -- The model when there is one and the scene loads, else the icon.
    local shown = false
    local m = info.model
    if c.scene and m and m.display then
        shown = pcall(function()
            if m.scene then
                c.scene:TransitionToModelSceneID(m.scene, CAMERA_TRANSITION_TYPE_IMMEDIATE, CAMERA_MODIFICATION_TYPE_DISCARD, true)
            end
            local actor = c.scene:GetActorByTag("unwrapped") or (c.scene.GetActorByTag and c.scene:GetActorByTag("pet"))
            if not actor then error("no actor") end
            -- The game's scenes are framed for its taller display: once the model is
            -- in, lift it so it stands in the middle of the stage.
            if actor.SetOnModelLoadedCallback then
                actor:SetOnModelLoadedCallback(function() pcall(CW.Lift, actor) end)
            end
            actor:SetModelByCreatureDisplayID(m.display, true)
            if actor.SetAnimationBlendOperation and Enum and Enum.ModelBlendOperation then
                actor:SetAnimationBlendOperation(Enum.ModelBlendOperation.Anim)
            end
            if actor.SetAnimation then actor:SetAnimation(0) end
            actor:Show()
        end)
    end
    if c.scene then c.scene:SetShown(shown) end
    c.edge:SetShown(not shown)
    c.icon:SetShown(not shown)
    c.icon:SetTexture(e.icon)
    c.icon:SetDesaturated(not e.collected)
    -- Buttons.
    local acts = kind.act(e) or {}
    local a = acts[1]
    c.main.spec = a
    c.main:SetShown(a ~= nil)
    if a then
        dressButton(c.main, a.text, 120)
        Parts.Tone(c.main, a.primary and "main" or nil)
        if c.main.SetOff then c.main.SetOff(a.off == true) end
        if a.toy then
            if InCombatLockdown() then
                if c.main.SetOff then c.main.SetOff(true) end
            elseif f.current == id then
                placeToy(c.main, a.toy)
            end
        end
    end
    local canFav = e.collected and not kind.noFavorite and kind.SetFavorite ~= nil and (id ~= "pets" or e.petID ~= nil)
    c.fav.entry, c.fav.kind = e, kind
    c.fav:SetShown(canFav)
    if canFav then dressButton(c.fav, e.favorite and T("Remove favorite") or T("Favorite"), 100) end
    c.fav:ClearAllPoints()
    if a then c.fav:SetPoint("RIGHT", c.main, "LEFT", -8, 0) else c.fav:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", -16, 14) end
end

-- ---------------------------------------------------------------------
-- The left side: the list
-- ---------------------------------------------------------------------
local function menuFor(owner, id, e)
    local kind = KINDS[id]
    local keys, values = {}, {}
    local acts = kind.act(e) or {}
    if acts[1] and acts[1].onClick and not acts[1].off then keys[#keys + 1] = "act"; values.act = acts[1].text end
    if e.collected and kind.SetFavorite and not kind.noFavorite then
        keys[#keys + 1] = "fav"; values.fav = e.favorite and T("Remove favorite") or T("Favorite")
    end
    if kind.link then keys[#keys + 1] = "link"; values.link = T("Link in chat") end
    if #keys == 0 then return end
    W.OpenMenu(owner, keys, values, nil, function(k)
        if k == "act" then acts[1].onClick()
        elseif k == "fav" then kind.SetFavorite(e, not e.favorite)
        elseif k == "link" then
            local link = kind.link(e)
            if link and type(ChatEdit_InsertLink) == "function" then
                if not ChatEdit_InsertLink(link) and type(ChatFrame_OpenChat) == "function" then ChatFrame_OpenChat(link) end
            end
        end
        C_Timer.After(0.3, CW.Refresh)
    end)
end

local function line(s, id, e)
    local kind = KINDS[id]
    local b = s:Line({ id = e.key, icon = e.icon, text = e.name, color = e.collected and INK.VALUE or INK.OFF,
        sub = e.sub or "", subColor = e.collected and INK.LABEL or INK.OFF,
        value = (id == "pets" and e.collected and e.level and e.level > 1) and tostring(e.level) or "",
        valueColor = INK.LABEL, picked = CW.picked[id] == e.key,
        link = kind.link and function() return kind.link(e) end,
        onClick = function() CW.Pick(id, e.key) end,
        onRightClick = function(btn) CW.Pick(id, e.key, true); menuFor(btn, id, e) end })
    if b.icon then
        b.icon:SetDesaturated(not e.collected)
        b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    end
    b:SetAlpha(e.collected and 1 or 0.6)
    return b
end

local function matches(e, q)
    if q == "" then return true end
    for _, v in ipairs({ e.name, e.sub, e.speciesName }) do
        if type(v) == "string" and v:lower():find(q, 1, true) then return true end
    end
    return false
end

local function counts(list)
    local have = 0
    for _, e in ipairs(list) do if e.collected then have = have + 1 end end
    return have, #list
end

local function listFill(page, id)
    local kind = KINDS[id]
    local all = kind.list() or {}
    page.entries = all
    page.have, page.total = counts(all)
    local q = (page.search:GetText() or ""):lower()
    page.toggle.SetLabel(CW.showMissing and T("Hide not collected") or T("Show not collected"))
    local fav, got, missing = {}, {}, {}
    for _, e in ipairs(all) do
        if matches(e, q) then
            if e.collected and e.favorite then fav[#fav + 1] = e
            elseif e.collected then got[#got + 1] = e
            elseif CW.showMissing or q ~= "" then missing[#missing + 1] = e end
        end
    end
    local byName = function(a, b) return a.name:lower() < b.name:lower() end
    table.sort(fav, byName)
    table.sort(got, byName)
    table.sort(missing, byName)
    -- Nothing picked yet (or it's gone): the first one.
    local keep
    for _, e in ipairs(all) do if e.key == CW.picked[id] then keep = true; break end end
    if not keep then
        local first = fav[1] or got[1] or missing[1]
        CW.picked[id] = first and first.key or nil
    end
    local s = page.stack
    s:Begin()
    local cap = CW.cap[id] or CW.CAP
    local n = 0
    local function group(label, list)
        if #list == 0 then return end
        s:Section(label, { value = tostring(#list) })
        for _, e in ipairs(list) do
            n = n + 1
            if n > cap then return end
            line(s, id, e)
        end
    end
    group(T("Favorites"), fav)
    group(T("Collected"), got)
    group(T("Not collected"), missing)
    local rest = #fav + #got + #missing - cap
    if rest > 0 then
        s:Section(string.format(T("%d more: search to narrow the list"), rest), { action = { text = T("Show more"),
            onClick = function()
                CW.cap[id] = cap + CW.STEP
                CW.Relist(id)
            end } })
    elseif #fav + #got + #missing == 0 then
        s:Text(T("Nothing found."), { color = INK.OFF })
    end
    s:End()
    if CW.frame and CW.frame.current == id then CW.Header() end
    CW.PaintCard(id)
end

local function listBuild(page, id)
    local search = W.Input(page, { search = true, hint = T("Search …"), height = 28,
        onChange = function()
            CW.cap[id] = nil
            if CW.frame and CW.frame.current == id then CW.Relist(id, true) end
        end })
    search:SetPoint("TOPLEFT", page, "TOPLEFT", Parts.EDGE, -12)
    search:SetWidth(CW.LIST - Parts.EDGE * 2 - 4)
    page.search = search
    local toggle = W.Link(page, SIZE.small)
    toggle:SetPoint("TOPLEFT", search, "BOTTOMLEFT", 2, -6)
    toggle:SetScript("OnClick", function()
        CW.showMissing = not CW.showMissing
        local char = DUI.DB and DUI.DB.Character and DUI.DB.Character()
        local db = type(char) == "table" and char.blastaCollectionsWindow
        if type(db) == "table" then db.showMissing = CW.showMissing end
        for _, k in ipairs(ORDER) do CW.cap[k] = nil end
        CW.Relist(id, true)
    end)
    page.toggle = toggle
    local list = CreateFrame("Frame", nil, page)
    list:SetPoint("TOPLEFT", page, "TOPLEFT", 0, 0)
    list:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", 0, 0)
    list:SetWidth(CW.LIST)
    list.win = page.win
    page.stack = Parts.Stack(list, { top = 70, bottom = 12 })
    page.stack.wide = CW.LIST - Parts.EDGE * 2
    buildCard(page)
end

-- ---------------------------------------------------------------------
-- Appearances: the slot icons along the top, the class (and for weapons the
-- kind) to show, and a grid of models wearing each collected appearance,
-- page by page, as the game's wardrobe draws them (TransmogUtil's model
-- setup and cameras, Blizzard_TransmogShared, loaded with the game's window).
-- ---------------------------------------------------------------------
local WR = { COLS = 8, ROWS = 3, GAP = 10, TOP = 58, BOTTOM = 46,
    SLOTS = { "HEADSLOT", "SHOULDERSLOT", "BACKSLOT", "CHESTSLOT", "SHIRTSLOT", "TABARDSLOT", "WRISTSLOT", false,
        "HANDSSLOT", "WAISTSLOT", "LEGSSLOT", "FEETSLOT", false, "MAINHANDSLOT", "SECONDARYHANDSLOT", "RANGEDSLOT" },
    ICON = 30, SLOT_GAP = 4, GROUP_GAP = 14 }
CW.Wardrobe = WR
G["Page %d / %d"] = "Seite %d / %d"
G["All classes"] = G["All classes"] or "Alle Klassen"
G["No appearances collected here yet."] = "Hier sind noch keine Vorlagen gesammelt."
G["%d appearances"] = "%d Vorlagen"
G["%d sources"] = "%d Quellen"

function WR.ready()
    return type(TransmogUtil) == "table" and type(TransmogUtil.GetTransmogLocation) == "function"
        and api("C_TransmogCollection", "GetCategoryAppearances") ~= nil and Enum and Enum.TransmogType ~= nil
end

local function locationOf(slot)
    return call(TransmogUtil.GetTransmogLocation, slot, Enum.TransmogType.Appearance, false)
end

-- The kinds of weapon a weapon slot takes, by the game's categories.
local function weaponKinds(loc)
    local out = {}
    for id = 1, 64 do
        local name, isWeapon, _, main, off, ranged = call(C_TransmogCollection.GetCategoryInfo, id)
        name = plain(name)
        if type(name) == "string" and isWeapon then
            if (loc:IsMainHand() and main) or (loc:IsOffHand() and off) or (loc.IsRangedSlot and loc:IsRangedSlot() and ranged) then
                out[#out + 1] = { id = id, name = name }
            end
        end
    end
    return out
end

function WR.Category(loc)
    local armor = loc.GetArmorCategoryID and loc:GetArmorCategoryID()
    if armor then return armor, false end
    local kinds = weaponKinds(loc)
    WR.kinds = kinds
    local want = WR.weapon and WR.weapon[loc:GetSlotName()]
    for _, k in ipairs(kinds) do if k.id == want then return want, true end end
    return kinds[1] and kinds[1].id, true
end

-- One model tile: black like the game's, a 1 px edge in DaylightUI's grey (the
-- accent when hovered).
local function makeTile(parent)
    local ok, m = pcall(CreateFrame, "DressUpModel", nil, parent)
    if not ok or type(m) ~= "table" then return nil end
    m.back = fill(m, "BACKGROUND", { 0, 0, 0, 1 })
    m.back:SetAllPoints(m)
    m.edge = {}
    for _, side in ipairs({ "TOP", "BOTTOM", "LEFT", "RIGHT" }) do
        local t = fill(m, "OVERLAY", { 0.23, 0.23, 0.26, 1 })
        if side == "TOP" or side == "BOTTOM" then
            t:SetHeight(1); t:SetPoint(side .. "LEFT", m, side .. "LEFT"); t:SetPoint(side .. "RIGHT", m, side .. "RIGHT")
        else
            t:SetWidth(1); t:SetPoint("TOP" .. side, m, "TOP" .. side); t:SetPoint("BOTTOM" .. side, m, "BOTTOM" .. side)
        end
        m.edge[#m.edge + 1] = t
    end
    if m.SetAutoDress then m:SetAutoDress(false) end
    if m.SetLight and CreateVector3D and CreateColor then
        pcall(m.SetLight, m, true, { omnidirectional = false, point = CreateVector3D(-1, 1, -1), ambientIntensity = 1.05,
            ambientColor = CreateColor(1, 1, 1), diffuseIntensity = 0, diffuseColor = CreateColor(1, 1, 1) })
    end
    m:EnableMouse(true)
    m:SetScript("OnModelLoaded", function(self) if self.cameraID then pcall(Model_ApplyUICamera, self, self.cameraID) end end)
    m:SetScript("OnEnter", function(self)
        local r, g, b = 1, 1, 1
        if Style.Accent then r, g, b = Style.Accent() end
        for _, t in ipairs(self.edge) do t:SetVertexColor(r, g, b, 1) end
        WR.Tip(self)
    end)
    m:SetScript("OnLeave", function(self)
        for _, t in ipairs(self.edge) do t:SetVertexColor(0.23, 0.23, 0.26, 1) end
        if GameTooltip:IsOwned(self) then GameTooltip:Hide() end
    end)
    m:SetScript("OnMouseUp", function(self)
        local link = self.source and self.source.link
        if link and type(HandleModifiedItemClick) == "function" then HandleModifiedItemClick(link) end
    end)
    m:SetScript("OnMouseWheel", function(_, delta) WR.Turn(-delta) end)
    m:EnableMouseWheel(true)
    return m
end

-- A visual's source to show: the first collected one (name, quality, link).
local function sourceOf(visual, category, loc)
    local list = call(C_TransmogCollection.GetAppearanceSources, visual, category, loc:GetData())
    if type(list) ~= "table" or #list == 0 then return nil, 0 end
    local pick = list[1]
    for _, s in ipairs(list) do if s.isCollected then pick = s; break end end
    local link
    if pick.sourceID then
        local info = { call(C_TransmogCollection.GetAppearanceSourceInfo, pick.sourceID) }
        link = plain(info[6])
    end
    return { id = pick.sourceID, name = plain(pick.name), quality = plain(pick.quality), link = link }, #list
end

function WR.Tip(m)
    local s = m.source
    if not s then return end
    GameTooltip:SetOwner(m, "ANCHOR_RIGHT")
    local c = s.quality and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[s.quality]
    GameTooltip:SetText(s.name or "?", c and c.r or 1, c and c.g or 1, c and c.b or 1)
    if (m.sources or 0) > 1 then GameTooltip:AddLine(string.format(T("%d sources"), m.sources), INK.LABEL[1], INK.LABEL[2], INK.LABEL[3]) end
    GameTooltip:Show()
end

-- Dress a tile as the game's wardrobe does for the slot, then put the look on.
local function dress(m, slot, isWeapon, visual, source)
    local setup = TransmogUtil.GetWardrobeModelSetupData and TransmogUtil.GetWardrobeModelSetupData(slot)
    if isWeapon then
        if m.SetItemAppearance then m:SetItemAppearance(visual) end
        return
    end
    if m.slotSet ~= slot then
        m.slotSet = slot
        if setup then
            if m.SetUseTransmogSkin then m:SetUseTransmogSkin(TransmogUtil.GetUseTransmogSkin(slot)) end
            if m.SetUseTransmogChoices then m:SetUseTransmogChoices(setup.useTransmogChoices) end
            if m.SetObeyHideInTransmogFlag then m:SetObeyHideInTransmogFlag(setup.obeyHideInTransmogFlag) end
        end
        local native = PlayerUtil and PlayerUtil.ShouldUseNativeFormInModelScene and PlayerUtil.ShouldUseNativeFormInModelScene()
        m:SetUnit("player", false, native)
        if setup and setup.slots then
            for s, equip in pairs(setup.slots) do
                if equip then
                    local gear = TransmogUtil.GetWardrobeModelSetupGearData(s)
                    if gear then m:TryOn(gear) end
                end
            end
        end
        if m.SetKeepModelOnHide then m:SetKeepModelOnHide(true) end
    elseif m.shownSlotID then
        m:UndressSlot(m.shownSlotID)
    end
    if source and source.id then m:TryOn(source.id) end
end

local function classes()
    local keys, values = { 0 }, { [0] = T("All classes") }
    local n = type(GetNumClasses) == "function" and GetNumClasses() or 0
    for i = 1, n do
        local name, _, id = call(GetClassInfo, i)
        if name and id then keys[#keys + 1] = id; values[id] = name end
    end
    return keys, values
end

function WR.Build(page)
    WR.page = page
    WR.slot = WR.slot or "HEADSLOT"
    WR.at = 1
    WR.weapon = WR.weapon or {}
    -- Class first, like the game's, then the slots.
    local class = W.Button(page, "", 28)
    class:SetPoint("TOPLEFT", page, "TOPLEFT", Parts.EDGE, -14)
    class:SetWidth(150)
    class:SetScript("OnClick", function(self)
        local keys, values = classes()
        W.OpenMenu(self, keys, values, call(C_TransmogCollection.GetClassFilter) or 0, function(k)
            call(C_TransmogCollection.SetClassFilter, k)
            WR.at = 1
            C_Timer.After(0.1, function() WR.Paint() end)
        end)
    end)
    page.class = class
    page.slots = {}
    local x = 0
    local bar = CreateFrame("Frame", nil, page)
    bar:SetPoint("LEFT", class, "RIGHT", 16, 0)
    bar:SetSize(10, WR.ICON + 2)
    for _, slot in ipairs(WR.SLOTS) do
        if slot == false then
            x = x + WR.GROUP_GAP - WR.SLOT_GAP
        else
            local loc = locationOf(slot)
            if loc then
                local b = CreateFrame("Button", nil, bar)
                b:SetSize(WR.ICON + 2, WR.ICON + 2)
                b:SetPoint("LEFT", bar, "LEFT", x, 0)
                b.edge = fill(b, "BACKGROUND", { 0.23, 0.23, 0.26, 1 })
                b.edge:SetAllPoints(b)
                b.icon = b:CreateTexture(nil, "ARTWORK")
                b.icon:SetPoint("TOPLEFT", b, "TOPLEFT", 1, -1)
                b.icon:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -1, 1)
                b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                b.slot, b.loc = slot, loc
                b:SetScript("OnClick", function()
                    WR.slot, WR.at = slot, 1
                    WR.Paint()
                end)
                b:SetScript("OnEnter", function(self)
                    GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
                    GameTooltip:SetText(_G[slot] or slot, 1, 1, 1)
                    GameTooltip:Show()
                end)
                b:SetScript("OnLeave", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
                page.slots[#page.slots + 1] = b
                x = x + WR.ICON + 2 + WR.SLOT_GAP
            end
        end
    end
    bar:SetWidth(math.max(10, x))
    -- The weapon kind, for weapon slots.
    local kind = W.Button(page, "", 28)
    kind:SetPoint("TOPRIGHT", page, "TOPRIGHT", -Parts.EDGE, -14)
    kind:SetWidth(150)
    kind:SetScript("OnClick", function(self)
        local keys, values = {}, {}
        for _, k in ipairs(WR.kinds or {}) do keys[#keys + 1] = k.id; values[k.id] = k.name end
        if #keys == 0 then return end
        W.OpenMenu(self, keys, values, WR.cat, function(k)
            WR.weapon[WR.slot] = k
            WR.at = 1
            WR.Paint()
        end)
    end)
    page.kind = kind
    -- The grid.
    page.grid = CreateFrame("Frame", nil, page)
    page.grid:SetPoint("TOPLEFT", page, "TOPLEFT", Parts.EDGE, -WR.TOP)
    page.grid:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", -Parts.EDGE, WR.BOTTOM)
    page.grid:EnableMouseWheel(true)
    page.grid:SetScript("OnMouseWheel", function(_, delta) WR.Turn(-delta) end)
    page.tiles = {}
    page.none = Style.Text(page, SIZE.body, "CENTER")
    page.none:SetPoint("CENTER", page.grid, "CENTER", 0, 0)
    page.none:SetText(T("No appearances collected here yet."))
    if Style.InkText then Style.InkText(page.none, "LABEL") end
    -- Pages.
    page.prev = W.Button(page, "<", 26)
    page.prev:SetWidth(30)
    page.next = W.Button(page, ">", 26)
    page.next:SetWidth(30)
    page.pageText = Style.Text(page, SIZE.body, "CENTER")
    page.pageText:SetPoint("BOTTOM", page, "BOTTOM", -40, 18)
    page.prev:SetPoint("LEFT", page.pageText, "RIGHT", 14, 0)
    page.next:SetPoint("LEFT", page.prev, "RIGHT", 6, 0)
    page.prev:SetScript("OnClick", function() WR.Turn(-1) end)
    page.next:SetScript("OnClick", function() WR.Turn(1) end)
end

-- A slot's icon in color: what you wear there, else one of your collected
-- looks for it, else the game's grey empty-slot picture.
function WR.SlotIcon(b)
    local slotID, empty = call(GetInventorySlotInfo, b.slot)
    local worn = slotID and call(GetInventoryItemTexture, "player", slotID)
    if worn then return worn, true end
    local loc = b.loc
    local cat = loc and loc.GetArmorCategoryID and loc:GetArmorCategoryID()
    if not cat and loc then
        local kinds = weaponKinds(loc)
        cat = kinds[1] and kinds[1].id
    end
    local list = cat and call(C_TransmogCollection.GetCategoryAppearances, cat, loc:GetData())
    for _, v in ipairs(type(list) == "table" and list or {}) do
        if v.isCollected and not v.isHideVisual then
            local sources = call(C_TransmogCollection.GetAppearanceSources, v.visualID, cat, loc:GetData())
            local first = type(sources) == "table" and sources[1]
            if first and first.sourceID then
                local _, _, _, icon = call(C_TransmogCollection.GetAppearanceSourceInfo, first.sourceID)
                if icon then return icon, true end
            end
        end
    end
    return empty, false
end

function WR.Turn(step)
    local pages = WR.pages or 1
    local to = math.max(1, math.min(pages, (WR.at or 1) + step))
    if to == WR.at then return end
    WR.at = to
    WR.Paint(true)
end

-- The tiles' size for the grid's room.
local function layTiles(page)
    local w, h = page.grid:GetWidth(), page.grid:GetHeight()
    if not (type(w) == "number" and w > 0) then w = CW.W - Parts.EDGE * 2 end
    if not (type(h) == "number" and h > 0) then h = CW.H - 120 - WR.TOP - WR.BOTTOM end
    local tw = math.floor((w - (WR.COLS - 1) * WR.GAP) / WR.COLS)
    local th = math.floor((h - (WR.ROWS - 1) * WR.GAP) / WR.ROWS)
    -- The game's tiles are 3:4; keep that, centered in the room.
    th = math.min(th, math.floor(tw * 4 / 3))
    tw = math.min(tw, math.floor(th * 3 / 4))
    local left = math.floor((w - (WR.COLS * tw + (WR.COLS - 1) * WR.GAP)) / 2)
    for i = 1, WR.COLS * WR.ROWS do
        local m = page.tiles[i]
        if not m then
            m = makeTile(page.grid)
            if not m then return end
            page.tiles[i] = m
        end
        local col, row = (i - 1) % WR.COLS, math.floor((i - 1) / WR.COLS)
        m:SetSize(tw, th)
        m:ClearAllPoints()
        m:SetPoint("TOPLEFT", page.grid, "TOPLEFT", left + col * (tw + WR.GAP), -row * (th + WR.GAP))
    end
end

-- turn: only the page changed (keep the list).
function WR.Paint(turn)
    local page = WR.page
    if not (page and page:IsShown()) then return end
    local loc = locationOf(WR.slot)
    if not loc then return end
    for _, b in ipairs(page.slots) do
        if not turn or not b.painted then
            local tex, color = WR.SlotIcon(b)
            b.icon:SetTexture(tex)
            b.icon:SetDesaturated(false)
            b.icon:SetAlpha(color and 1 or 0.7)
            b.painted = true
        end
        local on = b.slot == WR.slot
        if on and Style.PaintAccent then Style.PaintAccent(b.edge, 1) else b.edge:SetVertexColor(0.23, 0.23, 0.26, 1) end
    end
    local keys, values = classes()
    local cf = call(C_TransmogCollection.GetClassFilter) or 0
    page.class.text:SetText(values[cf] or values[0])
    local cat, isWeapon = WR.Category(loc)
    WR.cat = cat
    page.kind:SetShown(isWeapon and #(WR.kinds or {}) > 0)
    if isWeapon then
        for _, k in ipairs(WR.kinds or {}) do if k.id == cat then page.kind.text:SetText(k.name) end end
    end
    if not turn then
        local list = cat and call(C_TransmogCollection.GetCategoryAppearances, cat, loc:GetData()) or nil
        local out = {}
        for _, v in ipairs(type(list) == "table" and list or {}) do
            if v.isCollected and not v.isHideVisual then out[#out + 1] = v end
        end
        table.sort(out, function(a, b)
            local ua, ub = a.uiOrder or 0, b.uiOrder or 0
            if ua ~= ub then return ua > ub end
            return (a.visualID or 0) > (b.visualID or 0)
        end)
        WR.list = out
    end
    local list = WR.list or {}
    local per = WR.COLS * WR.ROWS
    WR.pages = math.max(1, math.ceil(#list / per))
    WR.at = math.min(WR.at or 1, WR.pages)
    page.pageText:SetText(string.format(T("Page %d / %d"), WR.at, WR.pages))
    if page.prev.SetOff then page.prev.SetOff(WR.at <= 1) end
    if page.next.SetOff then page.next.SetOff(WR.at >= WR.pages) end
    page.have, page.total = #list, nil
    CW.Header()
    page.none:SetShown(#list == 0)
    layTiles(page)
    -- The models want the player's model ready; try again in a moment if not.
    local ready = type(IsUnitModelReadyForUI) ~= "function" or IsUnitModelReadyForUI("player")
    if not ready then
        C_Timer.After(0.5, function() WR.Paint(true) end)
    end
    local variation = TransmogUtil.GetCameraVariation and call(TransmogUtil.GetCameraVariation, loc) or nil
    local slotID = loc.GetSlotID and loc:GetSlotID()
    for i = 1, per do
        local m = page.tiles[i]
        local v = list[(WR.at - 1) * per + i]
        if m then
            if v and ready then
                m:Show()
                local source, n = sourceOf(v.visualID, cat, loc)
                m.source, m.sources = source, n
                local camera = call(C_TransmogCollection.GetAppearanceCameraID, v.visualID, variation)
                if isWeapon then m.slotSet = nil end
                pcall(dress, m, WR.slot, isWeapon, v.visualID, source)
                m.shownSlotID = slotID
                m.cameraID = camera
                if camera then pcall(Model_ApplyUICamera, m, camera) end
                if m:IsMouseOver() then WR.Tip(m) end
            else
                m:Hide()
                m.source = nil
            end
        end
    end
end

local PAGES = {}
for _, id in ipairs(ORDER) do
    PAGES[id] = { Build = function(page) listBuild(page, id) end, Fill = function(page) listFill(page, id) end }
end
PAGES.appearances = { Build = function(page) WR.Build(page) end, Fill = function() C_Timer.After(0, function() WR.Paint() end) end }

-- ---------------------------------------------------------------------
-- The window
-- ---------------------------------------------------------------------
CW.page = "mounts"

function CW.Header()
    local f = CW.frame
    if not f then return end
    local page = f.pages[f.current]
    local sub = ""
    if page and page.total then sub = string.format(T("%d / %d collected"), page.have or 0, page.total)
    elseif page and page.have then sub = string.format(T("%d appearances"), page.have) end
    Win.SetTitle(f, COLLECTIONS or T("Account collections"), nil, sub)
end

-- Click an entry: it's picked and shown on the right (the list stays put).
function CW.Pick(id, k, keep)
    if CW.picked[id] == k and keep then return end
    CW.picked[id] = k
    local page = CW.frame and CW.frame.pages[id]
    for _, b in ipairs(page and page.stack.used or {}) do
        if b.lineSpec and Parts.PickLine then Parts.PickLine(b, b.stackKey == k) end
    end
    CW.PaintCard(id)
end

-- The list again where it was scrolled to (top, after a new search).
function CW.Relist(id, top)
    local f = CW.frame
    local page = f and f.pages[id]
    if not (page and Win.IsOpen(f)) then return end
    if id == "appearances" then return WR.Paint() end
    local stack = page.stack
    local at = stack:Scrolled()
    DUI.SafeCall(listFill, page, id)
    if not top then stack:ScrollTo(at) end
end

-- Collection events come in bursts: one repaint a moment later.
local waiting
function CW.Refresh()
    if waiting or not (CW.frame and Win.IsOpen(CW.frame)) then return end
    waiting = true
    C_Timer.After(0.2, function()
        waiting = false
        local f = CW.frame
        if f and Win.IsOpen(f) and PAGES[f.current] then CW.Relist(f.current) end
    end)
end

local prepared = {}
function CW.ShowTab(id)
    local f = CW.frame
    if not f then return end
    if id == "appearances" and not f.defs.appearances then
        if f.current then Win.PickTab(f, f.current) end
        return CW.LendGame(APPEARANCES)
    end
    if not f.defs[id] then return end
    if not prepared[id] and KINDS[id] and KINDS[id].prepare then
        prepared[id] = true
        DUI.SafeCall(KINDS[id].prepare)
    end
    CW.HideToy()
    CW.page = id
    Win.PickTab(f, id)
    Win.ShowPage(f, id)
    CW.Header()
end

local function place(f)
    local s = CW.spot and CW.spot.Get()
    if s then return Win.PlaceTop(f, s[1], s[2]) end
    f:ClearAllPoints()
    f:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 16, -116)
end

function CW.Open(id)
    local f = CW.frame
    if not f then return end
    id = id or CW.page
    if not (KINDS[id] and f.defs[id] and shows(id)) then id = CW.First() end
    if not id then return CW.LendGame() end
    if Win.IsOpen(f) then return CW.ShowTab(id) end
    prepared = {}
    place(f)
    CW.ShowTab(id)
    Win.Open(f)
    if CW.follow then Win.Followers.WriteWidth(CW.follow) end
end

-- Close this one; the game's closes its own way.
function CW.Close()
    local f = CW.frame
    if not f then return end
    shut(f)
    local g = Game()
    if g and g:IsShown() and not (InCombatLockdown() and g:IsProtected()) then HideUIPanel(g) end
end

-- The game's window shown (by the button, Shift+P or a link) or hidden, out of
-- sight. It opens on a tab: ours when we have it, else the game's own window.
function CW.Changed(_, shown)
    local f = CW.frame
    if not shown then
        if f and Win.IsOpen(f) then shut(f) end
        return
    end
    -- Ours always opens: on the game's tab when we have it, else where it was last
    -- (the game remembers Appearances too, and would hand every Shift+P to itself).
    local g = Game()
    local tab = g and type(CollectionsJournal_GetTab) == "function" and call(CollectionsJournal_GetTab, g)
    if not CW.frame then
        local ok, err = pcall(CW.Build)
        if not ok then
            if extras.ReportOnce then extras.ReportOnce("CollectionsWindow", err) end
            return CW.LendGame()
        end
    end
    CW.Open(OUR_TAB[tab])
end

function CW.First()
    for _, id in ipairs(ALL) do if CW.frame and CW.frame.defs[id] and shows(id) then return id end end
end

-- The game's window is watched from login; this one is built the first time
-- the game's opens, when the game's collections code is loaded and says which
-- tabs it has.
function CW.Setup()
    if CW.follow then return end
    CW.follow = Win.Follow({ key = "blastaCollections", frames = { collections = Game }, changed = CW.Changed,
        leave = function() return not enabled() end,
        width = function() return CW.W * (CW.frame and CW.frame:GetScale() or 1) end })
end

function CW.Build()
    if CW.frame then return CW.frame end
    local f = Win.New({ name = CW.NAME, escape = false, back = true, w = CW.W, h = CW.H, portrait = true })
    CW.frame = f
    f.onClose = CW.Close
    Win.SetIcon(f, CW.ICON)
    local function db()
        local char = DUI.DB and DUI.DB.Character and DUI.DB.Character()
        if type(char) ~= "table" then return nil end
        if type(char.blastaCollectionsWindow) ~= "table" then char.blastaCollectionsWindow = {} end
        return char.blastaCollectionsWindow
    end
    CW.spot = Win.Spot(f, db, place)
    local saved = db()
    if saved and saved.showMissing == false then CW.showMissing = false end
    if Win.HeaderIcon and Win.SWAP_ICON then
        Win.HeaderIcon(f, Win.SWAP_ICON, T("The game's collections window"), function() CW.LendGame() end)
    end
    local tabs = {}
    for _, id in ipairs(ALL) do
        if shows(id) then
            Win.AddPage(f, id, { Build = PAGES[id].Build, Fill = PAGES[id].Fill, w = CW.W, h = CW.H })
            Win.Build(f, id)
            tabs[#tabs + 1] = { id = id, text = T(KINDS[id] and KINDS[id].title or "Appearances") }
        end
    end
    -- No wardrobe of ours (the game's code didn't load as expected): its tab opens the game's.
    if not f.defs.appearances then tabs[#tabs + 1] = { id = "appearances", text = T("Appearances") } end
    Win.Tabs(f, tabs, function(id) CW.ShowTab(id) end)
    Win.Drag(f, { save = function(x, y) if CW.spot then CW.spot.Save(x, y) end end,
        reset = function() if CW.spot then CW.spot.Reset() end end })
    for _, e in ipairs({ "COMPANION_UPDATE", "COMPANION_LEARNED", "NEW_MOUNT_ADDED", "MOUNT_JOURNAL_USABILITY_CHANGED",
        "MOUNT_JOURNAL_SEARCH_UPDATED", "PET_JOURNAL_LIST_UPDATE", "NEW_PET_ADDED", "TOYS_UPDATED", "NEW_TOY_ADDED",
        "HEIRLOOMS_UPDATED", "HEIRLOOM_UPGRADE_TARGETING_CHANGED", "PLAYER_MOUNT_DISPLAY_CHANGED",
        "TRANSMOG_COLLECTION_UPDATED", "TRANSMOG_COLLECTION_SOURCE_ADDED" }) do
        DUI.RegisterEvent(e, CW.Refresh)
    end
    -- A fight: the toy's secure button comes off the window at once (still allowed
    -- as the fight starts), and goes back after.
    DUI.RegisterEvent("PLAYER_REGEN_DISABLED", function()
        local b = CW.toy
        if b then b:ClearAllPoints(); b:Hide(); b.under = nil end
    end)
    DUI.RegisterEvent("PLAYER_REGEN_ENABLED", function()
        local fr = CW.frame
        if fr and Win.IsOpen(fr) and fr.current == "toys" then CW.PaintCard("toys") end
    end)
    return f
end

DUI.On("Login", function()
    if not enabled() then return end
    local ok, err = pcall(CW.Setup)
    if not ok and extras.ReportOnce then extras.ReportOnce("CollectionsWindow", err) end
end)

extras.Loaded("CollectionsWindow")
