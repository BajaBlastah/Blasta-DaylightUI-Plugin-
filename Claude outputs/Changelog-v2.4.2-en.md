# Blasta (DaylightUI Plugin) 2.4.2

Made for DaylightUI 2.4.1.

## What's new pages

- The pages shown after login (and with **/blasta new**) now open with two pages for 2.4.2: **New windows** (guild, collections, inspect, item tiles, with their switches) and **More in 2.4.2** (class buffs, group finder, talents, class icons, micro menu). The 2.4.1 and 2.4 pages follow as before.

## Guild window

- **Blasta guild window (test)** in **Blasta > Windows > Guild** (on by default): **J** and the guild button open Blasta's own guild window in DaylightUI's window look (header, tabs, moving and closing like DaylightUI's Friends window), in place of the game's guild and communities window. Three tabs:
  - **Chat:** the guild chat grouped by who wrote it: the name in its class color with the time once, then their lines in soft white, a line for each new day. The members online stand beside it with level, zone and rank, and a box to write in sits below. Item and player links can be clicked.
  - **Members:** everyone, online first, with class icon, level, zone or when they were last online, rank and note. A search box, **Show offline**, **Sort** by name, class, level or rank (kept per character), and **Invite member** for those allowed to invite.
  - **Info:** the message of the day and the guild information.
  - **Member card:** a click on a member, in the chat's column or the members list, widens the window and slides in a card beside the list, like DaylightUI's Friends window: class icon, name, rank, online, away or busy (or when last online), level, class, zone, note and, for officers, the officer note, with **Whisper** and **Invite to group** while they're online and **Edit note** / **Edit officer note** where your rank allows. A second click closes it. A right-click still offers whisper, group invite and the game's window.
  - Class icons in the lists are round, zoomed past the art's own frame, with no grey square behind them.
  - The message of the day and the guild information are read out of combat only (the game blocks it in a fight); in a fight the window shows the last ones read, so opening it there no longer causes an "action blocked" error.
  - The icon in the header opens the game's window for a while (communities, ranks, the guild log, officer tools); it goes out of sight again once closed. In a fight, without a guild, or with the switch off, the game's window shows as itself. Turning the switch off needs a reload.

## Collections window

- **Blasta collections window (test)** in **Blasta > Windows > Collections** (on by default): **Shift+P**, the collections button and collection links open Blasta's own window in DaylightUI's window look, in place of the game's account collections, like the guild window. Tabs for **Mounts**, **Pets**, **Toys**, **Heirlooms** and **Appearances** (each one only where the game's window shows it: an empty pet or toy collection has no tab). The first four have a list on the left and the picked entry on the right:
  - **The list:** a search box, favorites first, then collected, then not collected (dimmed, with **Hide not collected** to leave them out, kept per character). Each line shows the icon with a 1 px edge, the name and where it comes from. Shift-click links it in chat, a right-click offers the main action, favorite and **Link in chat**.
  - **The card:** the mount's or pet's model, or the toy's or heirloom's icon, with its name, what it says, where it comes from, and its buttons: **Summon** / **Dismount** for mounts, **Summon** / **Put away** for pets, **Use** for toys (out of combat), **Create** for heirlooms, and **Favorite**.
  - It always opens on its own tabs, also when the game's window was last left on a page it doesn't have.
  - Mount and pet models stand in the middle of their stage.
  - The header shows how many of the tab's entries you have collected.
  - **Appearances:** the class to show and the slot icons along the top (head to ranged, a weapon kind for weapon slots), and below them a grid of your character wearing each collected appearance, page by page, in black tiles with a 1 px edge. Hover shows the item, Shift-click links it, the mouse wheel turns the page.
  - The swap icon in the header opens the game's window. In a fight or with the switch off, the game's window shows as itself. Turning the switch off needs a reload.

## Inspect window

- DaylightUI's **inspect window** now has the same layout as Blasta's character sheet with the equipment grid: the model on the left, the gear in two columns under **Armor**, **Jewelry** and **Weapons** headings, shirt and tabard as icons under the model, and the average item level in the footer. The slots look like yours too: the same quality borders round the icons, the quality gradients and the item level on the icon. Someone else's stats can't be read, so the gear takes the room your own sheet gives the stats. It follows the character sheet's layout setting (classic there, classic here), and the window is a little taller, like your sheet.
- The inspect window's **Talents** tab uses Blasta's talent layout too (when it's on): the trees on the shared background, the point thresholds beside the rows, the headings like your own book.
- The quality borders round the gear icons (yours and in the inspect window) step out by exactly their thickness in screen pixels, so they hug the icon evenly at any window scale, also right after scaling with Ctrl + mouse wheel.

## Talents

- In Blasta's talent layout a newly opened row wakes gently: each talent eases from gray into its colors under a soft warm glow that swells and settles, left to right, instead of DaylightUI's bump and full-strength flash on every tile. The light across the row is fainter and slower, and the row's number fades back more smoothly.

## Buff reminders

- **Class buffs** in **Blasta > Info > Buff reminders**: every buff your class can put on you or others is reminded of on its own switch, for every class. Priest: Fortitude, Inner Fire, Divine Spirit, Shadow Protection, and the racial ones for their race only (Touch of Weakness for Undead, Shadowguard for Trolls, Fear Ward for Dwarves). Mage: Arcane Intellect, armor, Dampen/Amplify Magic. Druid: Mark of the Wild, Thorns, Omen of Clarity. Warrior: Battle Shout. Hunter: aspect, Trueshot Aura. Warlock: Demon Armor, Soul Link. Shaman: Lightning Shield. Paladin: blessing, aura, Righteous Fury.
- All on by default, the situational ones off (Fear Ward, Dampen/Amplify Magic, Soul Link, Righteous Fury). Where there's a choice (blessing, aspect, armor, aura) a menu says which one to cast; any of them counts as there. The group versions (Prayer of Fortitude, Arcane Brilliance, Gift of the Wild, Greater Blessings, ...) count too.
- **Group versions in a group:** in a group (your own subgroup in a raid), Fortitude, Divine Spirit, Shadow Protection, Arcane Intellect and Mark of the Wild are reminded of as **Prayer of Fortitude**, **Prayer of Spirit**, **Prayer of Shadow Protection**, **Arcane Brilliance** and **Gift of the Wild** once you've learned them, whenever anyone in the group lacks every version; the icon counts who has it (2/5). Solo, the single version on you is enough. Without the group version learned yet, it works as before.
- A class buff of yours you had added by hand isn't reminded of twice any more: while its built-in switch is on, the built-in one (with its group version) takes over.
- A class buff added by hand as a custom reminder counts every version of it now: Divine Spirit is satisfied by Prayer of Spirit (as in a dungeon group), Fortitude by Prayer of Fortitude, a blessing by its Greater blessing, any rank. Before, only the exact buff counted, and the reminder stayed.
- **Custom reminders** are now for what no class buff covers: food, flasks, elixirs, scrolls, or another class's buff.

## Item tiles

- **Item tiles like the character sheet** in **Blasta > Windows > Character** (on by default, with the Blasta character sheet on): the merchant's goods and buyback, quest rewards in the quest dialog and the quest log, mail attachments and recipe reagents get the character sheet's look. The quality ring in the sheet's border thickness (even at any window scale), the quality gradient behind the tile in the sheet's style when that's on, and the item level on equipment icons (not on stacks).
- Under a gradient DaylightUI's own faint grey tile box is left out, so there's one shape (the gradient with its slant), not a square grey box behind it as well. Hovering a tile shows a soft light in the gradient's own shape (cut corner included) instead of DaylightUI's square box, which stays hidden on hover too. Tiles without a gradient (poor quality) keep the box.
- The gradient's cut corner is only drawn where no text reaches it: a tile whose name or line runs into the last stretch keeps a square end, so no text ever sits over the slant. The thicker ring grows outward, so the names keep their room.

## Class icons

- **Round class icons** on the cards beside DaylightUI's lists (Friends, Allies, Who, Find a group) and on the guild window's member card, like the guild window's lists: zoomed past the art's frame and cut to a circle.

## Group finder

- **Start on your zone** in **Blasta > Windows > Group Finder** (on by default): picking **Quests & Zones** (or another category that lists zones) starts on the zone you're in. **Find a group** shows only that zone's groups, **List yourself** ticks it. Pick another activity, or all of them, as before. Dungeons are left alone.

## Chat micro menu

- **Shop** in the Blasta micro menu opens the shop again instead of an "action blocked" error: the menu's rows are now secure buttons that click the game's own buttons.
- **Professions** in the Blasta micro menu opens DaylightUI's profession window again (the last profession you used, like DaylightUI's key) and closes it when it's already open.
- The menu doesn't open during a fight, and closes at once when one starts.

## Chat

- **/pvp** and **/follow** are no longer brought back by DaylightUI's arrow-key recall in the chat box: put back by addon code, Enter ended in a "protected function TogglePVP()" error. Typed yourself they work as always.
