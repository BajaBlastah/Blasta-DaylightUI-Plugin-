-- SPDX-License-Identifier: GPL-3.0-or-later
-- One switch for Blasta's own look in DaylightUI's windows. Off, every window
-- looks the way DaylightUI draws it: the game's guild and collections windows
-- (in DaylightUI's skin), DaylightUI's inspect window, square
-- class icons on the person cards. Each part keeps its own switch too; this one
-- turns them all off at once. The parts read the setting themselves
-- ("blastaWindows"), so this file only offers the switch.
local ADDON, extras = ...
local G = extras.German
G["Blasta window style"] = "Blasta-Fensterstil"
G["Blasta's look in the windows"] = "Blastas Look in den Fenstern"
G["Blasta's guild and collections windows, the inspect window in the character sheet's layout (gear grid, borders, gradients, talents) and round class icons on person cards. Off: every window as DaylightUI draws it. Each part also has its own switch. Needs a reload."] =
    "Blastas Gilden- und Sammlungsfenster, das Betrachten-Fenster im Aufbau des Charakterfensters (Ausrüstungsraster, Ränder, Verläufe, Talente) und runde Klassensymbole auf Personenkarten. Aus: jedes Fenster so, wie DaylightUI es zeichnet. Jeder Teil hat zusätzlich einen eigenen Schalter. Braucht ein Neuladen."
extras.BlastaWindowsGroup = { label = "Blasta's look in the windows", items = {
    { type = "toggle", key = "blastaWindows", label = "Blasta window style", blastaSince = "2.4.3", reload = true,
        desc = "Blasta's guild and collections windows, the inspect window in the character sheet's layout (gear grid, borders, gradients, talents) and round class icons on person cards. Off: every window as DaylightUI draws it. Each part also has its own switch. Needs a reload." },
} }
extras.Loaded("BlastaWindows")
