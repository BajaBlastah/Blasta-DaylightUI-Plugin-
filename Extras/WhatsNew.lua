-- SPDX-License-Identifier: GPL-3.0-or-later
-- Blasta's "What's new": a few pages in DaylightUI's setup guide window, like
-- DaylightUI's own, showing what a Blasta version brings, with moving
-- previews and the new settings right on the page. They show once per
-- account after login (after DaylightUI's own pages); /blasta new and the
-- button on Blasta's General page open them again any time.
-- Settings on these pages apply at once, as on Blasta's own pages.
local ADDON, extras = ...
local DUI = DaylightUI
local API = DUI and DUI.API
local me = API and API.For and API.For(ADDON)
local W, Style = DUI and DUI.Widgets, DUI and DUI.Style
if not (me and me.AddInstaller and me.ShowInstaller and W and W.Row and Style) then return end

local T = extras.Translate
local G = extras.German
G["Marker ring"] = "Markierungsring"
G["Mark your target right on its portrait."] = "Markiere dein Ziel direkt am Porträt."
G["Coin colors"] = "Münzfarben"
G["Looted coins in Blasta's loot feed, in their own colors."] = "Gelootete Münzen im Blasta-Beutefeed, in ihren eigenen Farben."
G["All coins now gives each coin an equal share of the bar: half each for two coins, a third each for three. Highest coin uses the highest coin looted, Always gold the old look."] =
    "Alle Münzen gibt jetzt jeder Münze einen gleich großen Anteil am Balken: je die Hälfte bei zwei Münzen, je ein Drittel bei drei. Höchste Münze nimmt die höchste gelootete Münze, Immer Gold den alten Look."
G["Now in DaylightUI"] = "Jetzt in DaylightUI"
G["Two Blasta settings are DaylightUI's own now."] = "Zwei Blasta-Einstellungen gehören jetzt zu DaylightUI."
G["Breath bar edges: DaylightUI 2.4.0 sets each end of the breath bar itself (Skins > Alerts and timers). Reverse unit frame slant: each end of every unit frame has its own menu in DaylightUI now. Blasta's versions are gone and your choices were carried over, so nothing looks different."] =
    "Kanten der Atemleiste: DaylightUI 2.4.0 stellt jedes Ende der Atemleiste selbst ein (Skins > Hinweise und Timer). Einheitenrahmen-Schräge umkehren: Jedes Ende jedes Einheitenrahmens hat jetzt ein eigenes Menü in DaylightUI. Blastas Versionen sind weg, deine Einstellungen wurden übernommen, es sieht also alles aus wie vorher."
G["Also new: the bag text sizes apply to the bank and the bank and alts window too, and DaylightUI's bar animations on the experience bar end where Blasta's shaped ends do."] =
    "Außerdem neu: Die Schriftgrößen der Taschen gelten jetzt auch für die Bank und das Fenster für Bank und Twinks, und DaylightUIs Balkenanimationen auf der Erfahrungsleiste enden dort, wo Blastas geformte Enden enden."
G["New in 2.4.1"] = "Neu in 2.4.1"
G["Reworked in 2.4.1: remove marker is a ninth symbol in the ring, Alt- or Shift-click on the portrait opens it without an arrow, and the arrow can stay hidden until the mouse is on the target frame."] =
    "Überarbeitet in 2.4.1: Markierung entfernen ist ein neuntes Symbol im Ring, Alt- oder Shift-Klick aufs Porträt öffnet ihn ohne Pfeil, und der Pfeil kann verborgen bleiben, bis die Maus auf dem Zielrahmen ist."
G["Raid markers on nameplates"] = "Namensplaketten"
G["In front of the bar, and their own spot on friends."] = "Vor der Leiste, und ein eigener Platz bei Verbündeten."
G["Raid marker layer puts a skull or star placed on the health bar in front of it instead of behind it, or over everything. Friendly raid markers on their own gives friendly plates their own marker size, spot and layer; each follows the enemy setting until you change it."] =
    "Ebene der Zielmarkierung legt einen Totenkopf oder Stern auf der Gesundheitsleiste vor die Leiste statt dahinter, oder über alles. Eigene Zielmarkierungen für Verbündete gibt freundlichen Plaketten eigene Größe, Position und Ebene der Markierung; jeder Wert folgt dem Feind-Wert, bis du ihn änderst."
G["Over the health bar"] = G["Over the health bar"] or "Über der Gesundheitsleiste"
G["Over everything"] = G["Over everything"] or "Über allem"
G["More in 2.4.1"] = "Mehr in 2.4.1"
G["Smaller things worth knowing."] = "Kleinere Dinge, die man kennen sollte."
G["Aura reminders: buff food, scrolls and flasks show how many are left in your bags, at the icon's corner like an action button."] =
    "Aura-Erinnerungen: Buff-Essen, Rollen und Fläschchen zeigen an der Ecke des Symbols, wie viele noch in den Taschen sind, wie bei einer Aktionstaste."
G["Tooltips: hold Shift over an item linked in chat, clicked or just hovered, to compare it with what you wear, without flicker."] =
    "Tooltips: Halte Shift über einem im Chat verlinkten Gegenstand, angeklickt oder nur mit der Maus darüber, um ihn ohne Flackern mit deiner Ausrüstung zu vergleichen."
G["Raid frames: Raid 10, 20 and 40 can keep one horizontal center (when the larger sizes use Same as Raid 10), and their move handles wait until the fight is over."] =
    "Raidrahmen: Raid 10, 20 und 40 können eine gemeinsame horizontale Mitte behalten (wenn die größeren Raids Wie Raid 10 verwenden), und ihre Verschiebe-Griffe warten bis nach dem Kampf."
G["Several Blasta settings are DaylightUI's own now."] = "Mehrere Blasta-Einstellungen gehören jetzt zu DaylightUI."
G["1 px aura borders (2.4.1): DaylightUI 2.4.1 sets the border round each unit frame's buff and debuff icons itself (Unit frames > a frame's Auras tab > Icon borders, 0 to 4 px, with colors). Blasta's switch is gone; where it was on, the frames now have 1 px there."] =
    "1-px-Aurarahmen (2.4.1): DaylightUI 2.4.1 stellt den Rahmen um die Buff- und Debuff-Symbole jedes Einheitenrahmens selbst ein (Einheitenrahmen > Reiter Auren eines Rahmens > Icon borders, 0 bis 4 px, mit Farben). Blastas Schalter ist weg; wo er an war, haben die Rahmen dort jetzt 1 px."
G["Spell costs (2.4.1): DaylightUI's Show spell costs (Action Bars > Text) shows each spell's full cost. Blasta's Resource costs on buttons stays: it shows what's still missing or left over. Both can run, in different corners."] =
    "Zauberkosten (2.4.1): DaylightUIs „Show spell costs“ (Aktionsleisten > Text) zeigt die vollen Kosten jedes Zaubers. Blastas Ressourcenkosten auf Aktionsbuttons bleiben: Sie zeigen, was noch fehlt oder übrig ist. Beide können laufen, in verschiedenen Ecken."
G["New in 2.4.2"] = "Neu in 2.4.2"
G["New in 2.4.4"] = "Neu in 2.4.4"
G["New in 2.4.5"] = "Neu in 2.4.5"
G["More in 2.4.5"] = "Mehr in 2.4.5"
G["Health bar corners"] = "Lebensbalken-Ecken"
G["Stacked"] = "Untereinander"
G["Side by side"] = "Nebeneinander"
G["Bottom left"] = G["Bottom left"] or "Unten links"
G["Bottom right"] = G["Bottom right"] or "Unten rechts"
G["Food"] = G["Food"] or "Essen"
G["Drink"] = G["Drink"] or "Trinken"
G["A small cut corner on the health bar, frame by frame."] = "Eine kleine abgeschrägte Ecke am Lebensbalken, Rahmen für Rahmen."
G["Health bar corner cut: pick Bottom left or Bottom right for the player, target, target of target, party and raid frames (Blasta > Unit frames, by each frame's slant). An integrated power bar shares the corner, and the dispel highlight follows it."] =
    "Abgeschrägte Ecke am Lebensbalken: Wähle Unten links oder Unten rechts für Spieler, Ziel, Ziel des Ziels, Gruppe und Schlachtzug (Blasta > Einheitenfenster, bei der Schräge jedes Rahmens). Eine integrierte Ressourcenleiste teilt sich die Ecke, und das Bannen-Leuchten folgt ihr."
G["Dragon behind the target frame: the elite and rare dragon sits behind the frame, its portrait and the target of target instead of over them."] =
    "Drache hinter dem Zielrahmen: Der Drache für Elite- und seltene Gegner liegt hinter dem Rahmen, seinem Porträt und dem Ziel des Ziels statt darüber."
G["Player"] = G["Player"] or "Spieler"
G["Target"] = G["Target"] or "Ziel"
G["Target of Target"] = G["Target of Target"] or "Ziel des Ziels"
G["Food and drink"] = G["Food and drink"] or "Essen und Trinken"
G["Side by side on one bar, with the buff food line."] = "Nebeneinander auf einer Leiste, mit der Buff-Food-Linie."
G["Show food and drink side by side: both share one bar instead of two stacked ones, each with its own time. The divider moves as one of them ends first."] =
    "Essen und Trinken nebeneinander: Beide teilen sich eine Leiste statt zwei übereinander, jedes mit eigener Zeit. Die Trennung wandert mit, wenn eines zuerst endet."
G["Buff food line: a thin line on the food bar marks the moment the well-fed buff starts, ten seconds into eating."] =
    "Buff-Food-Linie: Eine dünne Linie auf der Essensleiste zeigt, wann der Satt-Buff einsetzt, zehn Sekunden nach Beginn des Essens."
G["Options that can't do anything are grayed out: the buff reminder rows while the reminders are off, the cut corner on missing buffs while it has nothing to cut, and the AFK session details while the Blasta AFK layout is off."] =
    "Optionen ohne Wirkung sind ausgegraut: die Zeilen der Buff-Erinnerung, solange sie aus ist, die abgeschrägte Ecke für fehlende Buffs, solange es nichts abzuschrägen gibt, und die AFK-Sitzungsdetails, solange das Blasta-AFK-Layout aus ist."
G["Food and drink names: the switch from 2.4.4 is gone again. Stacked, the bars show \"Food\" and \"Drink\"; side by side only the times."] =
    "Namen bei Essen und Trinken: Der Schalter aus 2.4.4 ist wieder weg. Untereinander zeigen die Leisten „Essen“ und „Trinken“, nebeneinander nur die Zeiten."
G["Food and drink bars can slide out from under your power bar (Action bars > Food and drink > Bar position)."] =
    "Essen- und Trinken-Leisten können unter deiner Ressourcenleiste ausfahren (Aktionsleisten > Essen und Trinken > Leistenposition)."
G["Spell names on cast bars keep their letters for the whole cast."] =
    "Zaubernamen auf Zauberleisten behalten ihre Buchstaben während des ganzen Zaubers."
G["Each frame's aura settings are on that frame's tab now (Unit frames > Auras)."] =
    "Die Aura-Einstellungen jedes Rahmens stehen jetzt in dessen Reiter (Einheitenfenster > Auren)."
G["Buff reminder: Blasta's own is back (Info > Buff reminders), with every class buff on its own switch. Turn off DaylightUI's Missing buffs (/dui buffs) to see each buff once."] =
    "Buff-Erinnerung: Blastas eigene ist zurück (Info > Buff-Erinnerungen), jeder Klassenbuff mit eigenem Schalter. Schalte DaylightUIs fehlende Buffs (/dui buffs) aus, damit jeder Buff nur einmal erscheint."
G["Portrait on its own for the pet, target of target and focus target: move it anywhere in unlock mode."] =
    "Porträt für sich allein bei Begleiter, Ziel des Ziels und Fokusziel: im Entsperrmodus frei verschiebbar."
G["Cast bars: the target's and the focus's can slide out from under their power bar. Blasta's own portrait shapes are gone; portraits use DaylightUI's round, square or angled shape."] =
    "Zauberleisten: Die von Ziel und Fokus können unter ihrer Ressourcenleiste ausfahren. Blastas eigene Porträtformen sind entfernt; Porträts nutzen DaylightUIs runde, eckige oder abgeschrägte Form."
G["Fix: slanting the resource bar at both ends no longer stops with a mask error."] =
    "Fix: Die Ressourcenleiste an beiden Enden abzuschrägen bricht nicht mehr mit einem Masken-Fehler ab."
G["New in 2.4.3"] = "Neu in 2.4.3"
G["Hotfix 2.4.3"] = "Hotfix 2.4.3"
G["Cut corners: every cut corner switch (windows, chat, damage meter, buff icons) is now together in General > Cut corners."] =
    "Abgeschrägte Ecken: Alle Schalter dafür (Fenster, Chat, Schadensmesser, Buff-Symbole) stehen jetzt zusammen unter Allgemein > Abgeschrägte Ecken."
G["Made for DaylightUI 2.4.3."] = "Für DaylightUI 2.4.3 gemacht."
G["Blasta window style (Windows > General): one switch for all of Blasta's looks in the windows. Off, every window looks as DaylightUI draws it."] =
    "Blasta-Fensterstil (Fenster > Allgemein): ein Schalter für alle Blasta-Looks in den Fenstern. Aus: jedes Fenster so, wie DaylightUI es zeichnet."
G["Item tiles are gone again: the merchant, quest rewards, mail and reagents look as DaylightUI draws them."] =
    "Die Gegenstandskacheln sind wieder raus: Händler, Questbelohnungen, Post und Reagenzien sehen aus, wie DaylightUI sie zeichnet."
G["Buff reminders: DaylightUI's Missing buffs (/dui buffs) take over, with every buff on its own switch. Blasta's own reminder is gone; its cut corner stays as an option."] =
    "Buff-Erinnerung: DaylightUIs fehlende Buffs (/dui buffs) übernehmen, jeder Buff mit eigenem Schalter. Blastas eigene Erinnerung ist weg; ihre abgeschrägte Ecke bleibt als Option."
G["Experience: DaylightUI's experience orbs show your gains; Blasta's gain animation is gone. Kills to the next level stays on the bar's hover."] =
    "Erfahrung: DaylightUIs EP-Kugeln zeigen deine Gewinne; Blastas Gewinn-Animation ist weg. Kills bis zur nächsten Stufe bleiben im Tooltip der Leiste."
G["Spellbook: pages glide again, and Missing from action bars makes room for DaylightUI's new switches."] =
    "Zauberbuch: Die Seiten gleiten wieder, und „Nicht auf einer Aktionsleiste“ macht Platz für DaylightUIs neue Schalter."
G["Slants: the nameplate cast bar and the party resource bar follow DaylightUI's slant angle settings."] =
    "Schrägen: Die Zauberleiste an den Namensplaketten und die Gruppen-Ressourcenleiste folgen DaylightUIs Einstellungen für den Schrägwinkel."
G["New windows"] = "Neue Fenster"
G["Guild and collections in DaylightUI's look."] = "Gilde und Sammlungen im DaylightUI-Look."
G["Guild window: J opens Blasta's own window. Chat grouped by who wrote it, the members online beside it, a members list with search and sorting, and a card that slides out for whoever you click, with notes and buttons."] =
    "Gildenfenster: J öffnet Blastas eigenes Fenster. Der Chat nach Schreiber gruppiert, daneben wer online ist, eine Mitgliederliste mit Suche und Sortierung, und eine Karte, die zu jedem angeklickten Mitglied herausfährt, mit Notizen und Knöpfen."
G["Collections window: Shift+P opens mounts, pets, toys and heirlooms as a list with the picked one's model beside it, and appearances as a grid of your character in each look."] =
    "Sammlungsfenster: Umschalt+P öffnet Reittiere, Haustiere, Spielzeug und Erbstücke als Liste mit dem Modell des gewählten Eintrags daneben, und Vorlagen als Raster mit deinem Charakter in jedem Look."
G["Inspect window: the same layout as your character sheet, with its borders, gradients and item levels, and the talents in Blasta's layout."] =
    "Betrachten-Fenster: derselbe Aufbau wie dein Charakterfenster, mit seinen Rändern, Verläufen und Gegenstandsstufen, und die Talente in Blastas Ansicht."
G["Item tiles: the merchant's goods, quest rewards, mail and reagents in the character sheet's look."] =
    "Gegenstandskacheln: Waren beim Händler, Questbelohnungen, Post und Reagenzien im Look des Charakterfensters."
G["More in 2.4.2"] = "Mehr in 2.4.2"
G["Buff reminders know every class buff now."] = "Die Buff-Erinnerung kennt jetzt jeden Klassenbuff."
G["Buff reminders: every buff your class can give you or others is reminded of on its own switch (Info > Buff reminders > Class buffs). Food, flasks and scrolls you still add yourself."] =
    "Buff-Erinnerung: Jeder Buff, den deine Klasse dir oder anderen geben kann, wird mit eigenem Schalter erinnert (Info > Buff-Erinnerungen > Klassenbuffs). Essen, Fläschchen und Rollen fügst du weiterhin selbst hinzu."
G["Group finder: Quests & Zones starts on the zone you're in."] = "Gruppenbrowser: Quests & Zonen beginnt mit der Zone, in der du bist."
G["Talents: a newly opened row wakes gently instead of flashing."] = "Talente: Eine neu freigeschaltete Reihe erwacht sanft statt zu blitzen."
G["Class icons on DaylightUI's person cards are round."] = "Klassensymbole auf DaylightUIs Personenkarten sind rund."
G["Micro menu: Shop and Professions open again."] = "Mikromenü: Shop und Berufe öffnen wieder."
G["What's new opens after the fight."] = "Die Neuigkeiten öffnen sich nach dem Kampf."
G["What's new can't open right now; close the open guide first."] = "Die Neuigkeiten können gerade nicht öffnen; schließe zuerst das offene Fenster."
G["What's new"] = "Neuigkeiten"
G["Show what's new in %s"] = "Neuigkeiten in %s ansehen"
G["Shows the pages about this Blasta version again: what's new, with previews and the new settings. Also /blasta new."] =
    "Zeigt die Seiten zu dieser Blasta-Version noch einmal: was neu ist, mit Vorschau und den neuen Einstellungen. Auch mit /blasta neu."
-- Raise with each release that has pages: it shows them again once.
local RELEASE, VERSION = 209, "2.4.5"
-- A short green mark for what this release brings (the menu's "New" color).
local function fresh(words, version)
    return "|cff5cf977" .. T("New in " .. (version or "2.4.1")) .. "|r  " .. words
end

-- A settings row drawn like the options window's, saved at once.
local function settingRow(holder, y, width, scope, item)
    local page = { scope = scope, defaults = {} }
    local row = W.Row(holder, page, { items = { item } }, item)
    row.line:Hide()
    row:ClearAllPoints()
    row:SetPoint("TOPLEFT", holder, "TOPLEFT", 0, -y)
    row:SetWidth(width)
    if row.Refresh then row.Refresh() end
    return row, row:GetHeight()
end

local function text(holder, y, width, words, size)
    local fs = API.Text(holder, size or "body", "LEFT")
    fs:SetPoint("TOPLEFT", holder, "TOPLEFT", W.PAD or 14, -y)
    fs:SetWidth(width - 2 * (W.PAD or 14))
    fs:SetWordWrap(true)
    fs:SetText(words)
    return fs, math.ceil(fs:GetStringHeight() or 14)
end

local function rowsUnder(holder, y, width, scope, items)
    local made = {}
    for _, item in ipairs(items) do
        local row, h = settingRow(holder, y, width, scope, item)
        made[#made + 1] = row
        y = y + h
    end
    return y, made
end

local function refreshAll(rows)
    for _, row in ipairs(rows) do if row.Refresh then row.Refresh() end end
end

-- The pages are built again each time the guide opens; one listener follows
-- whichever is current.
local current = {}
DUI.On("SettingChanged", function(scope, path)
    for _, follow in pairs(current) do follow(scope, path) end
end)

-- Page: the raid marker ring.
local UF_SCOPE = "UnitFrames"
local function unitItem(kind, key, label, extra)
    local item = { type = kind, key = key, label = T(label),
        get = function() return DUI:Get(UF_SCOPE, key) end,
        set = function(value) return DUI:Set(UF_SCOPE, key, value) end }
    for k, v in pairs(extra or {}) do item[k] = v end
    return item
end

local function ringPage()
    if not (extras.MarkerRingPreview and DUI:GetModule(UF_SCOPE)) then return end
    return {
        title = T("Marker ring"),
        desc = T("Mark your target right on its portrait."),
        build = function(holder, width)
            local y = 0
            local preview = extras.MarkerRingPreview(holder, 30)
            preview:SetPoint("TOP", holder, "TOP", 0, -y)
            y = y + preview:GetHeight() + 6
            local _, h = text(holder, y, width, T("A small arrow on the target's portrait opens a ring with the eight raid markers. Click one to mark your target; the crossed-out symbol in the ring takes the marker off. Works in combat too."), "small")
            y = y + h + 6
            _, h = text(holder, y, width, fresh(T("Reworked in 2.4.1: remove marker is a ninth symbol in the ring, Alt- or Shift-click on the portrait opens it without an arrow, and the arrow can stay hidden until the mouse is on the target frame.")), "small")
            y = y + h + 10
            local off = function() return DUI:Get(UF_SCOPE, "target.blastaMarkerRing") ~= true end
            local rows
            y, rows = rowsUnder(holder, y, width, ADDON, {
                unitItem("toggle", "target.blastaMarkerRing", "Raid marker ring", { default = function() return false end }),
                unitItem("dropdown", "target.blastaMarkerOpen", "Open the marker ring", {
                    values = { click = T("Arrow: on click"), hover = T("Arrow: on hover"),
                        alt = T("Alt-click on the portrait"), shift = T("Shift-click on the portrait") },
                    order = { "click", "hover", "alt", "shift" }, blastaSince = "2.4.1",
                    default = function() return "click" end, disabled = off }),
                unitItem("toggle", "target.blastaMarkerArrowHover", "Show the arrow only on mouseover", {
                    blastaSince = "2.4.1", default = function() return false end, disabled = off }),
                unitItem("slider", "target.blastaMarkerArrowAt", "Marker arrow position", {
                    min = 0, max = 355, step = 5, unit = "°", default = function() return 135 end, disabled = off }),
            })
            holder.Refresh = function() refreshAll(rows) end
            current.ring = function(scope, path)
                if scope == UF_SCOPE and type(path) == "string" and path:find("^target%.blastaMarker") then
                    refreshAll(rows)
                    if path == "target.blastaMarkerArrowAt" and preview:IsVisible() then
                        preview:Hide(); preview:Show()
                    end
                end
            end
            return y
        end,
    }
end

-- Page: raid markers on nameplates (2.4.1). DaylightUI's own preview plates,
-- an enemy and a friend side by side, with Blasta's marker layer on them.
local NP_SCOPE = "Nameplates"
local function plateItem(kind, key, label, extra)
    local item = { type = kind, key = key, label = T(label), blastaSince = "2.4.1",
        get = function() return DUI:Get(NP_SCOPE, key) end,
        set = function(value) return DUI:Set(NP_SCOPE, key, value) end }
    for k, v in pairs(extra or {}) do item[k] = v end
    return item
end
local LAYER_VALUES = { under = "Behind the health bar", over = "Over the health bar", top = "Over everything" }
local function layerValues()
    local out = {}
    for k, v in pairs(LAYER_VALUES) do out[k] = T(v) end
    return out
end

local function platesPage()
    local npc = DUI:GetModule(NP_SCOPE)
    local ns = npc and npc.ns
    if not (extras.IsLoaded("NameplateMarkerLayer") and ns and ns.Sample and ns.Sample.New) then return end
    return {
        title = T("Raid markers on nameplates"),
        desc = T("In front of the bar, and their own spot on friends."),
        build = function(holder, width)
            local y = 0
            local samples, tall = {}, 0
            local half = math.floor((width - 8) / 2)
            -- The enemy plate is much taller (auras, cast bar) than the
            -- friendly one, and a friend's plate shows only its name: the
            -- friend's name lines up with the enemy's name. Centered first,
            -- then moved by what the two names really differ.
            local function middle(sample)
                local p = sample.p
                local name = p and p.name
                if not (name and name:IsShown() and p.GetEffectiveScale) then return end
                local _, y = name:GetCenter()
                if type(y) ~= "number" then return end
                return y * p:GetEffectiveScale()
            end
            local function place()
                for _, s in ipairs(samples) do
                    s.blastaTop = math.floor((tall - s.blastaH) / 2)
                    s.frame:ClearAllPoints()
                    s.frame:SetPoint("TOPLEFT", holder, "TOPLEFT", s.blastaX, -s.blastaTop)
                end
                local enemy, friend = samples[1], samples[2]
                if not (enemy and friend) then return end
                local ey, fy = middle(enemy), middle(friend)
                local hs = holder:GetEffectiveScale()
                if not (ey and fy and hs and hs > 0) then return end
                local top = math.max(0, math.floor(friend.blastaTop + (fy - ey) / hs + 0.5))
                friend.frame:ClearAllPoints()
                friend.frame:SetPoint("TOPLEFT", holder, "TOPLEFT", friend.blastaX, -top)
            end
            -- Positions are known once the window has laid the page out.
            local function placeSoon()
                place()
                if C_Timer and C_Timer.After then C_Timer.After(0, function() pcall(place) end) end
            end
            for i, id in ipairs({ "plates", "friendly" }) do
                local ok, s = pcall(ns.Sample.New, id, holder)
                if ok and type(s) == "table" and s.frame then
                    s.frame:SetParent(holder)
                    s.frame:ClearAllPoints()
                    s.frame:SetPoint("TOPLEFT", holder, "TOPLEFT", (i - 1) * (half + 8), 0)
                    s.frame:Show()
                    local fine, h = pcall(s.Refresh, half, 110)
                    if fine and type(h) == "number" and h > 0 then
                        s.blastaX, s.blastaH = (i - 1) * (half + 8), h
                        samples[#samples + 1] = s
                        tall = math.max(tall, h)
                    else
                        s.frame:Hide()
                    end
                end
            end
            placeSoon()
            if tall > 0 then y = tall + 8 end
            local _, h = text(holder, y, width, fresh(T("Raid marker layer puts a skull or star placed on the health bar in front of it instead of behind it, or over everything. Friendly raid markers on their own gives friendly plates their own marker size, spot and layer; each follows the enemy setting until you change it.")), "small")
            y = y + h + 10
            local function ownOff() return DUI:Get(NP_SCOPE, "friendly.blastaMarkerOwn") ~= true end
            local rows
            y, rows = rowsUnder(holder, y, width, ADDON, {
                plateItem("dropdown", "blastaMarkerLayer", "Raid marker layer", { values = layerValues(),
                    order = { "under", "over", "top" }, default = function() return "under" end }),
                plateItem("toggle", "friendly.blastaMarkerOwn", "Friendly raid markers on their own",
                    { default = function() return false end }),
                plateItem("dropdown", "friendly.blastaMarkerLayer", "Friendly raid marker layer", { values = layerValues(),
                    order = { "under", "over", "top" }, disabled = ownOff,
                    get = function()
                        local v = DUI:Get(NP_SCOPE, "friendly.blastaMarkerLayer")
                        if v == nil then v = DUI:Get(NP_SCOPE, "blastaMarkerLayer") end
                        return v or "under"
                    end,
                    default = function() return DUI:Get(NP_SCOPE, "blastaMarkerLayer") or "under" end }),
            })
            local function repaint()
                for _, s in ipairs(samples) do
                    local fine, h = pcall(s.Refresh, half, 110)
                    if fine and type(h) == "number" and h > 0 then s.blastaH = math.min(h, tall) end
                end
                placeSoon()
            end
            holder.Refresh = function() refreshAll(rows); repaint() end
            current.plates = function(scope, path)
                if scope == NP_SCOPE and type(path) == "string"
                    and (path:find("blastaMarker", 1, true) or path:find("^friendly%.marker") or path:find("^marker")) then
                    refreshAll(rows)
                    repaint()
                end
            end
            return y
        end,
    }
end

-- Page: the smaller things in 2.4.1, with the raid centering switch.
local function morePage()
    return {
        title = T("More in 2.4.1"),
        desc = T("Smaller things worth knowing."),
        build = function(holder, width)
            local y = 0
            for _, words in ipairs({
                "Tooltips: hold Shift over an item linked in chat, clicked or just hovered, to compare it with what you wear, without flicker.",
                "Raid frames: Raid 10, 20 and 40 can keep one horizontal center (when the larger sizes use Same as Raid 10), and their move handles wait until the fight is over.",
            }) do
                local _, h = text(holder, y, width, fresh(T(words)), "small")
                y = y + h + 8
            end
            local rows = {}
            if extras.IsLoaded("RaidCenter") then
                y = y + 2
                y, rows = rowsUnder(holder, y, width, ADDON, {
                    unitItem("toggle", "raid.blastaCenterSizes", "Keep raid sizes horizontally centered", {
                        blastaSince = "2.4.1", default = function() return false end,
                        disabled = function()
                            return DUI:Get(UF_SCOPE, "raid.enabled") == false
                                or (extras.RaidCenterShared and not extras.RaidCenterShared())
                        end }),
                })
            end
            holder.Refresh = function() refreshAll(rows) end
            current.more = function(scope, path)
                if scope == UF_SCOPE and type(path) == "string" and path:find("^raid") then refreshAll(rows) end
            end
            return y
        end,
    }
end

-- Page: coin colors in Blasta's loot feed.
local COIN_INK = { gold = { 1, 0.82, 0 }, silver = { 0.80, 0.82, 0.88 }, copper = { 0.93, 0.56, 0.30 } }
local COIN_ORDER = { "gold", "silver", "copper" }
local function coinsOf(money)
    local out = {}
    local parts = { gold = math.floor(money / 10000), silver = math.floor(money / 100) % 100, copper = money % 100 }
    for _, k in ipairs(COIN_ORDER) do if parts[k] > 0 then out[#out + 1] = k end end
    return out
end
local function lootMode() return DUI:Get(ADDON, "blastaLoot.coinColor") or "highest" end
local function moneyText(money)
    local f = (C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString) or GetCoinTextureString
    return f and f(money) or tostring(money)
end

-- One sample row: a dark bar with the coins' light running in from the left,
-- in the colors the picked choice gives (half each for two coins, a third
-- each for three with "All coins").
local function coinRow(holder, money)
    local row = CreateFrame("Frame", nil, holder)
    row:SetHeight(24)
    local bg = Style.BACKGROUND
    local back = row:CreateTexture(nil, "BACKGROUND")
    back:SetAllPoints(row)
    back:SetColorTexture(bg[1], bg[2], bg[3], 0.85)
    row.pieces = {}
    for i = 1, 3 do
        local t = row:CreateTexture(nil, "BORDER")
        t:SetColorTexture(1, 1, 1, 1)
        row.pieces[i] = t
    end
    local fade = row:CreateTexture(nil, "BORDER", nil, 1)
    fade:SetColorTexture(1, 1, 1, 1)
    row.fade = fade
    local icon = row:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(133784)
    icon:SetSize(18, 18)
    icon:SetPoint("LEFT", row, "LEFT", 4, 0)
    local label = API.Text(row, "body", "LEFT")
    label:SetPoint("LEFT", icon, "RIGHT", 6, 0)
    label:SetText(moneyText(money))
    function row.Paint()
        local w = row:GetWidth()
        if not w or w <= 0 then return end
        local mode, coins = lootMode(), coinsOf(money)
        local inks = {}
        if mode == "gold" then inks = { COIN_INK.gold }
        elseif mode == "all" then for _, k in ipairs(coins) do inks[#inks + 1] = COIN_INK[k] end
        else inks = { COIN_INK[coins[1] or "copper"] } end
        local span = w * 0.62
        local share = span / #inks
        for i, t in ipairs(row.pieces) do
            local c = inks[i]
            if c then
                local n = inks[i + 1] or c
                t:ClearAllPoints()
                t:SetPoint("TOPLEFT", row, "TOPLEFT", (i - 1) * share, 0)
                t:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", (i - 1) * share, 0)
                t:SetWidth(share)
                t:SetGradient("HORIZONTAL", CreateColor(c[1], c[2], c[3], 0.55), CreateColor(n[1], n[2], n[3], 0.55))
                t:Show()
            else
                t:Hide()
            end
        end
        local last = inks[#inks]
        fade:ClearAllPoints()
        fade:SetPoint("TOPLEFT", row, "TOPLEFT", span, 0)
        fade:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", span, 0)
        fade:SetWidth(w * 0.3)
        fade:SetGradient("HORIZONTAL", CreateColor(last[1], last[2], last[3], 0.55), CreateColor(last[1], last[2], last[3], 0))
    end
    row:SetScript("OnSizeChanged", row.Paint)
    return row
end

local function coinPage()
    if not DUI:GetModule("QoL") then return end
    return {
        title = T("Coin colors"),
        desc = T("Looted coins in Blasta's loot feed, in their own colors."),
        build = function(holder, width)
            local y = 0
            local samples = {}
            for _, money in ipairs({ 67, 161, 23456 }) do
                local row = coinRow(holder, money)
                row:SetPoint("TOPLEFT", holder, "TOPLEFT", (W.PAD or 14), -y)
                row:SetWidth(width - 2 * (W.PAD or 14))
                samples[#samples + 1] = row
                y = y + 28
            end
            y = y + 6
            local _, h = text(holder, y, width, T("All coins now gives each coin an equal share of the bar: half each for two coins, a third each for three. Highest coin uses the highest coin looted, Always gold the old look."), "small")
            y = y + h + 10
            local item = { type = "dropdown", key = "blastaLoot.coinColor", label = T("Coin color"),
                values = { highest = T("Highest coin"), all = T("All coins"), gold = T("Always gold") },
                order = { "highest", "all", "gold" },
                get = lootMode,
                set = function(value) return DUI:Set(ADDON, "blastaLoot.coinColor", value) end,
                default = function() return "highest" end }
            local rows
            y, rows = rowsUnder(holder, y, width, ADDON, { item })
            local function repaint() for _, r in ipairs(samples) do r.Paint() end end
            holder.Refresh = function() refreshAll(rows); repaint() end
            current.coins = function(scope, path)
                if scope == ADDON and path == "blastaLoot.coinColor" then refreshAll(rows); repaint() end
            end
            return y
        end,
    }
end

-- Page: what moved to DaylightUI, and the smaller things.
local function movedPage()
    return {
        title = T("Now in DaylightUI"),
        desc = T("Several Blasta settings are DaylightUI's own now."),
        text = fresh(T("1 px aura borders (2.4.1): DaylightUI 2.4.1 sets the border round each unit frame's buff and debuff icons itself (Unit frames > a frame's Auras tab > Icon borders, 0 to 4 px, with colors). Blasta's switch is gone; where it was on, the frames now have 1 px there."))
            .. "\n\n" .. fresh(T("Spell costs (2.4.1): DaylightUI's Show spell costs (Action Bars > Text) shows each spell's full cost. Blasta's Resource costs on buttons stays: it shows what's still missing or left over. Both can run, in different corners."))
            .. "\n\n" .. T("Breath bar edges: DaylightUI 2.4.0 sets each end of the breath bar itself (Skins > Alerts and timers). Reverse unit frame slant: each end of every unit frame has its own menu in DaylightUI now. Blasta's versions are gone and your choices were carried over, so nothing looks different.")
            .. "\n\n" .. T("Also new: the bag text sizes apply to the bank and the bank and alts window too, and DaylightUI's bar animations on the experience bar end where Blasta's shaped ends do."),
    }
end

-- Pages: what 2.4.2 brings (new windows, then the smaller things).
local function lines(holder, width, list, version, start)
    local y = start or 0
    for _, words in ipairs(list) do
        local _, h = text(holder, y, width, fresh(T(words), version), "small")
        y = y + h + 8
    end
    return y
end

-- Pages: what 2.4.5 brings.
-- A copy of one of DaylightUI's unit frame rows (Blasta adds them there),
-- saved at once like the rest of this window.
local function unitRow(key)
    local mod = DUI:GetModule(UF_SCOPE)
    local row = mod and extras.FindSetting and extras.FindSetting(mod, key)
    if not row then return end
    local copy = {}
    for k, v in pairs(row) do copy[k] = v end
    return copy
end

-- Small samples drawn like Blasta's own bars, for the 2.4.5 pages.
local Pixel = DUI.Pixel
local function samplePanel(parent, w, h)
    local panel = CreateFrame("Frame", nil, parent)
    panel:SetSize(w, h)
    Style.Shell(panel)
    -- The angled end is set up before anything is clipped to the panel.
    Style.Slant(panel, nil, 0)
    return panel, Pixel.Px(panel, Style.BorderPx(panel))
end
local function sampleBar(panel, color)
    local bar = Style.Bar(panel)
    Style.SetBarColor(bar, color[1], color[2], color[3])
    Style.Clip(panel, bar:GetStatusBarTexture(), "inner")
    Style.Clip(panel, Style.BarBack(bar), "inner")
    return bar
end
local function caption(parent, words, anchor, x, y)
    local fs = API.Text(parent, "small", "LEFT")
    fs:SetPoint("BOTTOMLEFT", anchor, "TOPLEFT", x or 0, y or 4)
    fs:SetText(words)
    return fs
end

-- A health bar with Blasta's small cut corner at one bottom end, as in game.
local HEALTH = { .24, .72, .32 }
local function cornerSample(parent, corner)
    local panel, border = samplePanel(parent, 210, 26)
    local health = sampleBar(panel, HEALTH)
    health:SetPoint("TOPLEFT", panel, "TOPLEFT", border, -border)
    health:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -border, border)
    health:SetValue(1)
    if extras.CutPanelCorner then
        extras.CutPanelCorner(panel, corner, 7, nil, { health:GetStatusBarTexture(), Style.BarBack(health) })
    end
    return panel
end

-- Food and drink counting down, stacked and side by side, with the buff
-- food line ten seconds into the meal. Loops while the page is open.
local FOOD, DRINK = { .39, .63, .38 }, { .34, .60, .85 }
local MEAL, SIP, LOOP = 20, 14, 24
local function timeText(fs, left)
    local seconds = math.ceil(left)
    fs:SetText(seconds > 0 and ("%d:%02d"):format(math.floor(seconds / 60), seconds % 60) or "")
end
local function foodSample(parent, sideBySide)
    local w, h, gap = 220, 16, 3
    local box = CreateFrame("Frame", nil, parent)
    box:SetSize(w, sideBySide and h or (2 * h + gap))
    local parts = {}
    local function overlay(panel)
        local o = CreateFrame("Frame", nil, panel)
        o:SetAllPoints(panel)
        o:SetFrameLevel(panel:GetFrameLevel() + 6)
        return o
    end
    local function marker(bar)
        local m = bar:CreateTexture(nil, "OVERLAY")
        m:SetColorTexture(1, .9, .6, .95)
        m:SetWidth(Pixel.Px(bar, 1))
        return m
    end
    if sideBySide then
        local panel, border = samplePanel(box, w, h)
        panel:SetPoint("TOPLEFT", box, "TOPLEFT")
        local food, drink = sampleBar(panel, FOOD), sampleBar(panel, DRINK)
        local mid = math.floor(w / 2)
        food:SetPoint("TOPLEFT", panel, "TOPLEFT", border, -border)
        food:SetPoint("BOTTOMRIGHT", panel, "BOTTOMLEFT", mid, border)
        drink:SetPoint("TOPLEFT", panel, "TOPLEFT", mid, -border)
        drink:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -border, border)
        local cut = Pixel.Snap(panel, h * .32)
        Style.Slant(panel, "right", cut)
        local o = overlay(panel)
        local ft, dt = API.Text(o, "small", "CENTER"), API.Text(o, "small", "CENTER")
        ft:SetPoint("CENTER", food, "CENTER")
        dt:SetPoint("CENTER", drink, "CENTER", -cut / 4, 0)
        parts[1] = { bar = food, time = ft, total = MEAL, marker = marker(food) }
        parts[2] = { bar = drink, time = dt, total = SIP }
    else
        for i, kind in ipairs({ { FOOD, "Food", MEAL }, { DRINK, "Drink", SIP } }) do
            local panel, border = samplePanel(box, w, h)
            panel:SetPoint("TOPLEFT", box, "TOPLEFT", 0, -(i - 1) * (h + gap))
            local bar = sampleBar(panel, kind[1])
            bar:SetPoint("TOPLEFT", panel, "TOPLEFT", border, -border)
            bar:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -border, border)
            local cut = Pixel.Snap(panel, h * .32)
            Style.Slant(panel, "right", cut)
            Style.AngleFill(bar, "right", cut * (h - 2 * border) / h)
            local o = overlay(panel)
            local name, time = API.Text(o, "small", "LEFT"), API.Text(o, "small", "RIGHT")
            name:SetPoint("LEFT", bar, "LEFT", 4, 0)
            name:SetText(T(kind[2]))
            time:SetPoint("RIGHT", bar, "RIGHT", -(4 + cut), 0)
            parts[i] = { bar = bar, time = time, total = kind[3], marker = i == 1 and marker(bar) or nil }
        end
    end
    local start = GetTime()
    box:SetScript("OnUpdate", function()
        local t = (GetTime() - start) % LOOP
        for _, part in ipairs(parts) do
            local left = math.max(0, part.total - t)
            part.bar:SetValue(left / part.total)
            timeText(part.time, left)
            local m = part.marker
            if m then
                local width = part.bar:GetWidth() or 0
                local x = width * (1 - 10 / part.total)
                m:ClearAllPoints()
                m:SetPoint("TOP", part.bar, "TOPLEFT", x, 0)
                m:SetPoint("BOTTOM", part.bar, "BOTTOMLEFT", x, 0)
                m:SetShown(left > 0 and width > 0)
            end
        end
    end)
    return box
end

local function cornersPage()
    if not unitRow("player.blastaHealthCorner") then return end
    return {
        title = T("Health bar corners"),
        desc = T("A small cut corner on the health bar, frame by frame."),
        build = function(holder, width)
            local top = 18
            local left = cornerSample(holder, "left")
            left:SetPoint("TOPLEFT", holder, "TOPLEFT", (W.PAD or 14), -top)
            caption(holder, T("Bottom left"), left)
            local right = cornerSample(holder, "right")
            right:SetPoint("TOPLEFT", left, "TOPRIGHT", 28, 0)
            caption(holder, T("Bottom right"), right)
            local y = top + left:GetHeight() + 14
            y = lines(holder, width, {
                "Health bar corner cut: pick Bottom left or Bottom right for the player, target, target of target, party and raid frames (Blasta > Unit frames, by each frame's slant). An integrated power bar shares the corner, and the dispel highlight follows it.",
                "Dragon behind the target frame: the elite and rare dragon sits behind the frame, its portrait and the target of target instead of over them.",
            }, "2.4.5", y)
            local items = {}
            for _, key in ipairs({ "player.blastaHealthCorner", "target.blastaHealthCorner",
                "targettarget.blastaHealthCorner", "target.blastaDragonBehind" }) do
                local item = unitRow(key)
                if item then
                    item.label = T(item.label)
                    if key:find("^targettarget") then item.label = item.label .. " (" .. T("Target of Target") .. ")"
                    elseif key:find("^target%.blastaHealth") then item.label = item.label .. " (" .. T("Target") .. ")"
                    elseif key:find("^player") then item.label = item.label .. " (" .. T("Player") .. ")" end
                    items[#items + 1] = item
                end
            end
            local rows = {}
            if #items > 0 then y, rows = rowsUnder(holder, y + 2, width, UF_SCOPE, items) end
            holder.Refresh = function() refreshAll(rows) end
            current.corners245 = function(scope) if scope == UF_SCOPE then refreshAll(rows) end end
            return y
        end,
    }
end

local function foodPage()
    local group = type(extras.ConsumableBarsGroup) == "function" and extras.ConsumableBarsGroup()
    if not (group and group.items) then return end
    return {
        title = T("Food and drink"),
        desc = T("Side by side on one bar, with the buff food line."),
        build = function(holder, width)
            local top = 18
            local stacked = foodSample(holder, false)
            stacked:SetPoint("TOPLEFT", holder, "TOPLEFT", (W.PAD or 14), -top)
            caption(holder, T("Stacked"), stacked)
            local shared = foodSample(holder, true)
            shared:SetPoint("TOPLEFT", stacked, "TOPRIGHT", 28, 0)
            caption(holder, T("Side by side"), shared)
            local y = top + stacked:GetHeight() + 14
            y = lines(holder, width, {
                "Show food and drink side by side: both share one bar instead of two stacked ones, each with its own time. The divider moves as one of them ends first.",
                "Buff food line: a thin line on the food bar marks the moment the well-fed buff starts, ten seconds into eating.",
            }, "2.4.5", y)
            -- The switch and side by side, as on the Food and drink page.
            local items = {}
            for _, item in ipairs(group.items) do
                if item.key == "consumableBars.enabled" or item.key == "consumableBars.sideBySide" then
                    items[#items + 1] = item
                end
            end
            local rows = {}
            if #items > 0 then y, rows = rowsUnder(holder, y + 2, width, ADDON, items) end
            holder.Refresh = function() refreshAll(rows) end
            current.food245 = function(scope) if scope == ADDON then refreshAll(rows) end end
            return y
        end,
    }
end

local function more245Page()
    return {
        title = T("More in 2.4.5"),
        desc = T("Smaller things worth knowing."),
        build = function(holder, width)
            local y = lines(holder, width, {
                "Options that can't do anything are grayed out: the buff reminder rows while the reminders are off, the cut corner on missing buffs while it has nothing to cut, and the AFK session details while the Blasta AFK layout is off.",
                "Food and drink names: the switch from 2.4.4 is gone again. Stacked, the bars show \"Food\" and \"Drink\"; side by side only the times.",
            }, "2.4.5")
            holder.Refresh = function() end
            return y
        end,
    }
end

local function portraitsPage()
    return {
        title = T("New in 2.4.4"),
        desc = T("Smaller things worth knowing."),
        build = function(holder, width)
            local y = lines(holder, width, {
                "Buff reminder: Blasta's own is back (Info > Buff reminders), with every class buff on its own switch. Turn off DaylightUI's Missing buffs (/dui buffs) to see each buff once.",
                "Portrait on its own for the pet, target of target and focus target: move it anywhere in unlock mode.",
                "Cast bars: the target's and the focus's can slide out from under their power bar. Blasta's own portrait shapes are gone; portraits use DaylightUI's round, square or angled shape.",
                "Food and drink bars can slide out from under your power bar (Action bars > Food and drink > Bar position).",
                "Spell names on cast bars keep their letters for the whole cast.",
                "Each frame's aura settings are on that frame's tab now (Unit frames > Auras).",
                "Fix: slanting the resource bar at both ends no longer stops with a mask error.",
            }, "2.4.4")
            holder.Refresh = function() end
            return y
        end,
    }
end

local function hotfixPage()
    return {
        title = T("Hotfix 2.4.3"),
        desc = T("Made for DaylightUI 2.4.3."),
        build = function(holder, width)
            local y = lines(holder, width, {
                "Blasta window style (Windows > General): one switch for all of Blasta's looks in the windows. Off, every window looks as DaylightUI draws it.",
                "Item tiles are gone again: the merchant, quest rewards, mail and reagents look as DaylightUI draws them.",
                "Buff reminders: DaylightUI's Missing buffs (/dui buffs) take over, with every buff on its own switch. Blasta's own reminder is gone; its cut corner stays as an option.",
                "Experience: DaylightUI's experience orbs show your gains; Blasta's gain animation is gone. Kills to the next level stays on the bar's hover.",
                "Spellbook: pages glide again, and Missing from action bars makes room for DaylightUI's new switches.",
                "Slants: the nameplate cast bar and the party resource bar follow DaylightUI's slant angle settings.",
                "Cut corners: every cut corner switch (windows, chat, damage meter, buff icons) is now together in General > Cut corners.",
            }, "2.4.3")
            local items = {}
            local windows = extras.BlastaWindowsGroup
            local corner = type(extras.MissingBuffCornerGroup) == "function" and extras.MissingBuffCornerGroup()
            for _, group in ipairs({ windows, corner }) do
                local item = type(group) == "table" and group.items and group.items[1]
                if item then items[#items + 1] = item end
            end
            local rows = {}
            if #items > 0 then y, rows = rowsUnder(holder, y + 2, width, ADDON, items) end
            holder.Refresh = function() refreshAll(rows) end
            current.hotfix243 = function(scope) if scope == ADDON then refreshAll(rows) end end
            return y
        end,
    }
end

local function windowsPage()
    return {
        title = T("New windows"),
        desc = T("Guild and collections in DaylightUI's look."),
        build = function(holder, width)
            local y = lines(holder, width, {
                "Guild window: J opens Blasta's own window. Chat grouped by who wrote it, the members online beside it, a members list with search and sorting, and a card that slides out for whoever you click, with notes and buttons.",
                "Collections window: Shift+P opens mounts, pets, toys and heirlooms as a list with the picked one's model beside it, and appearances as a grid of your character in each look.",
                "Inspect window: the same layout as your character sheet, with its borders, gradients and item levels, and the talents in Blasta's layout.",
            }, "2.4.2")
            local items = {}
            for _, group in ipairs({ extras.GuildWindowGroup, extras.CollectionsWindowGroup }) do
                local item = type(group) == "table" and group.items and group.items[1]
                if item then items[#items + 1] = item end
            end
            local rows = {}
            if #items > 0 then y, rows = rowsUnder(holder, y + 2, width, ADDON, items) end
            holder.Refresh = function() refreshAll(rows) end
            current.windows = function(scope) if scope == ADDON then refreshAll(rows) end end
            return y
        end,
    }
end

local function more242Page()
    return {
        title = T("More in 2.4.2"),
        desc = T("Smaller things worth knowing."),
        build = function(holder, width)
            local y = lines(holder, width, {
                "Group finder: Quests & Zones starts on the zone you're in.",
                "Talents: a newly opened row wakes gently instead of flashing.",
                "Class icons on DaylightUI's person cards are round.",
                "Micro menu: Shop and Professions open again.",
            }, "2.4.2")
            local items = {}
            local zone = extras.ZoneActivityGroup and extras.ZoneActivityGroup.items and extras.ZoneActivityGroup.items[1]
            if zone then items[#items + 1] = zone end
            local rows = {}
            if #items > 0 then y, rows = rowsUnder(holder, y + 2, width, ADDON, items) end
            holder.Refresh = function() refreshAll(rows) end
            current.more242 = function(scope) if scope == ADDON then refreshAll(rows) end end
            return y
        end,
    }
end

local pages = {}
-- 2.4.5 first, then 2.4.4, the 2.4.3 hotfix, 2.4.2, then the 2.4.1 and 2.4 pages (still worth seeing).
for _, make in ipairs({ cornersPage, foodPage, more245Page, portraitsPage, hotfixPage, windowsPage, more242Page, ringPage, platesPage, morePage, coinPage, movedPage }) do
    local ok, page = pcall(make)
    if ok and page then pages[#pages + 1] = page end
end
if #pages == 0 then return end

-- Blasta's own mark at the top of the window's step list while its pages
-- show, in place of DaylightUI's; DaylightUI's comes back for its own pages.
local UI = DUI.InstallerUI
local LOGO = "Interface\\AddOns\\" .. ADDON .. "\\Media\\BlastaMenuIcon.tga"
local badge
local function ours(opts)
    return type(opts) == "table" and type(opts.over) == "string" and opts.over:find("^Blasta") ~= nil
end
local function showBadge(on)
    local frame = UI and UI.Frame and UI.Frame()
    local rail = frame and frame.rail
    if not (rail and rail.logo) then return end
    if on and not badge then
        badge = CreateFrame("Frame", nil, rail)
        badge:SetSize(144, 36)
        badge:SetPoint("TOPLEFT", rail.logo, "TOPLEFT", 0, 0)
        badge.icon = badge:CreateTexture(nil, "ARTWORK")
        badge.icon:SetTexture(LOGO)
        badge.icon:SetSize(32, 32)
        badge.icon:SetPoint("LEFT", badge, "LEFT", 0, 0)
        badge.text = (W.Font and W.TITLE) and W.Font(badge, W.TITLE, 20, W.COLORS and W.COLORS.text) or API.Text(badge, "title", "LEFT")
        badge.text:SetPoint("LEFT", badge.icon, "RIGHT", 6, 0)
        badge.text:SetText(extras.BlastaGradient and extras.BlastaGradient("BLASTA") or "BLASTA")
        rail:HookScript("OnHide", function() showBadge(false) end)
    end
    if badge then badge:SetShown(on) end
    rail.logo:SetShown(not on)
end
if UI and UI.SetPage then
    hooksecurefunc(UI, "SetPage", function(_, opts) pcall(showBadge, ours(opts)) end)
end

me.AddInstaller({
    title = "Blasta " .. VERSION,
    version = RELEASE,
    account = true,
    pages = pages,
})

function extras.ShowWhatsNew()
    if InCombatLockdown() then
        DEFAULT_CHAT_FRAME:AddMessage("Blasta: " .. T("What's new opens after the fight."))
        DUI.AfterCombat(extras.ShowWhatsNew, "blastaWhatsNew")
        return
    end
    -- The pages take the screen: Blasta's menu closes first.
    local panel = DUI.OptionsPanel
    if panel and panel.IsShown and panel.IsShown() and panel.Toggle then pcall(panel.Toggle) end
    if not me.ShowInstaller() then
        DEFAULT_CHAT_FRAME:AddMessage("Blasta: " .. T("What's new can't open right now; close the open guide first."))
    end
end
extras.WhatsNewVersion = VERSION
-- Shared with the Blasta tour (Tour.lua).
extras.GuideRow, extras.GuideText, extras.CoinSampleRow = settingRow, text, coinRow

extras.SlashHandlers = extras.SlashHandlers or {}
table.insert(extras.SlashHandlers, function(msg)
    local word = msg:lower():match("^%s*(%S+)")
    if word == "new" or word == "neu" or word == "whatsnew" or word == "news" then
        extras.ShowWhatsNew()
        return true
    end
end)

extras.Loaded("WhatsNew")
