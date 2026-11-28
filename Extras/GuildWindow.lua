-- SPDX-License-Identifier: GPL-3.0-or-later
-- Blasta's guild window: a DaylightUI window (DUI.Win, built like DaylightUI's
-- own Friends window) in place of the game's guild and communities window,
-- for the guild. Three tabs:
--   Chat        the guild chat, grouped by who wrote it, with the members
--               online beside it and a box to write in;
--   Members     everyone, online first, with level, zone, rank and note;
--   Info        the message of the day and the guild information.
-- The game's window still runs its own: J and the micro button open it, and
-- it is parked out of sight (Win.Follow) while this one shows in its place
-- and closes with it. The header's swap icon shows the game's window instead
-- for a while (communities, ranks, officer tools). In a fight, without a
-- guild, or with the switch off, the game's window shows as itself. Nothing of
-- the game's code is changed.
local ADDON, extras = ...
local DUI = DaylightUI
local Win, Style, W = DUI and DUI.Win, DUI and DUI.Style, DUI and DUI.Widgets
local Parts = Win and Win.Parts
if not (Win and Win.New and Win.Follow and Win.Followers and Win.Tabs and Win.AddPage and Win.Spot and Parts
    and Parts.Stack and Parts.Footer and Style and Style.INK and W and W.Input and W.Button and W.Link
    and W.OpenMenu and W.Prompt and C_Timer) then return end

local key = "guildWindow"
local function enabled() return DUI:Get(ADDON, key) ~= false and DUI:Get(ADDON, "blastaWindows") ~= false end
local T = extras.Translate
local G = extras.German
G["Guild window"] = "Gildenfenster"
G["Guild"] = G["Guild"] or "Gilde"
G["Blasta guild window (test)"] = "Blasta-Gildenfenster (Test)"
G["J opens Blasta's own guild window in DaylightUI's look: the guild chat grouped by who wrote it, with the members online beside it, all members with level, zone, rank and note, and the guild's info. The icon in its header opens the game's window for communities and officer tools. Needs a reload."] =
    "J öffnet Blastas eigenes Gildenfenster im DaylightUI-Look: den Gildenchat nach Schreibern gruppiert, mit den Mitgliedern online daneben, alle Mitglieder mit Stufe, Zone, Rang und Notiz, und die Gildeninfos. Das Symbol in seiner Kopfzeile öffnet das Fenster des Spiels für Communitys und Offizierswerkzeuge. Braucht ein Neuladen."
G["Chat"] = G["Chat"] or "Chat"
G["Members"] = "Mitglieder"
G["Info"] = G["Info"] or "Info"
G["Write to the guild …"] = "Nachricht an die Gilde …"
G["Search members …"] = "Mitglieder suchen …"
G["Online"] = G["Online"] or "Online"
G["Offline"] = G["Offline"] or "Offline"
G["Show offline"] = "Offline zeigen"
G["Hide offline"] = "Offline ausblenden"
G["All members"] = "Alle Mitglieder"
G["Invite member"] = "Mitglied einladen"
G["Name of the character to invite:"] = "Name des Charakters, der eingeladen werden soll:"
G["Whisper"] = G["Whisper"] or "Flüstern"
G["Invite to group"] = "In Gruppe einladen"
G["Message of the day"] = "Nachricht des Tages"
G["Guild information"] = "Gildeninformationen"
G["No message of the day."] = "Keine Nachricht des Tages."
G["No guild information."] = "Keine Gildeninformationen."
G["%s online"] = G["%s online"] or "%s online"
G["Today"] = G["Today"] or "Heute"
G["Yesterday"] = G["Yesterday"] or "Gestern"
G["The game's guild window"] = "Gildenfenster des Spiels"
G["Communities, ranks, the guild log and officer tools."] = "Communitys, Ränge, Gildenprotokoll und Offizierswerkzeuge."
G["%d min ago"] = "vor %d Min."
G["%d h ago"] = "vor %d Std."
G["%d d ago"] = "vor %d Tg."
G["%d mo ago"] = "vor %d Mon."
G["%d y ago"] = "vor %d J."
G["No guild chat yet."] = "Noch kein Gildenchat."
G["Sort: %s"] = "Sortieren: %s"
G["Name"] = G["Name"] or "Name"
G["Class"] = G["Class"] or "Klasse"
G["Level"] = G["Level"] or "Stufe"
G["Zone"] = G["Zone"] or "Gebiet"
G["Rank"] = G["Rank"] or "Rang"
G["Note"] = G["Note"] or "Notiz"
G["Officer note"] = "Offiziersnotiz"
G["Away"] = G["Away"] or "Abwesend"
G["Busy"] = G["Busy"] or "Beschäftigt"
G["Last online %s"] = "Zuletzt online %s"
G["Edit note"] = "Notiz bearbeiten"
G["Edit officer note"] = "Offiziersnotiz bearbeiten"
G["Note for %s:"] = "Notiz für %s:"
G["Officer note for %s:"] = "Offiziersnotiz für %s:"
G["a while ago"] = "vor einer Weile"
extras.GuildWindowGroup = { label = "Guild window", items = {
    { type = "toggle", key = key, label = "Blasta guild window (test)", blastaSince = "2.4.2", reload = true,
        disabled = function() return DUI:Get(ADDON, "blastaWindows") == false end,
        desc = "J opens Blasta's own guild window in DaylightUI's look: the guild chat grouped by who wrote it, with the members online beside it, all members with level, zone, rank and note, and the guild's info. The icon in its header opens the game's window for communities and officer tools. Needs a reload." },
} }

local INK, SIZE = Style.INK, Style.SIZE
local secret = DUI.IsSecret or function(v) return issecretvalue ~= nil and issecretvalue(v) == true end
local function plain(v) if not secret(v) then return v end end
local function hex(c)
    return string.format("%02x%02x%02x", math.floor(c[1] * 255 + .5), math.floor(c[2] * 255 + .5), math.floor(c[3] * 255 + .5))
end

local GW = { W = 780, H = 540, COL = 250, NAME = "DaylightBlastaGuild",
    ICON = "Interface\\Icons\\INV_Shirt_GuildTabard_01",
    GROUP_GAP = 300,   -- seconds: a writer's next message after this gets their name again
    HISTORY = 120 }    -- messages read back when the chat opens
extras.GuildWindow = GW
-- The card beside a list for the picked member: DaylightUI's own (its Friends
-- window's), which widens the window to make room. Per page: chat, members.
GW.Detail = DUI.Social and DUI.Social.Detail
GW.picked, GW.side = {}, {}
GW.SORTS = { "name", "class", "level", "rank" }

local function Game()
    local g = _G.CommunitiesFrame
    return type(g) == "table" and g or nil
end

local function inGuild() return type(IsInGuild) == "function" and IsInGuild() == true end

-- ---------------------------------------------------------------------
-- Data: the roster
-- ---------------------------------------------------------------------
local function classInk(token)
    local c = token and RAID_CLASS_COLORS and RAID_CLASS_COLORS[token]
    if c then return { c.r, c.g, c.b } end
    return INK.TEXT
end

local CLASS_FILE = "Interface\\Glues\\CharacterCreate\\UI-CharacterCreate-Classes"
-- A class's icon as file, l, r, t, b: DaylightUI's pick (the unit frames' class icon
-- style) when it has one, else the game's. Zoomed past the art's own frame, so
-- the line's 1 px edge is the only border.
GW.ZOOM = 0.09   -- of the icon's width, cut from each side
local function classArt(token)
    if not token then return nil end
    local file, l, r, t, b
    if DUI.ClassIcon then
        local ok, f1, l1, r1, t1, b1 = pcall(DUI.ClassIcon, token)
        if ok and f1 then file, l, r, t, b = f1, l1, r1, t1, b1 end
    end
    if not file then
        local c = CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[token]
        if not c then return nil end
        file, l, r, t, b = CLASS_FILE, c[1], c[2], c[3], c[4]
    end
    l, r, t, b = l or 0, r or 1, t or 0, b or 1
    local zx, zy = (r - l) * GW.ZOOM, (b - t) * GW.ZOOM
    return file, l + zx, r - zx, t + zy, b - zy
end

-- Round: the icon fills the line's icon square under a circle mask, and the
-- square's grey edge is left out. Only member lines live in this window's lists.
GW.ROUND_MASK = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
local function makeRound(b)
    if b.blastaRound or not (b.edge and b.icon and b.CreateMaskTexture) then return end
    b.blastaRound = true
    b.edge:SetAlpha(0)
    b.icon:ClearAllPoints()
    b.icon:SetAllPoints(b.edge)
    local mask = b:CreateMaskTexture()
    mask:SetTexture(GW.ROUND_MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    mask:SetAllPoints(b.icon)
    b.icon:AddMaskTexture(mask)
    b.blastaMask = mask
end

local function classIcon(b, token)
    makeRound(b)
    local file, l, r, t, bt = classArt(token)
    if file then
        b.icon:SetTexture(file)
        b.icon:SetTexCoord(l, r, t, bt)
    else
        b.icon:SetTexture(nil)
    end
end

local function ago(i)
    if type(GetGuildRosterLastOnline) ~= "function" then return nil end
    local ok, y, mo, d, h = pcall(GetGuildRosterLastOnline, i)
    if not ok then return nil end
    y, mo, d, h = plain(y), plain(mo), plain(d), plain(h)
    if type(y) == "number" and y > 0 then return string.format(T("%d y ago"), y) end
    if type(mo) == "number" and mo > 0 then return string.format(T("%d mo ago"), mo) end
    if type(d) == "number" and d > 0 then return string.format(T("%d d ago"), d) end
    if type(h) == "number" and h > 0 then return string.format(T("%d h ago"), h) end
    return nil
end

-- Every member as a table, online first, then by name; and the counts.
local function roster()
    local out = {}
    if type(GetNumGuildMembers) ~= "function" or type(GetGuildRosterInfo) ~= "function" then return out, 0, 0 end
    local total = plain(GetNumGuildMembers()) or 0
    local on = 0
    for i = 1, total do
        local ok, name, rank, rankIndex, level, className, zone, note, officerNote, online, status, class = pcall(GetGuildRosterInfo, i)
        name = ok and plain(name)
        if type(name) == "string" then
            local m = { index = i, full = name, name = Ambiguate and Ambiguate(name, "guild") or name, rank = plain(rank),
                rankIndex = plain(rankIndex), className = plain(className), officerNote = plain(officerNote),
                level = plain(level), zone = plain(zone), note = plain(note), online = plain(online) == true,
                status = plain(status), class = type(plain(class)) == "string" and class:upper() or nil }
            if m.online then on = on + 1 else m.ago = ago(i) end
            out[#out + 1] = m
        end
    end
    local by = GW.sort or "name"
    table.sort(out, function(a, b)
        if a.online ~= b.online then return a.online end
        if by == "class" then
            local ca, cb = a.className or a.class or "", b.className or b.class or ""
            if ca ~= cb then return ca < cb end
        elseif by == "level" then
            local la, lb = tonumber(a.level) or 0, tonumber(b.level) or 0
            if la ~= lb then return la > lb end
        elseif by == "rank" then
            local ra, rb = tonumber(a.rankIndex) or 99, tonumber(b.rankIndex) or 99
            if ra ~= rb then return ra < rb end
        end
        return a.name:lower() < b.name:lower()
    end)
    return out, total, on
end

local function requestRoster()
    if C_GuildInfo and C_GuildInfo.GuildRoster then pcall(C_GuildInfo.GuildRoster)
    elseif type(GuildRoster) == "function" then pcall(GuildRoster) end
end

-- The message of the day and the guild info: the game blocks reading them in a
-- fight, so they're read out of combat only (and from GUILD_MOTD), and the last
-- read is kept for the fight.
local cache = {}
local function readOut(key, fn)
    if not InCombatLockdown() and type(fn) == "function" then
        local ok, v = pcall(fn)
        v = ok and plain(v) or nil
        cache[key] = type(v) == "string" and v or nil
    end
    local v = cache[key]
    return type(v) == "string" and v ~= "" and v or nil
end
local function motd() return readOut("motd", GetGuildRosterMOTD) end
local function guildInfo() return readOut("info", GetGuildInfoText) end
GW.SetMotd = function(text) if type(text) == "string" and not secret(text) then cache.motd = text end end

-- ---------------------------------------------------------------------
-- Member actions
-- ---------------------------------------------------------------------
local function whisper(name)
    if type(ChatFrame_SendTell) == "function" then return ChatFrame_SendTell(name) end
    if type(ChatFrame_OpenChat) == "function" then ChatFrame_OpenChat("/w " .. name .. " ") end
end
local function groupInvite(name)
    local fn = (C_PartyInfo and C_PartyInfo.InviteUnit) or InviteUnit
    if fn then pcall(fn, name) end
end
local function canInvite() return type(CanGuildInvite) == "function" and CanGuildInvite() == true end
local function guildInvite()
    W.Prompt(T("Name of the character to invite:"), "", function(text)
        if type(text) ~= "string" then return end
        text = text:match("^%s*(.-)%s*$")
        if text == "" then return end
        local fn = (C_GuildInfo and C_GuildInfo.Invite) or GuildInvite
        if fn then pcall(fn, text) end
    end)
end

local function memberMenu(owner, m)
    local keys = { "whisper", "group", "game" }
    local values = { whisper = T("Whisper"), group = T("Invite to group"), game = T("The game's guild window") }
    W.OpenMenu(owner, keys, values, nil, function(k)
        if k == "whisper" then whisper(m.full)
        elseif k == "group" then groupInvite(m.full)
        elseif k == "game" then GW.LendGame() end
    end)
end

local function memberSub(m, withNote)
    local bits = {}
    if m.online then
        if m.zone and m.zone ~= "" then bits[#bits + 1] = m.zone end
    elseif m.ago then
        bits[#bits + 1] = m.ago
    end
    if m.rank and m.rank ~= "" then bits[#bits + 1] = m.rank end
    local sub = table.concat(bits, " · ")
    if withNote and m.note and m.note ~= "" then sub = sub .. "   |cff" .. hex(INK.OFF) .. m.note .. "|r" end
    return sub
end

local AWAY, BUSY = 1, 2
local function memberLine(s, m, withNote, where)
    local mark = ""
    if m.online and m.status == AWAY then mark = "  |cff" .. hex(INK.WARN or { .95, .75, .3 }) .. "•|r"
    elseif m.online and m.status == BUSY then mark = "  |cff" .. hex(INK.BAD) .. "•|r" end
    local b = s:Line({ id = "m:" .. m.full, icon = CLASS_FILE, text = m.name .. mark,
        color = m.online and classInk(m.class) or INK.OFF, sub = memberSub(m, withNote),
        subColor = m.online and INK.LABEL or INK.OFF,
        value = m.level and tostring(m.level) or "", valueColor = m.online and INK.VALUE or INK.OFF,
        picked = where ~= nil and GW.picked[where] == m.full,
        onClick = function() if where and GW.Detail then GW.Pick(where, m.full) else whisper(m.full) end end,
        onRightClick = function(btn) memberMenu(btn, m) end })
    classIcon(b, m.class)
    b:SetAlpha(m.online and 1 or 0.6)
    return b
end

-- ---------------------------------------------------------------------
-- The picked member's card
-- ---------------------------------------------------------------------
local function canView(fn)
    local f = (C_GuildInfo and C_GuildInfo[fn]) or _G[fn]
    if type(f) ~= "function" then return false end
    local ok, yes = pcall(f)
    return ok and yes == true
end

local function editNote(m, officer)
    local fn = officer and _G.GuildRosterSetOfficerNote or _G.GuildRosterSetPublicNote
    if type(fn) ~= "function" or not m.index then return end
    local ask = officer and T("Officer note for %s:") or T("Note for %s:")
    W.Prompt(string.format(ask, m.name), (officer and m.officerNote or m.note) or "", function(text)
        if type(text) ~= "string" then return end
        pcall(fn, m.index, text:match("^%s*(.-)%s*$"))
        requestRoster()
    end)
end

local function find(full)
    if not full then return nil end
    for _, m in ipairs((roster())) do if m.full == full then return m end end
end

function GW.Spec(m)
    local rows = {}
    local function add(label, value, color)
        if value and value ~= "" then rows[#rows + 1] = { label = label, value = value, color = color } end
    end
    if m.online then
        local word, ink = T("Online"), INK.GOOD or INK.VALUE
        if m.status == AWAY then word, ink = T("Away"), INK.WARN or { .95, .75, .3 }
        elseif m.status == BUSY then word, ink = T("Busy"), INK.BAD end
        add(nil, word, ink)
    else
        add(nil, string.format(T("Last online %s"), m.ago or T("a while ago")), INK.LABEL)
    end
    add(T("Level"), m.level and tostring(m.level))
    add(T("Class"), m.className, m.class and classInk(m.class) or nil)
    add(T("Zone"), m.zone)
    add(T("Rank"), m.rank)
    add(T("Note"), m.note)
    if canView("CanViewOfficerNote") then add(T("Officer note"), m.officerNote) end
    local buttons = {}
    local full = m.full
    if m.online then
        buttons[#buttons + 1] = { text = T("Whisper"), primary = true, onClick = function() whisper(full) end }
        buttons[#buttons + 1] = { text = T("Invite to group"), onClick = function() groupInvite(full) end }
    end
    if canView("CanEditPublicNote") then
        buttons[#buttons + 1] = { text = T("Edit note"), onClick = function() local x = find(full); if x then editNote(x, false) end end }
    end
    if canView("CanEditOfficerNote") then
        buttons[#buttons + 1] = { text = T("Edit officer note"), onClick = function() local x = find(full); if x then editNote(x, true) end end }
    end
    local file, l, r, t, b = classArt(m.class)
    return { icon = file and { file, l, r, t, b } or nil, blastaZoomed = true, initial = m.name, title = m.name,
        color = m.online and classInk(m.class) or INK.OFF, sub = m.rank, rows = rows, buttons = buttons }
end

-- Paint (or close) the card on a page for its picked member.
function GW.PaintDetail(id)
    local f = GW.frame
    local page = f and f.pages[id]
    if not (page and page.detail) then return end
    local m = find(GW.picked[id])
    if not m then GW.picked[id] = nil end
    DUI.SafeCall(function() page.detail:Set(m and GW.Spec(m) or nil) end)
end

-- Click a member: their card opens; again (or the X of the list) closes it.
function GW.Pick(id, full)
    GW.picked[id] = GW.picked[id] ~= full and full or nil
    local page = GW.frame and GW.frame.pages[id]
    local stack = page and (id == "chat" and page.people or page.stack)
    local want = GW.picked[id] and ("m:" .. GW.picked[id])
    for _, b in ipairs(stack and stack.used or {}) do
        if b.lineSpec and Parts.PickLine then Parts.PickLine(b, b.stackKey == want) end
    end
    GW.PaintDetail(id)
end

-- The window makes room for the card on its right, or gives it back.
function GW.Width(id) return GW.W + ((GW.side[id] and GW.Detail) and GW.Detail.SPAN or 0) end
function GW.SetSide(id, on)
    on = on == true
    if (GW.side[id] == true) == on then return end
    GW.side[id] = on or nil
    local f = GW.frame
    if not f then return end
    local def = f.defs and f.defs[id]
    if def then def.w = GW.Width(id) end
    if f.current ~= id then return end
    f.goalW, f.goalH = GW.Width(id), GW.H
    if Win.IsOpen(f) and Win.Feel and Win.Feel.Size then Win.Feel.Size(f, f.goalW, GW.H) else f:SetSize(f.goalW, GW.H) end
    if Win.Room and Win.Room.Changed then Win.Room.Changed(f) end
    if GW.follow then Win.Followers.WriteWidth(GW.follow) end
end

local function makeDetail(page, id, fit)
    if not GW.Detail then return end
    page.detail = GW.Detail.New(page, { side = function(open) GW.SetSide(id, open) end, fit = fit,
        refill = function() GW.Relist(id) end })
end

-- ---------------------------------------------------------------------
-- Data: the guild chat (the guild's club stream, as the game's window reads it)
-- ---------------------------------------------------------------------
local function guildStream()
    if not (C_Club and C_Club.GetGuildClubId and C_Club.GetStreams) then return nil end
    local ok, club = pcall(C_Club.GetGuildClubId)
    if not ok or not club then return nil end
    local ok2, streams = pcall(C_Club.GetStreams, club)
    if not ok2 or type(streams) ~= "table" then return nil end
    local guildType = Enum and Enum.ClubStreamType and Enum.ClubStreamType.Guild
    for _, st in ipairs(streams) do
        if st.streamType == guildType then return club, st.streamId end
    end
    return club, streams[1] and streams[1].streamId
end

local function dayOf(t) return date("%Y-%m-%d", t) end
local function dayLabel(t)
    local d, now = dayOf(t), time()
    if d == dayOf(now) then return T("Today") end
    if d == dayOf(now - 86400) then return T("Yesterday") end
    return date("%d.%m.%Y", t)
end

-- One chat message as lines: a day line when the day changes, the writer's
-- name and time when they change (or after a while), then the text.
local function addMessage(frame, msg, state)
    if type(msg) ~= "table" or msg.destroyed then return end
    local author = type(msg.author) == "table" and msg.author or {}
    local content = plain(msg.content)
    if type(content) ~= "string" then return end
    local id = type(msg.messageId) == "table" and msg.messageId or {}
    local epoch = plain(id.epoch)
    local t = type(epoch) == "number" and math.floor(epoch / 1000000) or time()
    local raw = plain(author.name)
    local name = type(raw) == "string" and raw or "?"
    if Ambiguate and raw then name = Ambiguate(raw, "guild") end
    local day = dayOf(t)
    if state.day ~= day then
        if state.day then frame:AddMessage(" ") end
        state.day, state.who = day, nil
        frame:AddMessage("|cff" .. hex(INK.LABEL) .. "—   " .. Style.Upper(dayLabel(t)) .. "   —|r")
    end
    if state.who ~= name or (state.at and t - state.at > GW.GROUP_GAP) then
        local classInfo = author.classID and C_CreatureInfo and C_CreatureInfo.GetClassInfo(author.classID)
        local shown = "|cff" .. hex(classInk(classInfo and classInfo.classFile)) .. name .. "|r"
        if raw and type(GetPlayerCommunityLink) == "function" and state.club then
            local ok, link = pcall(GetPlayerCommunityLink, raw, shown, state.club, state.stream, id.epoch, id.position)
            if ok and type(link) == "string" and not secret(link) then shown = (link:gsub("|h%[(.-)%]|h", "|h%1|h")) end
        end
        frame:AddMessage(" ")
        frame:AddMessage(shown .. "   |cff" .. hex(INK.OFF) .. date("%H:%M", t) .. "|r")
        state.who = name
    end
    state.at = t
    local ink = hex(INK.TEXT)
    local text = "|cff" .. ink .. content:gsub("|r", "|r|cff" .. ink) .. "|r"
    if msg.edited and type(COMMUNITIES_CHAT_MESSAGE_EDITED) == "string" then
        text = text .. " |cff" .. hex(INK.OFF) .. COMMUNITIES_CHAT_MESSAGE_EDITED .. "|r"
    end
    frame:AddMessage(text)
end

function GW.FillChat()
    local f = GW.frame
    local chat = f and f.chat
    if not chat then return end
    chat:Clear()
    local club, stream = guildStream()
    local state = { club = club, stream = stream }
    GW.chatState = state
    if not (club and stream and C_Club.GetMessageRanges and C_Club.GetMessagesBefore) then return end
    if C_Club.FocusStream then pcall(C_Club.FocusStream, club, stream) end
    local ok, ranges = pcall(C_Club.GetMessageRanges, club, stream)
    if not ok or type(ranges) ~= "table" or #ranges == 0 then
        if C_Club.RequestMoreMessagesBefore then pcall(C_Club.RequestMoreMessagesBefore, club, stream, nil) end
        chat:AddMessage("|cff" .. hex(INK.OFF) .. T("No guild chat yet.") .. "|r")
        return
    end
    local ok2, list = pcall(C_Club.GetMessagesBefore, club, stream, ranges[#ranges].newestMessageId, GW.HISTORY)
    if not ok2 or type(list) ~= "table" then return end
    for _, msg in ipairs(list) do pcall(addMessage, chat, msg, state) end
    chat:ScrollToBottom()
    if C_Club.AdvanceStreamViewMarker then pcall(C_Club.AdvanceStreamViewMarker, club, stream) end
end

local function newMessage(club, stream, messageId)
    local f, state = GW.frame, GW.chatState
    if not (f and f.chat and state and club == state.club and stream == state.stream) then return end
    local ok, msg = pcall(C_Club.GetMessageInfo, club, stream, messageId)
    if ok and msg then pcall(addMessage, f.chat, msg, state) end
end

local function send(text)
    if type(text) ~= "string" or text:match("^%s*$") then return end
    if C_GuildInfo and C_GuildInfo.CanSpeakInGuildChat and not C_GuildInfo.CanSpeakInGuildChat() then
        if ERR_GUILD_PERMISSIONS and UIErrorsFrame then UIErrorsFrame:AddMessage(ERR_GUILD_PERMISSIONS, 1, .3, .3) end
        return
    end
    local club, stream = guildStream()
    if club and stream and C_Club.SendMessage then
        pcall(C_Club.SendMessage, club, stream, text)
    elseif C_ChatInfo and C_ChatInfo.SendChatMessage then
        C_ChatInfo.SendChatMessage(text, "GUILD")
    elseif SendChatMessage then
        SendChatMessage(text, "GUILD")
    end
end

-- ---------------------------------------------------------------------
-- Pages
-- ---------------------------------------------------------------------
local function peopleFill(page)
    local s = page.people
    local list, total, on = roster()
    s:Begin()
    s:Section(T("Online"), { value = on .. " / " .. total })
    for _, m in ipairs(list) do
        if m.online then memberLine(s, m, false, "chat") end
    end
    if total - on > 0 then
        s:Section(T("Offline"), { value = tostring(total - on),
            action = { text = T("All members"), onClick = function() GW.ShowTab("members") end } })
    end
    s:End()
end

local function chatBuild(page)
    local f = page.win
    -- The members online, in a column on the right.
    local col = CreateFrame("Frame", nil, page)
    col:SetPoint("TOPRIGHT", page, "TOPRIGHT", 0, 0)
    col:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", 0, 0)
    col:SetWidth(GW.COL)
    col.win = f
    page.col = col
    local rule = Parts.Rule(page, true)
    rule:SetPoint("TOPRIGHT", col, "TOPLEFT", 0, -12)
    rule:SetPoint("BOTTOMRIGHT", col, "BOTTOMLEFT", 0, 12)
    page.people = Parts.Stack(col, { top = 12, bottom = 12, side = 12 })
    page.people.wide = GW.COL - 24
    -- The box to write in.
    local input = W.Input(page, { hint = T("Write to the guild …"), height = 32 })
    input:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", Parts.EDGE, 14)
    input:SetPoint("BOTTOMRIGHT", col, "BOTTOMLEFT", -Parts.EDGE, 14)
    input:SetMaxLetters(255)
    input:SetScript("OnEnterPressed", function(self)
        send(self:GetText())
        self:SetText("")
        self:ClearFocus()
    end)
    page.input = input
    -- The chat itself.
    local chat = CreateFrame("ScrollingMessageFrame", nil, page)
    chat:SetPoint("TOPLEFT", page, "TOPLEFT", Parts.EDGE, -10)
    chat:SetPoint("BOTTOMRIGHT", input, "TOPRIGHT", 0, 10)
    chat:SetFont(W.BODY, SIZE.body, "")
    if W.TrackFont then W.TrackFont(chat, W.BODY, SIZE.body) end
    chat:SetShadowOffset(1, -1)
    chat:SetShadowColor(0, 0, 0, 0.6)
    chat:SetJustifyH("LEFT")
    chat:SetSpacing(2)
    chat:SetFading(false)
    chat:SetMaxLines(500)
    chat:SetHyperlinksEnabled(true)
    chat:SetScript("OnHyperlinkClick", function(self, link, text, button)
        if type(SetItemRef) == "function" then SetItemRef(link, text, button, self) end
    end)
    chat:EnableMouseWheel(true)
    chat:SetScript("OnMouseWheel", function(self, delta)
        if delta > 0 then
            if IsShiftKeyDown() then self:ScrollToTop() else self:ScrollUp(); self:ScrollUp() end
        elseif IsShiftKeyDown() then
            self:ScrollToBottom()
        else
            self:ScrollDown(); self:ScrollDown()
        end
    end)
    f.chat = chat
    makeDetail(page, "chat", function(p)
        local room = GW.Detail.SPAN * p
        col:ClearAllPoints()
        col:SetPoint("TOPRIGHT", page, "TOPRIGHT", -room, 0)
        col:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", -room, 0)
    end)
end

local function chatFill(page)
    peopleFill(page)
    GW.FillChat()
end

local function membersBuild(page)
    local search = W.Input(page, { search = true, hint = T("Search members …"), height = 28,
        onChange = function() if GW.frame and GW.frame.current == "members" then GW.Render("members") end end })
    search:SetPoint("TOPLEFT", page, "TOPLEFT", Parts.EDGE, -12)
    search:SetWidth(260)
    page.search = search
    local toggle = W.Link(page, SIZE.small)
    toggle:SetPoint("LEFT", search, "RIGHT", 14, 0)
    toggle:SetScript("OnClick", function()
        GW.showOffline = not GW.showOffline
        GW.Render("members")
    end)
    page.toggle = toggle
    local sort = W.Link(page, SIZE.small)
    sort:SetPoint("LEFT", toggle, "RIGHT", 14, 0)
    sort:SetScript("OnClick", function(self)
        local values = { name = T("Name"), class = T("Class"), level = T("Level"), rank = T("Rank") }
        W.OpenMenu(self, GW.SORTS, values, GW.sort or "name", function(k)
            GW.sort = k
            local char = DUI.DB and DUI.DB.Character and DUI.DB.Character()
            if type(char) == "table" and type(char.blastaGuildWindow) == "table" then char.blastaGuildWindow.sort = k end
            GW.Render("members")
        end)
    end)
    page.sort = sort
    local invite = W.Button(page, T("Invite member"), 26)
    invite:SetPoint("TOPRIGHT", page, "TOPRIGHT", -Parts.EDGE, -13)
    if invite.FitWidth then invite.FitWidth(110) else invite:SetWidth(140) end
    invite:SetScript("OnClick", guildInvite)
    page.invite = invite
    page.stack = Parts.Stack(page, { top = 52, bottom = 12 })
    makeDetail(page, "members", function(p)
        local room = GW.Detail.SPAN * p
        invite:ClearAllPoints()
        invite:SetPoint("TOPRIGHT", page, "TOPRIGHT", -Parts.EDGE - room, -13)
        local st = page.stack
        st.scroll:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", -st.side - room, GW.Detail.REST)
    end)
end

local function matches(m, q)
    if q == "" then return true end
    for _, v in ipairs({ m.name, m.zone, m.rank, m.note }) do
        if type(v) == "string" and v:lower():find(q, 1, true) then return true end
    end
    return false
end

local function membersFill(page)
    local list, total, on = roster()
    local q = (page.search:GetText() or ""):lower()
    page.toggle.SetLabel(GW.showOffline and T("Hide offline") or T("Show offline"))
    local sortWords = { name = T("Name"), class = T("Class"), level = T("Level"), rank = T("Rank") }
    page.sort.SetLabel(string.format(T("Sort: %s"), sortWords[GW.sort or "name"] or T("Name")))
    page.invite:SetShown(canInvite())
    local s = page.stack
    s:Begin()
    s:Section(T("Online"), { value = on .. " / " .. total })
    for _, m in ipairs(list) do
        if m.online and matches(m, q) then memberLine(s, m, true, "members") end
    end
    if GW.showOffline or q ~= "" then
        s:Section(T("Offline"), { value = tostring(total - on) })
        for _, m in ipairs(list) do
            if not m.online and matches(m, q) then memberLine(s, m, true, "members") end
        end
    end
    s:End()
end

local function infoBuild(page)
    page.stack = Parts.Stack(page, { top = 12, bottom = 60 })
    page.foot = Parts.Footer(page)
end

local function infoFill(page)
    local s = page.stack
    local m = motd()
    local info = guildInfo()
    if type(info) ~= "string" or info == "" then info = nil end
    s:Begin()
    s:Section(T("Message of the day"))
    s:Text(m or T("No message of the day."), { color = m and INK.TEXT or INK.OFF })
    s:Section(T("Guild information"))
    s:Text(info or T("No guild information."), { color = info and INK.TEXT or INK.OFF })
    s:End()
    local buttons = {}
    if canInvite() then buttons[#buttons + 1] = { text = T("Invite member"), primary = true, onClick = guildInvite } end
    buttons[#buttons + 1] = { text = T("The game's guild window"), onClick = function() GW.LendGame() end }
    page.foot:Set(buttons)
end

local PAGES = {
    chat = { Build = chatBuild, Fill = chatFill },
    members = { Build = membersBuild, Fill = membersFill },
    info = { Build = infoBuild, Fill = infoFill },
}

-- ---------------------------------------------------------------------
-- The window
-- ---------------------------------------------------------------------
GW.page = "chat"

function GW.Header()
    local f = GW.frame
    if not f then return end
    local name, rank
    if type(GetGuildInfo) == "function" then
        local ok, n, r = pcall(GetGuildInfo, "player")
        if ok then name, rank = plain(n), plain(r) end
    end
    local _, total, on = roster()
    local bits = { string.format(T("%s online"), "|cff" .. hex({ Style.Pop() }) .. on .. "|r") .. " / " .. total }
    if type(rank) == "string" and rank ~= "" then bits[#bits + 1] = rank end
    local m = motd()
    if m then bits[#bits + 1] = m end
    Win.SetTitle(f, name or T("Guild"), nil, table.concat(bits, "   ·   "))
end

function GW.Render(id)
    local f = GW.frame
    if not (f and Win.IsOpen(f)) then return end
    id = id or f.current
    local def, page = PAGES[id], f.pages[id]
    if def and page then DUI.SafeCall(def.Fill, page) end
end

-- The member list of a page again, where it was scrolled to (the chat keeps its place).
function GW.Relist(id)
    local f = GW.frame
    local page = f and f.pages[id]
    if not (page and Win.IsOpen(f)) then return end
    local stack = id == "chat" and page.people or page.stack
    if not stack then return end
    local keep = stack:Scrolled()
    DUI.SafeCall(id == "chat" and peopleFill or membersFill, page)
    stack:ScrollTo(keep)
end

-- Roster events come in bursts: one repaint a moment later. On the chat
-- page only the members column; the chat keeps its place.
local waiting
function GW.Refresh()
    if waiting or not (GW.frame and Win.IsOpen(GW.frame)) then return end
    waiting = true
    C_Timer.After(0.1, function()
        waiting = false
        local f = GW.frame
        if not (f and Win.IsOpen(f)) then return end
        GW.Header()
        if f.current == "info" then GW.Render() else GW.Relist(f.current) end
        GW.PaintDetail(f.current)
    end)
end

function GW.ShowTab(id)
    local f = GW.frame
    if not f then return end
    GW.page = id
    Win.PickTab(f, id)
    Win.ShowPage(f, id)
end

local function place(f)
    local s = GW.spot and GW.spot.Get()
    if s then return Win.PlaceTop(f, s[1], s[2]) end
    f:ClearAllPoints()
    f:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 16, -116)
end

function GW.Open()
    local f = GW.frame
    if not f then return end
    requestRoster()
    GW.Header()
    if Win.IsOpen(f) then return GW.ShowTab(GW.page) end
    place(f)
    GW.ShowTab(GW.page)
    Win.Open(f)
    if GW.follow then Win.Followers.WriteWidth(GW.follow) end
end

local function shut(f)
    local tip = GameTooltip
    local owner = tip and tip:IsShown() and tip:GetOwner()
    while owner do
        if owner == f then tip:Hide(); break end
        owner = owner:GetParent()
    end
    if W.CloseMenu then W.CloseMenu() end
    Win.Close(f)
end

-- Close this one; the game's closes its own way.
function GW.Close()
    local f = GW.frame
    if not f then return end
    shut(f)
    local g = Game()
    if g and g:IsShown() and not (InCombatLockdown() and g:IsProtected()) then HideUIPanel(g) end
end

-- The game's own window for a while: it shows as itself, this one closes. It
-- goes out of sight again once it's closed.
function GW.LendGame()
    local g = Game()
    if not (GW.follow and g) or InCombatLockdown() then return end
    if GW.frame and Win.IsOpen(GW.frame) then shut(GW.frame) end
    if g:IsShown() then
        Win.Followers.Lend(GW.follow, "guild")
    else
        Win.Followers.Release(GW.follow, "guild")
        ShowUIPanel(g)
    end
end

-- The game's window shown or hidden, out of sight.
function GW.Changed(_, shown)
    local f = GW.frame
    if not shown then
        if f and Win.IsOpen(f) then shut(f) end
        return
    end
    if not inGuild() then return GW.LendGame() end
    GW.Open()
end

function GW.Build()
    if GW.frame then return GW.frame end
    local f = Win.New({ name = GW.NAME, escape = false, back = true, w = GW.W, h = GW.H, portrait = true })
    GW.frame = f
    f.onClose = GW.Close
    Win.SetIcon(f, GW.ICON)
    local function db()
        local char = DUI.DB and DUI.DB.Character and DUI.DB.Character()
        if type(char) ~= "table" then return nil end
        if type(char.blastaGuildWindow) ~= "table" then char.blastaGuildWindow = {} end
        return char.blastaGuildWindow
    end
    GW.spot = Win.Spot(f, db, place)
    local saved = db()
    if saved and type(saved.sort) == "string" then GW.sort = saved.sort end
    if Win.HeaderIcon and Win.SWAP_ICON then
        Win.HeaderIcon(f, Win.SWAP_ICON, T("The game's guild window"), function() GW.LendGame() end)
    end
    for id, def in pairs(PAGES) do
        Win.AddPage(f, id, { Build = def.Build, Fill = def.Fill, w = GW.Width(id), h = GW.H })
        Win.Build(f, id)
    end
    Win.Tabs(f, { { id = "chat", text = T("Chat") }, { id = "members", text = T("Members") },
        { id = "info", text = T("Info") } }, function(id) GW.ShowTab(id) end)
    Win.Drag(f, { save = function(x, y) if GW.spot then GW.spot.Save(x, y) end end,
        reset = function() if GW.spot then GW.spot.Reset() end end })
    for _, e in ipairs({ "GUILD_ROSTER_UPDATE", "PLAYER_GUILD_UPDATE", "GUILD_MOTD", "GUILD_RANKS_UPDATE" }) do
        DUI.RegisterEvent(e, function(event, text)
            if event == "GUILD_MOTD" then GW.SetMotd(text) end
            GW.Refresh()
        end)
    end
    DUI.RegisterEvent("CLUB_MESSAGE_ADDED", function(_, club, stream, messageId) newMessage(club, stream, messageId) end)
    DUI.RegisterEvent("CLUB_MESSAGE_HISTORY_RECEIVED", function()
        if GW.frame and Win.IsOpen(GW.frame) and GW.frame.current == "chat" then GW.FillChat() end
    end)
    GW.follow = Win.Follow({ key = "blastaGuild", frames = { guild = Game }, changed = GW.Changed,
        leave = function() return not enabled() or not inGuild() end,
        width = function() return GW.Width(f.current or GW.page) * (f:GetScale() or 1) end })
    return f
end

DUI.On("Login", function()
    if not enabled() then return end
    local ok, err = pcall(GW.Build)
    if not ok and extras.ReportOnce then extras.ReportOnce("GuildWindow", err) end
end)

extras.Loaded("GuildWindow")
