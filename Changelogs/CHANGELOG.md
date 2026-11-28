# Blasta (DaylightUI Plugin) 2.4.5

Made for DaylightUI 2.4.3.

## Unit frames

- **Health bar corner cut** for the **player**, **target**, **target of target**, **party** and **raid** frames (Blasta > Unit frames, by each frame's slant; the target of target sits on the Target tab): **Off**, **Bottom left** or **Bottom right**. A small corner of the health frame is cut off at that end. An integrated power bar shares the corner, the frame's border and fill stay inside the cut, and the dispel highlight follows the cut edge. The end with the corner keeps no slant of its own.
- **Dragon behind the target frame** (Blasta > Unit frames > Target, under DaylightUI's **Elite and rare crest**): the dragon sits behind the target frame, its portrait and the target of target instead of over them. **Test the target dragon** shows an elite target to compare both layers; click again to end it.

## Food and drink

- **Show food and drink side by side** (Blasta > Action bars > Food and drink): food and drink share one bar instead of two stacked ones, each half with its own time. The divider moves with the bars as they slide out, and when one of them ends first the other takes the whole bar. The bar keeps the angled end it has under the frame, under the power bar or in its free position. Side by side, the bars show only their times.
- **Buff food line:** a thin line on the food bar marks the moment the well-fed buff starts, ten seconds into eating. It shows for meals longer than ten seconds, stacked and side by side.
- **Preview food and drink bars** starts the food partway in, so the buff food line passes by during the preview.
- **Show food and drink names** (added in 2.4.4) is gone again. Stacked, the bars show "Food" and "Drink" as before 2.4.4.

## Menu

- **Options that can't do anything are grayed out:**
  - **Buff reminders:** every row under **Show aura reminders** while the reminders are off.
  - **Cut corner on missing buffs:** while DaylightUI's Missing buffs are off, wear a shape of their own (circle, diamond...) or Blasta's own buff reminder is on.
  - **AFK screen:** **Show session details** while the Blasta AFK layout is off.

## What's new

- The What's new window (/blasta new) has three pages for 2.4.5: the health bar corners, with two sample frames and the settings for the player, target and target of target plus the dragon layer; food and drink, with live samples of the stacked and side by side bars counting down with the buff food line, and their switches; and the smaller changes. It opens once more after login.

# Blasta (DaylightUI Plugin) 2.4.4

Made for DaylightUI 2.4.3.

## Buff reminders

- **Blasta's buff reminder is back** (Blasta > Info > Buff reminders), because I like mine better than DaylightUI's. It works as it did in 2.4.2: every class buff on its own switch, the group versions in a group, food, flasks and scrolls added by hand, the cut corner and the key binding "Cast the next missing buff". Your earlier settings are still there. DaylightUI's **Missing buffs** (/dui buffs) shows the same buffs: turn one of the two off, or each missing buff shows twice.

## Portraits

- **Blasta's own portrait shapes are removed** (Global portrait shape: rounded, diamond, hexagon, octagon). Portraits use DaylightUI's own shape again (Unit frames > a frame's Portrait > Shape: round, square or angled), and the saved pick is cleared. The raid marker ring follows DaylightUI's shapes as before.
- **Portrait on its own for the small frames:** **Portrait position** and **Icons stay on the frame** for the **pet**, **target of target** and **focus target** frames (Blasta > Unit frames, under each frame's portrait). On its own, the portrait leaves the frame and gets its own handle in unlock mode, as DaylightUI's player, target and focus portraits do. A click on it still targets, a right-click opens the menu.

## Cast bars

- **Spell names on cast bars stay steady:** a name too long for the bar is cut short once when the cast starts, leaving the room the cast's widest time takes ("8.8" under ten seconds, "88.8" for a longer cast), and keeps its letters for the whole cast. Before, it ended at the time's edge, and since the time narrows as it counts down, letters came and went. All cast bars (yours, target, focus, party).
- **Cast bar slides out from** for the **target** and **focus** cast bars (Blasta > Unit frames, under each cast bar's position): **The power bar**. With the power bar on its own and the cast bar under the frame (slides out), the cast bar hangs under the power bar instead, with its width and angled ends. Your own cast bar already can in DaylightUI: **Player > Cast bar > Your cast bar slides out from: The power bar**.
- **Food and drink bars:** **Bar position: Below the power bar** (Blasta > Action bars > Food and drink). With your power bar on its own they slide out from under it, after your cast bar and swing timers when those hang there too, with the power bar's width and angled end. Below the player frame they now only follow a cast bar and swing timers that hang under the frame as well.
- **Show food and drink names** (Blasta > Action bars > Food and drink, on by default): off, the bars show only the time left, told apart by their color.

## Menu

- **Each frame's aura settings sit with the frame now:** Blasta > Unit frames > the frame's tab (Player, Target, Party, Raid, More frames), on an **Auras** card. Before, they had their own tabs on Blasta > Auras & DoTs. What applies to every frame stays there: aura bars, the auras' look on all frames, DoT fill, finisher damage and Shadow Word: Death. The settings themselves are unchanged.

## Fix

- Changing the resource bar's slant (for example **Slant both ends**) could stop DaylightUI's layout with "Texture already has the maximum number of mask textures (3)". A layer that already wears masks of its own (Blasta's bar effects) now keeps only the slanted end it has when a second one would go past the limit. Its own angled edge already cuts the other end.

# Blasta (DaylightUI Plugin) 2.4.3

Made for DaylightUI 2.4.3.

## What's new pages

- The pages shown once after login (and with **/blasta new**) open with a **Hotfix 2.4.3** page: the Blasta window style switch, item tiles gone again, DaylightUI's missing buffs taking over (with the cut corner switch), the experience orbs, the spellbook and the slants. The 2.4.2, 2.4.1 and 2.4 pages follow as before.

## Cut corners in one place

- Every cut corner switch is together now in **Blasta > General > Cut corners**: **Cut corner on all windows** (was Windows > General), **Chat panel corner** (was World > Chat), **Damage meter corner** (was Info > Damage meter corner), **Cut player buff display icon corners** (was Info > Buffs) and the new **Cut bottom-right corner of missing buffs**. They keep their settings.

## DaylightUI 2.4.3

Blasta now runs alongside DaylightUI 2.4.3. Where DaylightUI does a thing itself now, Blasta's version steps aside.

- **Buff reminders:** Blasta's own buff reminder (**Blasta > Info > Buff reminders**) is removed. DaylightUI's **Missing buffs** (**/dui buffs**) cover the same buffs and more: raid buffs with their group versions, class buffs, mage armors, weapon poisons and imbues, food, scrolls, elixirs, stones, oils and spells you add, each on its own switch. With both on, the icons showed twice. Its key binding "Cast the next missing buff" is gone with it.
- **Cut bottom-right corner of missing buffs** in **Blasta > General > Cut corners** (on by default): DaylightUI's missing buff icons get Blasta's cut bottom-right corner, as Blasta's buff reminder had, with the count moved out of the cut. Only with DaylightUI's square or cropped shape; its other shapes stay as they are.
- **Experience bar:** Blasta's gain animation is removed. DaylightUI's experience orbs show gains now, and both moved the same bar. **Kills to the next level** on the bar's hover stays (**Blasta > Info > Experience bar**).
- **Spellbook:** DaylightUI's spellbook glides between pages again with Blasta loaded (Blasta's filter swallowed the motion). The **Missing from action bars** chip sits in the free space between DaylightUI's new switches at the bottom left (**Hide lower ranks**, **Hide passives**) and **Click-cast**, with a shorter label when the window is narrow.
- **Slants:** the nameplate cast bar's angled ends follow DaylightUI's nameplate **Slant angle**, and the compact party resource bar follows the party frames' own angle when they have one. The action bar slants already followed the unit frames' **Slant angle**.

## Item tiles

- The character sheet look for DaylightUI's item tiles (from 2.4.2) is removed again: it caused bugs. The merchant (goods and buyback), quest rewards in the quest dialog and the quest log, mail attachments and recipe reagents look as DaylightUI draws them again, with no extra border, gradient, cut corner or item level on the icon. Its switch in **Blasta > Windows > Character** is gone too.

## Blasta window style

- **Blasta window style** in **Blasta > Windows > General** (on by default): one switch for all of Blasta's looks in the windows. Off, every window looks as DaylightUI draws it: the game's guild and collections windows (in DaylightUI's skin) in place of Blasta's, DaylightUI's own inspect window layout and talents, and square class icons on the person cards. The guild and collections windows keep their own switches, greyed out while this one is off. Needs a reload.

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
- Under a gradient DaylightUI's own faint grey tile box is left out, so there's one shape (the gradient with its slant), not a square grey box behind it as well. Hovering a tile lifts its gradient instead. Tiles without a gradient (poor quality) keep the box.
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

# Blasta (DaylightUI Plugin) 2.4.1

Made for DaylightUI 2.4.1. Checked against every DaylightUI 2.4.1 change Blasta works with: every Blasta part still finds what it hooks.

## What's new pages

- The **What's new** pages after login show again once, now for 2.4.1, with 2.4.1's news first and a green **New in 2.4.1** mark on each: the reworked **raid marker ring**, a new page for **raid markers on nameplates** (an enemy and a friendly preview plate side by side, with the layer and friendly marker settings), a page with the smaller 2.4.1 news (aura reminder counts, comparing chat links, **Keep raid sizes horizontally centered**), then 2.4's coin colors. **Now in DaylightUI** also names the 1 px aura borders and DaylightUI's spell costs.
- The **Blasta tour**'s aura page shows **Square buff icons** in place of the removed 1 px aura borders.

## Moved to DaylightUI

- **1 px aura borders:** DaylightUI 2.4.1 sets the border round each unit frame's buff and debuff icons on its own: **Unit frames → (frame) → Auras → Icon borders** (0 to 4 px, debuff and buff colors, dispel glow). Blasta's **1 px aura borders** switch is removed. Where it was on, every frame that still had DaylightUI's 2 px now has 1 px, so the icons keep their look. Nameplate auras keep Blasta's own 1 px switch.

## Unit frame auras

- DaylightUI 2.4.1's **Icon borders** now work on party and raid frames while Blasta is on. Blasta's aura fitting, aura bars and square icons left the frame's border settings out when they placed the aura groups, so party and raid icons always kept the default border.
- **Square buff/debuff icons** and Blasta's icon heights follow DaylightUI's border width on every frame instead of always fitting a 2 px border. A changed icon border no longer brings the rounded corners back until the next reload.

## Party frames

- **Compact party resource bar:** with a party portrait, the bar's fill runs from end to end again. DaylightUI 2.4.1 starts the resource line's fill where the portrait ring crosses it, which the compact bar, sitting apart from the ring, doesn't need.

## Action bars

- **Resource costs on buttons** says where DaylightUI 2.4.1's new **Show spell costs** is (Action Bars → Text): DaylightUI shows each spell's full cost, Blasta what's still missing or left over. Both can run; keep them in different corners.

## Raid marker ring

- The chip beside the arrow that took the marker off is gone: **remove marker** is now a ninth symbol in the ring itself, between the cross and the skull, so it opens, lights up and animates like the markers.
- The symbols sit closer together: the ring is a little narrower (its outer edge at 1.65 portrait radii instead of 1.8), with all nine spread evenly around the portrait. The markers always keep clear of the portrait and of the ring's edge: on a small portrait the ring widens just enough for them. The preview on the "What's new" and tour pages follows.
- **Open the marker ring** has two more choices: **Alt-click on the portrait** and **Shift-click on the portrait** open the ring with no arrow at all. The click button over the portrait is only there while the key is held, so a plain click on the portrait still does what it always does (casting on your target included), in combat too. The arrow choices are now called **Arrow: on click** and **Arrow: on hover**.
- **Show the arrow only on mouseover** (new): the arrow stays out of sight until the mouse is on the target frame, then fades in, in combat too.

## Nameplates

- **Raid marker layer** (new) on Blasta's Nameplates page, beside DaylightUI's raid marker size and position: **Behind the health bar** (DaylightUI's own), **Over the health bar** (in front of the bar and its border, under the name and numbers) or **Over everything**. A marker placed on the bar no longer hides behind it. Position, size and nudges stay DaylightUI's.
- **Friendly raid markers on their own** (new switch, on Blasta's Nameplates page under Health & Names): friendly plates get their own raid marker size, position, nudges and layer, so a marker on a friendly NPC or player can sit somewhere else than on enemies. Each value follows the enemy one until you change it; reset makes it follow again. Off, friendly plates use the enemy settings and Blasta keeps your friendly values for next time. The preview there has an **Enemy / Friendly** chip: the friendly plate shows its marker, and in Design mode it can be dragged and resized.
- The nameplate preview in the options shows the chosen marker layer too; it always drew the marker behind the bar.

## Tooltips

- Equipment comparison works on items clicked in chat again: holding Shift over Blasta's card of a chat link shows the comparison. The game only compared while the mouse was on its own hidden tooltip, which Blasta's card can outgrow or sit apart from.
- Items linked in chat compare on mouseover too: pressing Shift while the link's tooltip is up adds the comparison, and letting go removes it (unless the game's "always compare items" option is on). `/blasta compare` prints what the comparison sees on each Shift, for bug reports.
- No more flicker when comparing a clicked chat item: the game put the comparison away whenever the mouse slipped from its hidden tooltip onto Blasta's card and showed it again on the way back. While Shift is held over the card, Blasta keeps the comparison up on its own.
- The fact bar of a clicked chat item (armor type, item level, required level) shows its full border again; its bottom edge could vanish at that card's scale.
- Recipes (trainer and profession window) show the made item's equip effects as short values, the same way item tooltips do: "+13 Shadow damage", "+20 Attack Power", "+15 Healing" among its other values instead of the long "Equip: Increases damage done by..." text.
- Recipes (plans, patterns, formulas) show their own binding in the header again, such as Soulbound or Binds when picked up. The header showed the binding of the item the recipe makes, so a plan looked tradeable when it wasn't. The made item's binding now stands with that item further down.
- Less flicker when Shift compares in DaylightUI's windows (the profession window's made item and others): they compare their own way and draw the tooltip again on Shift, which showed the game's comparison tooltip for a frame before Blasta's card. Blasta now makes the comparison cards in the same moment the comparison is built.
- While DaylightUI's Disenchant stays on in the bag window, an item's card sits just above the hovered slot instead of growing down over it.
- A Blasta card that's up no longer hands its tooltip back to the game for a passing moment. While a tooltip is drawn again (Shift, a window redrawing it, item data arriving, its spot not known yet) it is briefly empty or unplaced; that showed the game's tooltip for a frame before the card came back. Those moments are now waited out with the game's tooltip kept hidden. `/blasta compare` also names each moment a comparison falls back to the game's tooltip.
- Fixed Blasta tooltips remaining visible after leaving a spell, item, aura, or other tooltip source during combat. Tooltip cards now close immediately when their fade animation is skipped, including with animations disabled or when combat begins just as a tooltip closes.

## Aura reminders

- Buff item reminders (buff food, scrolls, flasks...) show how many of the item are left in your bags, at the icon's corner like an action button. With none left the icon stays grey without a number.

## Loot window

- Fixed a Lua error (DaylightUI Tips.lua:160) on the bags' Disenchant button while Disenchant stays on: DaylightUI handed its tooltip a hint with nothing in it. Blasta leaves such a hint out.
- Fixed a Lua error (LootFrame.lua:434, GetSlotIndex) with square loot borders: DaylightUI could repaint a loot row's button before the game had given the row its loot slot. Blasta now waits for the row's slot and styles it then.

## Raid frames

- Raid frame move handles now reject drag starts during combat before calling the protected movement function. Blasta's raid centering also leaves positioning untouched during combat.

- Added **Keep raid sizes horizontally centered** under **Blasta → Unit frames → Raid → Raid 10**. Raid 10, 20 and 40 keep the same horizontal center when both larger sizes use **Same as Raid 10** and neither has its own position. Custom layouts retain DaylightUI's positioning.

# Blasta (DaylightUI Plugin) 2.4

Made for DaylightUI 2.4.0: a raid marker ring on the target's portrait, equal coin shares in the loot feed, bag text sizes at the bank too, and two things DaylightUI now does itself, so Blasta's own versions are gone and your choices move over.

## What's new

- **What's new pages:** after login Blasta shows what a new version brings, once per account, in DaylightUI's own setup guide window right after DaylightUI's pages. For 2.4: the raid marker ring with a moving preview on your own portrait and its three settings, the coin colors with sample rows and the choice, and what moved to DaylightUI. Settings on these pages apply at once.
- See them again any time with **Blasta → General → What's new → Show what's new in 2.4**, or `/blasta new` (`/blasta neu`).
- **Blasta tour:** one page per area of Blasta (unit frames, cast bars, auras, nameplates, action bars, bags and loot, windows, world and info, tooltips) in the same window, each with the live preview from that page of Blasta's menu and the settings most worth trying. Only what your Blasta really has shows up: an area with nothing loaded is left out. Start it with **Start the tour** on Blasta's **Overview** or `/blasta tour`; it never opens by itself, and Blasta's menu closes when it starts.
- Blasta's **Overview** also has a button for **What's new**, and its "New in Blasta" list shows the 2.4 news.

## Target frame

- **Raid marker ring** in **Blasta → Unit frames → Target → Portrait** (off by default): a small arrow on the target's portrait opens a dark ring around it with DaylightUI's eight raid markers. Click one to mark your target and the ring closes; the chip beside the arrow takes the marker off.
  - **Open the marker ring:** **On click**, or **On hover** for marking quickly: the ring opens as soon as the mouse is on the arrow and closes a moment after it leaves.
  - **Marker arrow position:** moves the arrow anywhere around the portrait's rim, in degrees clockwise from the top (135, bottom right, by default). The chip follows on the same line.
  - **One piece with the portrait:** the arrow and the chip wear the portrait's own band, in its width and colors. The ring's edge is a thin 2 px line in the same colors (or gradient), without the band's black outline, and follows the portrait ring on every new target.
  - **Round or square:** with a square or angled portrait, the ring is square too, its markers on the corners and the middles of the sides, the arrow sits on the square's edge, and the arrow and the chip wear the portrait's square frame.
  - **Animation:** the ring grows out of the portrait in a short animation, the markers riding out and growing with it, the chip rolling out of the arrow and the arrow turning; closing runs it all back in. With DaylightUI's motion off it opens and closes at once.
  - **No tooltips in the way:** the marker or chip under the mouse lights up in your accent color instead. The arrow shows no tooltip on hover either.
  - Blasta's Shadow Word: Death marker on the target's health bar fades out under the open ring.
  - Works in combat too, like DaylightUI's leader drawer. Out of combat the ring also closes on a new target or a click elsewhere. In a raid, the arrow only shows for the leader and assistants.

## Loot feed

- **Coin color → All coins** now gives each coin looted an equal share of the bar, from the highest to the lowest: half each for two coins, a third each for three, with a short soft blend between them. Before, the colors ran as one long gradient, so the lower coins barely showed.

## Bags and bank

- **Bag category text size** and **Bag stack count size** now apply to the bank and to the window for the bank and alts too, not only to the bags.

## Moved to DaylightUI

- **Breath bar edges:** DaylightUI 2.4.0 sets each end of the breath bar on its own: **Skins → Alerts and timers → Breath bar left end / right end** (Straight, Leans / or Leans \). Blasta's **Left edge direction** and **Right edge direction** for the breath bar are removed. Your choices carry over: top corner out is the usual angle, bottom corner out the flipped one. The fatigue and feign death bars follow, as before.
- **Reverse unit frame slant:** DaylightUI 2.4.0 has a menu for each end of every unit frame (player, target, target of target, focus, pet, party, party pets, raid and PvP frames), and attached bars lean with it. Blasta's **Reverse unit frame slant** is removed. Where it was on, both ends of that frame are now flipped in DaylightUI, so the frame keeps its look. Each end can now be changed on its own.

## Experience bar

- DaylightUI 2.4.0's bar animations on the experience and reputation bar now end exactly where Blasta's angled or rounded ends do, instead of showing past them. This also covers a style picked or changed later.
- Both ends flipped (bottom corner out on both sides) now uses DaylightUI's own shape, border and shadow included, instead of two half bars.

## Angled ends

- The nameplate health bar, the compact party resource bar and the other Blasta bars with **Left/Right edge direction** use DaylightUI's own flip for both ends, so a flipped end gets DaylightUI's border and shadow. With an older DaylightUI, Blasta falls back to its previous way.
- Blasta's 11 bar animations (Frost, Arcane … By class) also show in DaylightUI 2.4.0's new bar animation choice for the experience and reputation bar.

# Blasta (DaylightUI Plugin) 2.3

## Windows

- **Cut corner on all windows** in **Blasta → Windows → General**: every DaylightUI window gets the same cut corner at the bottom right as the chat and the damage meter: character window, talents and spellbook, professions, social, group finder, mail, quest and talk window, vendor and trainer, bags and bank. The cut is a little larger than on the chat. The resize grip runs along the cut and stays clear of the window's buttons. Off by default.

## Bags

- Fixed: **B** could stop opening the bags until the next reload. If Blasta's filter bar or **Old quest items** ran into an error while the bag was being laid out, DaylightUI kept the unfinished, empty bag. Now DaylightUI lays the bag out on its own, the filter goes back to **All** and the error is reported once (BugSack, `/blasta report`).
- Category headings, stack counts, item borders and quest marks get the same protection: an error there no longer interrupts the bag.
- **Old quest items** opens the bag the same way DaylightUI does at the bank, without opening the game's bags, and only starts once the bag window is ready.

## Character window

- The same protection for **C**: an error in Blasta's character window additions can no longer keep the window from opening.
- Enchantments in the equipment list are shown in a soft enchanting gold, so they stand apart from item names and durability colors.
- In the equipment grid, an enchantment and the durability stay on one line. Without room, the durability is shortened to "Dur. 100%" ("Haltb." in German), then the enchantment ends in "..."; the durability itself is never cut, and the tooltip shows the full enchantment.

## Talents

- **Blasta talent layout (test)** in **Blasta → Windows → Talents**: talent icons at DaylightUI's own size on a shared Daylight background, the tree name with its icon over a thin line, and the point thresholds (0, 5, 10 …) beside the rows. Talents you can't pick yet (too few points in the tree, or the required talent missing) are gray, and show their colors while you hover them. A talent that becomes available fades from gray into its colors along with DaylightUI's wake animation, and a newly reached row lights up: its number glows in your accent color and a light runs once across the row. With DaylightUI's motion turned off, these switch at once. On by default; turn it off to get the previous view back. Only your own talent window changes; inspect and Legacy trees keep their look.
- `/blasta check` includes the talent layout.

## Loot feed

- **Coin color** in **Blasta → World → Loot → Blasta loot feed**: looted coins no longer always show a gold gradient. **Highest coin** (the new default) uses the highest coin looted: gold as soon as there is gold, silver for silver and copper, copper for copper alone. **All coins** blends from the highest coin looted to the lowest and skips coins at zero. **Always gold** keeps the previous look.
- The loot feed preview shows a copper, a silver and a gold row (2g 34s 56c for the whole gold to silver to copper gradient), so each coin color can be checked right away.

## Loot window

- The square one-pixel icon border no longer jumps between thicknesses when the skin resizes the icon or the window is scaled, and DaylightUI's round outline no longer flashes up for a frame when the loot list builds a new row.

## Tooltips

- Disenchanting materials (dusts, essences, shards and Nexus Crystal) show their auction price even if you haven't seen the item yet this session.

## Nameplates

- Nameplate debuffs keep Blasta's size. A debuff that appeared on a plate during a fight kept DaylightUI's size until the fight was over, and DaylightUI's refit after combat or a scale change also reset it. Blasta now sets its size in the same moment DaylightUI sizes the icon.

## Performance and maintenance

- **Buff reminders** only listen to aura changes on you and your party. Before, every aura change on every nameplate and raid member in range reached Blasta and was thrown away there, many times a second in a fight.
- Removed an unused aura preview, five unused helpers and a dozen unused local variables. Nothing you can see changes.

# Blasta (DaylightUI Plugin) 2.2

## Character sheet

- **Character sheet layout** chooses between **Classic**, with the equipment around the model, and the new **Equipment grid**. Existing profiles keep their earlier choice until you pick one.
- The equipment grid puts the model on the left, every equipment slot in the middle under **Armor**, **Jewelry** and **Weapons**, and the stats on the right. Each group ends with a single slot on the left (feet, neck, ranged), so the gaps line up. Shirt and tabard sit as icons below the model, and the window grows a little taller when the screen has room.
- Group headings use the same font, colors and one-pixel underline as the stat headings.
- Below the model, the average item level and the overall durability sit beside two icons, with tooltip labels. The item level icon is DaylightUI's own.
- **Show durability at or below** now works in the grid. With item names on, the durability percentage appears in the line under the name, after the enchantment if there is one. With icons only, a small dot on the icon marks worn gear.
- **Quality gradient style** offers **Automatic**, **Fade out** and **Cut corner**. Cut corner keeps a faint tint to the end and cuts only the lower corner away from the icon. Automatic uses Cut corner in the grid and Fade out in the classic layout.
- In English, the durability line reads "Durability 42%" instead of an internal text key.

## Training

- When several cities charge the same discounted price, the tooltip shows one line: **Same price everywhere** when no trainer city charges more, otherwise the cities by name. The lowest total at the bottom of the window follows the same rule.

## Bags

- New items stay in **Recent** for its full duration instead of going straight into Blasta's material groups, such as **Leather**. With **Also show new items in their group**, they appear in Recent and in their material group. With Recent turned off, Blasta sorts them directly as before.
- **Also show new items in their group** is translated into German.
- **Old quest items** filters the bag to quest items whose known quests are no longer in your quest log. Select a stack and click again to delete it. Requires QuestieDB. Quest starters, active quest items and locked or protected items are skipped, and everything is checked again right before deletion. Bag tooltips mark these items as **Related quest not in quest log**.

## Loot

- The square one-pixel loot icon border no longer falls back to the original frame when the skin rebuilds a loot row right after Blasta styles it.

## Info panel

- Money in narrow data texts drops copper, then silver, to fit, and shortens very large gold amounts only in the narrowest slots. The tooltip keeps the exact amount.

# Blasta (DaylightUI Plugin) 2.1.1

## Fixes

- Target outlines follow the left nameplate edge when Top corner projects or Bottom corner projects is selected, including after target updates and plate reuse.
- Preserve Glowey's Addon Skins settings across reloads. The legacy migration copies only Blasta-owned settings, keeps existing Blasta values, and leaves the Addon Skins profile intact. This prevents disabled Blizzard Auction House and Auctionator switches from being reset.

# Blasta (DaylightUI Plugin) 2.1

## Compatibility

- Blasta's AFK card follows the AFK screen position set in DaylightUI 2.2.6's Unlock mode.

## Tooltips

- Spell and equipment tooltips use a single compact facts row. Equipment shows armor class or weapon type, item level, and required level. Rings and trinkets use the type **Jewelry**. The slot and binding share one line above the strip.
- The equipment strip uses DaylightUI's quality color for item level and its category colors for armor and weapon types. Required character levels show in green when met and red when too high.
- Tooltip frames and facts strips have a slightly deeper bottom-right cut. The item strip has a continuous outline along the cut. The icon's quality border follows its own cut and aligns with the strip's left edge.
- Linked item comparisons use the rendered card widths to choose a side. When horizontal space is tight, comparison cards can stack vertically.
- Food, potions, and other items show the required level beside the item type when both fit.
- Profession tools and items without an equipment slot use the compact item header, with type and binding on one line and no equipment strip.

## Loot and inventory

- DaylightUI bags have separate font-size controls for category headings and their counters, and for the stack counts on item icons.
- An optional merchant shortcut sells eligible stacks from a category when you right-click its heading. It includes combined stacks and skips locked and protected items. The shortcut is off by default.
- Category sales use DaylightUI's coin formatting for their chat summary. A reporting error no longer interrupts cleanup or blocks the next sale.
- Category sales switch from the game's Buyback tab to the shop before selling. Items under **Recent** can be sold the same way. Shift-right-click still opens the Recent menu.

- When loot does not fit, **Make room for loot** slides out on the side with space and shares the loot window's frame. The drawer stays readable above the shared background, and closing it restores the standard loot window.
- The drawer shows sellable poor and common stacks that would make enough room, ordered by the vendor value of the whole stack. Hearthstones, quest items, and items with no vendor value are excluded. Stacks worth more than the loot are highlighted.
- **Replace** rechecks the selected stack and its destination, then deletes the stack and automatically attempts to take the loot as soon as space is confirmed. Blasta retries once if necessary. WoW can still require its own confirmation for certain items.
- Choose Blasta or Delete Cheapest Item per character from a DaylightUI dialog when both are installed. The choice is also available from **Loot** settings.
- Loot window icons can use a square one-pixel quality border or the original style. The square border is reapplied when WoW reuses a loot row and keeps the native quest indicator.
- Reuse one bag snapshot when comparing several loot items. Refresh the drawer on relevant bag or item-data changes and skip repeated layout updates.

## Icon feedback

- Aura reminder icons show a white outline on hover that follows the cut corner.
- Quest tracker item buttons show a hover outline and report recognized range, cooldown, or usability restrictions in the tooltip.

## Settings

- Under **World & moments**, **Loot** combines the loot window, bag space helper, loot rolls, and loot feed. **Chat** combines chat corners, the micro menu, and whisper windows, with selectable previews.
- Under **Info panel & buffs → Buffs**, the minimap aura corner option now sits with spacing and animation. Existing settings are retained and the overview links to their new locations.

# Blasta (DaylightUI Plugin) 2.0

## Tooltips

- Spell tooltips group cast time, cost, range, and cooldown into a compact strip, with the spell school near the title and the rank aligned with the title on the right.
- Tooltip icons have a small cut in the bottom-right corner. The border follows the cut and uses the item's quality color where applicable.
- Hold **Shift** over an item in your bags to see the vendor and auction values for the total quantity across your bag stacks. The price label shows the quantity, and bank items are excluded.
- Removed the auction price's **Seen … ago** line from Blasta item tooltips.

## Chat and damage meter

- Choose **Off**, **Bottom left**, or **Bottom right** for the chat and separate damage meter windows. Each has its own setting.
- The chat setting also styles Blasta's chat micro menu, whisper tiles, and whisper windows.
- The damage meter reserves space below its rows so the cut stays clear of progress bars, names, and amounts.

## Buffs and unit frames

- The minimap buff display offers optional cut-corner icons and even spacing between categories.
- Minimap buff and debuff slide animations are suppressed by default to avoid replaying on refreshes during looting and combat transitions. Restore them in Blasta's buff settings.
- Aura reminders offer a cut bottom-right corner.
- The friendly-target outline blends with Blasta's dispel highlight and gives the highlight priority when it appears.

## Settings

- **New in Blasta 2.0** links to the updated features. New settings are marked on their own pages.

# Blasta (DaylightUI Plugin) 1.9.8

## Spellbook training

- The **Training** tab in DaylightUI's spellbook now works without What's Training? installed. Blasta supplies the WoW: Forever data for all nine classes, including spell ranks, requirements, quest rewards, weapon skills, hunter pet abilities, and warlock grimoires. The bundled data includes its MIT license and source attribution.
- Training tooltips list discounted trainer factions together under **Training discounts**, directly below the regular cost. Equally cheap options are both marked. The prices are estimates based on your current reputation.
- The Training tab shows the lowest estimated total for a trainer faction that covers all currently learnable paid spells.
- When What's Training? is enabled, a DaylightUI dialog lets you choose which add-on supplies the Training tab for this character. Use `/blasta training` to change the choice later.

## Tooltips

- Tooltips opened by clicking a link in chat have a working close button on the Blasta panel.
- Blasta honors DaylightUI's **Spell and item IDs** setting for spells, buffs, and debuffs. The spell ID is shown once, even when Blasta's detail rows are hidden.

## Action bars

- Equipped items use the regular action bar border. The stock green outline stays hidden after equipment changes.

## Quest tracking

- An optional setting tracks quests in your current zone and frees slots by untracking quests elsewhere. Pinned quests and your priority quest are protected. Tracking waits until you land after a taxi ride or flight.

## Maintenance

- Removed two unused helpers and two legacy Lua files that were no longer loaded.

# Blasta (DaylightUI Plugin) 1.9.7

## Character window

- Fixed a Lua error when opening the character window with an empty equipment slot on DaylightUI 2.2.4, including when Blasta's character-window styling is disabled.
- Enchantment text uses DaylightUI's accent color when the old enchantment color is unavailable. Durability warnings retain their own colors.

## Loot feed

- Loot quantities and bag totals stay at their configured text size when stacks merge. The count has a sharper, higher-contrast style, and the bag total uses a valid color code.

# Blasta (DaylightUI Plugin) 1.9.6

## Nameplates

- Under **Blasta → Nameplates → Threat**, choose **Pull threshold**, **Relative threat**, or **Both threat values**. The pull percentage matches the target frame on your selected enemy. Relative threat can exceed 100%.
- **Threat state colors** color the number independently of the display mode. By default, green means you hold aggro, yellow warns of a possible change, and red means aggro is elsewhere. Unavailable states use a neutral tint. **Green while holding aggro** can swap green and red.
- Fixed the fitted debuff row spacing being deferred on live plates in combat. Live plates and the preview now use the same spacing calculation.

## Cast bars

- DaylightUI 2.2.2 and later draw channel ticks on your own cast bar. Enable them under **Unit frames → Player → Cast bar → Channel ticks**.
- Blasta still supplies tick markers for other unit cast bars and enemy nameplates. Older DaylightUI versions can still use Blasta's own player markers.

## Tooltips

- Item tooltips show each RestedXP guide once, even when its first entry carries the guide heading.
- Disenchant results show material prices and their expected value, using DaylightUI's remembered prices when Auctionator has none. If some material prices are missing, the total is labeled as a minimum.

- The Buff Reminder tooltip shows the rank the button casts.

## Character window

- Fixed a Lua error in equipment rows on DaylightUI versions that use the accent for enchantments.

Compatibility checks were run against DaylightUI 2.2.3.

# Blasta (DaylightUI Plugin) 1.9.5

## Nameplates

- Enable **Threat %** under **Blasta → Nameplates → Threat**. It is off by default and uses DaylightUI’s existing per-enemy threat number in a group or with a pet.
- Drag the number in Design mode. Its position, font and size are shared with DaylightUI’s nameplate settings.
- The optional color gradient runs from green at 0% through yellow to red at 100%. Tanks can reverse it to make 100% green.

## Fixes

- Blasta’s settings tabs wrap onto additional rows as the window narrows. The settings below move down to leave room for all tabs.
- The target-frame preview draws the spell name and remaining cast time in front of the cast bar without clipping them at the slide animation’s top edge.
- The red auto-attack flash follows slanted action buttons and fills square buttons all the way to their corners.

Compatibility checks were run against DaylightUI 2.2.1.

# Blasta (DaylightUI Plugin) 1.9.4

## Chat

- **Blasta Micro Menu** opens from the three dots in the chat header with a short slide and fade. It includes the World of Warcraft: Forever menu entries, their tooltips, and your current keybindings.
- Choose whether the menu opens above the left or right edge of the chat, or beside it on the right. The settings preview shows the selected position, and the top line follows DaylightUI's accent settings, including class colors.
- The micro menu is opt-in. While it is enabled, Blasta hides the standard menu. Turning Blasta's menu off restores the previous DaylightUI setting.
- **Whisper conversation from the chat's edge** now has an animated preview showing how the chat frame extends around the conversation.

## Flight timer

- **Land early** is a compact text action centered below the flight timer. The banner extends around it and keeps DaylightUI's background settings.
- When WoW offers early landing, the action can appear even if DaylightUI has no intermediate stop recorded. The separate WoW button is hidden while the integrated action takes over. The settings preview shows the new placement.

## Loot roll window

- The roll window now has the same cut bottom-right corner as Blasta's tooltips. The roll markers sit farther left to clear the corner.
- An optional square loot icon uses a one-pixel quality-colored border. The **Loot Roll Window** tab previews the corner, roll markers, and icon.

## Loss of control

- New layout with the remaining time inside a cut-corner effect icon and the effect name above a thin countdown line.
- Resize the indicator from **28 to 72 px**. The entire indicator stays centered on its mover, and the **Test** button runs a timed sample at the actual in-game position.
- The ring remains available. The settings preview shows one style at a time.

## Nameplates and tooltips

- Added a vertical spacing slider for nameplate debuff rows. **0** keeps automatic spacing, and the preview shows the gap when multiple rows are configured.
- Fixed duplicate quest progress on mob tooltips when the objective text already included the count. The progress appears once beside the drop chance.


# Blasta (DaylightUI Plugin) 1.9.3 — 2026-11-21

## Tooltips

- Quest-mob tooltips show your progress and the drop chance on the same row. Drop rates come from Questie when its drop-rate option is enabled, even if Questie’s own tooltips are turned off.
- Hold **Shift** to see party progress. Each identified player is listed once, and completed objectives are shown in green.
- Item tooltips show a colored **GS** label below the icon.
- Spell tooltips show the spell’s own cooldown and omit the global cooldown.
- Fixed a jump to the bottom-left corner at combat start when DaylightUI temporarily moves the original tooltip off-screen.
- Repeated tooltips reuse quest progress until the quest log changes.

## Professions

- The selected recipe’s **Profit** section can use saved Auctionator prices when DaylightUI has no price for an item. The section shows material costs, expected sale price, the auction house cut, and estimated net profit when prices are available.
- The recipe list keeps DaylightUI’s profit column visible with Blasta’s skill-up chance subtitle enabled.

## Chat

- Whisper buttons above the chat show full names and wrap as needed. Unread counts, pins, and click actions are preserved.
- The whisper layout avoids a second layout pass when a conversation opens above the chat.

## Unit frames

- **Level badge position:** DaylightUI handles the position and shows a single pair of offset sliders. Those same sliders also adjust the badge on the portrait ring when Blasta is active.

## Removed from the release package

- Retired code for Blasta’s old flight timer and its RestedXP Elegant skin. Both files were already outside the add-on’s load list.


# Blasta (DaylightUI Plugin) 1.9.2 — 2026-11-20

Made for DaylightUI 2.0. Checked against every DaylightUI 2.0 file Blasta works with: every Blasta part still finds what it hooks.

## Tooltips

- **The frame of DaylightUI's cards** — No colored frame all around anymore: DaylightUI's own tooltip border and background (its thickness and opacity settings), a colored light along the top (the item's quality, a player's class or reaction, a spell's school) and the cut bottom-right corner, like DaylightUI 2.0's rich tooltips.
- **DaylightUI's text colors** — The name and item level in the quality's light color; armor type, slot and binding in DaylightUI's colors (cloth, leather, mail, plate, weapons, jewelry…); a stat's number in its stat color with the word in DaylightUI's text color; armor, damage, speed and damage per second numbers in the accent; equip, use and enchantment effects in DaylightUI's green; damage and healing numbers in spell descriptions in their colors; stat changes in DaylightUI's green and red. A requirement you don't meet and armor or weapons you can't use stay red.
- **Placed like DaylightUI's tooltips** — The hidden game tooltip is now exactly the card's size and the card lies on it, as DaylightUI 2.0 does with its own cards. So DaylightUI places it: beside a recipe in the profession window instead of over the recipe list, turned to the other side where the screen runs out.
- **Comparison cards in a row** — Beside the main card, away from what you hover, on the side with room for all of them. They no longer slide over each other at the screen edge.
- **Soft fade out** — The Blasta card fades out like DaylightUI 2.0's tooltips, instead of DaylightUI's fading copy showing the hidden game tooltip for a moment. Not while a window just refills its tooltip, so the profession window no longer flickers.
- **Spell macros** on your action bars (a @mouseover heal, say) get Blasta's spell tooltip for the spell they cast. The current client already names a spell macro's spell on the button, which Blasta reads now; else it finds the spell through the macro or the tooltip's own lines.
- **Shadow damage and the other schools** — "Increases damage done by Shadow spells…" read as Spell Damage on German clients whose wording doesn't say "durch Schattenzauber". Blasta now finds the school anywhere in the line: +13 Schattenschaden, +20 Feuerschaden and so on.
- **Healing items** show healing and spell damage on their own lines ("+8 Healing", "+3 Spell Damage") instead of one spell power value.
- **One card at a time** — DaylightUI 2.0's rich cards stay off while Blasta's tooltip style is on.
- **Buff tooltip** — Blasta's card also covers DaylightUI's own buff tooltip. The aura icons on unit frames, nameplates and beside the minimap show the client's own tooltip, which no addon can reach.

## Character window

- **Item level text size** — The item level on the equipment icons has its own size (6–20). **Blasta → Windows → Character window**.
- **No needless second line for item names** — A name just a little too long for the room beside its icon stays on one line and reaches a bit further toward the model instead of breaking.

## Talents

- **Talent rows with their points** — Each row of a talent tree shows how many points in that tree it takes (0, 5, 10 …) on its left, with a band across the tree: reached rows normal, the next row in your accent color, the rest dimmed. Under each tree's name: how many more points open the next row ("3 more to open row 6"). Also in the inspect window.

## Chat

- **Whisper conversation from the chat's edge** — A whisper conversation opened beside the chat slides out as part of it, the way DaylightUI's damage meter slides out of the minimap. On by default: **Blasta → World & moments → Whisper conversation**.

## Nameplates

- **Cast bar text like your own cast bar** — On enemy cast bars the spell name and the cast time each get a text size and can each be moved. **Cast bar height** is now also on Blasta's cast bar tab. All of it shows in the options preview. **Blasta → Nameplates → Cast bar**.

## Experience bar

- **Border, corners and shadow are DaylightUI's** — DaylightUI gives the experience bar its own border, corners and shadow (**Info panel → Experience bar → Own border and shadow**). A border or shape you had set in Blasta moves over once. Blasta's slanted ends, text positions and gain effects stay.

## Crowd control alert

- **Icon fills the ring** up to its inner edge.
- **Nothing jumps at the end** — Ring and text fade out where they are.

## Profession window

- **Tidier Learnable header** — Just how many you can learn now; the sort link is one word, **Category** or **Skill**, and no longer runs into the title.

## Fixed

- **Nameplate aura heights** no longer fall back to DaylightUI's size now and then.
- **Recipes no longer stay red in the bags after a skill-up.**
- **Options messages** — Blasta's pages no longer report "missing label" or "no default for mapTravelRoutes".
- **Moving the time on nameplate cast bars** no longer causes an error on enemy plates ("Can't measure restricted regions").

## Removed (DaylightUI has them now)

- **Tooltip border thickness** — DaylightUI 2.0 has its own (Tooltips → Look). Your value was stored under the same name, so it stays.
- **Shorten nameplate names** — DaylightUI shortens long nameplate names to initials itself (Nameplates → Name → Shorten long names). If Blasta's switch was on, DaylightUI's is turned on once. Blasta's abbreviated target names on the target frame stay.
- **Flight timer extras** — DaylightUI's flight timer is a banner that floats over the world with your route; Blasta's options for the old bar had nothing left to work on.
- **Old 1.9.5 outline code** — DaylightUI draws thin outlines again.
- **Old files Blasta no longer loaded** — The former skins of other addons and the old RXP extras.


# Blasta (DaylightUI Plugin) 1.9.1 — 2026-11-19

Made for DaylightUI 1.9.5. Every Blasta setting still works with it.

## Profession window

- **Professions panel** — A column on the right of DaylightUI's profession window, part of the same window: every profession you know as a card with its icon, skill and maximum, a bar (orange at the rank's limit, green when maxed) and what's next, under Primary and Secondary. Click a card to switch to that profession; hover it for details. The profession tabs above the list are hidden while the panel is on. **Blasta → Windows → Professions panel**.
- **Learnable recipes** — Recipes you could learn now or soon show at the bottom of the recipe list, in DaylightUI's own style: names colored by how likely they give a skill point (orange, yellow, green, gray), with the skill needed, where to learn them (trainer, vendor, drop, quest) and what's still missing. Click one for its requirements, skill range and materials. Sort them by **skill** or **category** with the link above the group. No separate trainer window needed. Recipe data from [WhatsTraining](https://github.com/fusionpit/WhatsTraining) (MIT, see THIRD-PARTY.md).

## Nameplates

- **Fit debuffs to the nameplate** — Set how many debuffs per row and how many rows (1–3). Your debuff size stays; only when a full row would stick out past the health bar do the icons shrink until it fits exactly edge to edge. Replaces DaylightUI's *Max debuffs shown* while on. **Blasta → Nameplates → Nameplate auras**.
- **Right edge direction** — The right end of enemy nameplates can now lean the other way too: **Top corner projects** (DaylightUI's look), **Bottom corner projects** or **Straight**. The fill, heal and shield bars, the target glow and a cast bar set to follow the plate turn with it. Next to **Left edge direction** in **Blasta → Nameplates**.
- **Lines inside the bar follow the left end** — The fill's edge, heals and shields, the DoT veil, the execute line and Shadow Word: Death's mark now always lean like the plate's left end, so the plate keeps its perspective whichever way the right end leans. With a straight left end they follow the right end; with a straight right end they stay upright.
- **Cast bar flush under the plate** — The cast bar's top edge now runs exactly along the health bar's bottom edge, corner to corner, and its ends continue the plate's lean. It no longer shrinks or shifts in the options preview.
- **Elite dragon on the turned-over corner** — With the right end turned over, the elite dragon moves in to the bar's top-right corner.
- **Centered on the bar as drawn** — The name, debuffs and other pieces centered above or below the bar now sit on the middle of the bar's slanted edge, not the middle of its frame, so they no longer lean a few pixels left with Blasta's left edge shapes.

## Look

- **Crowd control alert as a ring** — When you're stunned, feared or silenced, the alert shows the icon round in the middle with the time on it, a ring around it that runs down with the effect, and the name underneath. Works in combat too. Icon size, ring thickness, color (accent, class or your own), track opacity, the name and the text sizes of name and time are adjustable, with a live preview above the settings. Off by default: **Blasta → World & moments → Crowd control alert**.
- **DaylightUI's new font rendering** — Blasta's own texts (bag item levels, aura bar texts and the like) use DaylightUI 1.9.5's new outline (SLUG) like the rest of the interface, with the old outline as a fallback.

## Performance

- **Nameplate auras** — With all of Blasta's nameplate aura options at DaylightUI's look (no square icons, thin borders, own heights or fitted debuffs), Blasta no longer looks at nameplate aura changes at all. In a fight these come many times a second for every plate in range.
- **Dispel highlight** — Without motion the highlight is checked five times a second instead of forty; with motion it pulses as smoothly as before.

## Fixed
- **AFK screen clock** — The big clock no longer runs its digits into each other: with DaylightUI 1.9.5's new outline it grew too thick at that size, so the clock now has a soft shadow instead.
- **Channel tick markers on your cast bar** — DaylightUI 1.9.5 moved your cast bar's card to the player frame's page, so Blasta's **Channel tick markers** switch had vanished there. It's back (Unit frames → Player → Cast bar), and Blasta now finds the card wherever DaylightUI puts it. A switch you had on stays on.

## Party frames

- **Dispel highlight with a detached power bar** — On party frames whose power bar (or portrait) sits apart from the frame, the dispel highlight now covers just the frame again instead of reaching into the gap.

## Unit frames

- **Reversed power bars slanted at both ends** — With **Reverse unit frame slant** on, a power bar slanted at both ends (the player's, or the target's or focus's on its own) now turns over with its fill: wider at the bottom, so the fill's edge follows the bar's end instead of leaning against it. Blasta also hands DaylightUI's own fill flip through again, so the power cost shade, bar lights and bar moments lean with the fill, and bars flipped in DaylightUI's settings (power bar, cast bar, swing timer) keep their flip. Flight timer, breath bars and nameplates use the same flip. Thanks to [AlexisWalravens](https://github.com/AlexisWalravens) ([pull request #2](https://github.com/BajaBlastah/Blasta-DaylightUI-Plugin-/pull/2)).


# Blasta (DaylightUI Plugin) 1.9.0 — 2026-11-18

**Two big changes, so nothing gets confusing:** the plugin is now called **Blasta (DaylightUI Plugin)** (before: Daylight Blasta), and **all of its settings moved into its own menu**. Blasta is a plugin by its own author, not part of DaylightUI: please send Blasta bugs to Blasta, not to the DaylightUI team. Made for DaylightUI 1.9.4.

## New name

- **Blasta (DaylightUI Plugin)** — The name DaylightUI asks every plugin to carry, in the game's addon list (in Blasta's blue-to-lime colors), in Key Bindings and in the login message. Inside DaylightUI's options it just says Blasta. Your settings stay as they were.

## Blasta's own menu

- **Everything in one place** — Every Blasta setting sits in Blasta's own section of DaylightUI's options window (`/blasta`). DaylightUI's pages show only DaylightUI again: no Blasta rows, badges or notes left in them.
- **Ten pages** — Overview, Unit frames, Auras & DoTs, Nameplates, Action bars, Info panel & buffs, Tooltips & money, Windows, World & moments and General. Long pages have tabs, e.g. Player, Target, Party, Raid, More frames, Look and Cast bars on Unit frames.
- **Short help on every tab** — The first card of each tab starts with a line on what the tab is for, in German or English by Blasta's language. The Windows and World tabs also have buttons that open the window they change (group finder, spellbook, character window, bags, quest log, world map).
- **Tall tooltip preview** — The Tooltips page shows the Blasta tooltip tall in a column on the right of the options window, with view chips for an item, your own item, a spell, a buff, a player, an enemy and a quest. Click **Item** again for a recipe or a quest item. The preview reads real tooltips, so it looks exactly like in the game: an item, recipe or quest item from your bags, a spell from your bars, one of your buffs, yourself, your target and a quest from your log, at the same width as in the game. Only when there's none of a kind does a made-up sample stand in. Click a part of it to jump to its setting.
- **What's new** — The Overview lists what this version adds, each with a **Show** button that opens its setting. New rows carry a "New" tag on their pages.
- **Reset this tab** — The last card of every tab ends with a button that puts only that tab's Blasta settings back to their defaults (click twice). DaylightUI's own settings shown there stay as they are.
- **Search finds the right rows** — Searching DaylightUI's options for "menu", "blasta" or "light" no longer lists every Blasta row. Blasta's rows match their English text and the language Blasta shows.
- **Live previews with Design mode** — Unit frame and nameplate tabs show DaylightUI's live preview of that frame on top. DaylightUI's Design mode works there: drag Blasta's parts like the leader crown or the PvP badge into place, and they save where they belong.
- **Clearer names** — The flight master bar and the breath and fatigue bars sit together under **Flight & breath bars**, each card named after its bar.
- **Smaller heading** — Blasta's heading in the options list is DaylightUI's normal size again and reads just "Blasta".
- **Nothing lost** — Every setting keeps its value. Settings that extend a DaylightUI feature still save with that feature, and a line on the card says when its DaylightUI module or switch is off.

## Nameplates

- **Interrupt hint** — An enemy's cast bar lights up while you could interrupt it right now: the cast can be interrupted and your interrupt is ready (DaylightUI knows it by class, rank, stance and form). Pulsing or steady, in a color of your choice, on every enemy or only your target. Off by default: **Blasta → Nameplates → Interrupt hint**.
- **Move the cast time** — The remaining time on enemy cast bars has its own left/right and up/down sliders and can be dragged in Design mode.
- **Interrupts with Blasta's cast bar edges** — When a cast bar with Blasta's own right edge is interrupted, the pieces now follow that edge. DaylightUI 1.9.4 keeps the red "Interrupted" bar for a moment itself, so Blasta no longer holds it.

## Unit frames and auras

- **Dispel highlight fits your class** — "Only mine" is now **Only what you can remove** and on by default: the highlight shows only effects your class can remove. New: **Only while you can cast it** hides it while your dispel can't be cast right now (in a form without it, silenced or out of mana). To see every dispel type again, switch it off on the card.
- **Finisher damage color works again** — DaylightUI 1.9.4 no longer splits the damage left by kind, so Blasta keeps its own record of your finishers (Rupture, Rip and the like) and colors their share separately again.
- **Raid marker in Design mode** — The raid marker on the target and focus frames has left/right and up/down sliders and can be dragged in Design mode.

## Character window

- **Health and power bars** — Health and your power (mana, rage, energy) sit as two bars on top of the stats, in place of their rows. The rest of DaylightUI's list stays as it is. Hover a bar for its tooltip. Off by default: **Blasta → Windows → Character → Health and power bars**.

## Compatibility

- **Check after DaylightUI updates** — After login Blasta checks that every part found what it needs in DaylightUI. If one stays off, it says so once in chat per DaylightUI version. `/blasta check` lists it again, and `/blasta report` adds it to the bug report.

## Bar animations

- **Blasta animations on their own** — Blasta's animations (Frost, Arcane, Holy, Nature, Shadowflame, Lava, Radiance, Wild, Storm, Poison, By class) are no longer in DaylightUI's "Bar animation" list. Each bar's card on Blasta's pages has its own **Blasta animation** choice, with the live sample, speed, strength, colors and "Only in combat". A bar that wore a Blasta animation keeps it: the pick moves over by itself.

## Action bars

- **Finer size and spacing** — Half-pixel button sizes and spacing down to −10 are Blasta's own sliders now (Action bars → Bars), the same settings as DaylightUI's. DaylightUI's own sliders are as DaylightUI made them.

## Removed (DaylightUI does it now)

- **Zone levels on the world map** — DaylightUI 1.9.4 shows the hovered zone's level range itself (Game window skins → World map → Zone levels). Blasta's own label is gone; the zone title still shows the level range of the zone you're in.
- **Group finder side by side** — DaylightUI 1.9.4 shows groups and solo players side by side in a wide window, with its own resize grip. Blasta's two columns and its own window width are gone. The filters, several dungeons, level ranges and one-click applying stay.

# Daylight Blasta 1.8.0 — 2026-11-18

## Info panel

- **Exact money is now opt-in** — The full gold, silver and copper amount no longer shows by default, since it often got cut off in the minimap info panel. Turn it on under **Blasta → Info panel & buffs → Data texts → Show exact money**.

## Dungeon finder

- **Side by side** — Groups and solo players show in two columns. Find a group opens wider for it, and below about 600 px of list width it goes back to one column, also while you drag the window smaller. Find a group remembers its own width; right-click the resize grip to reset it.
- **Opens by itself** — The filter window now opens with Find a group on Dungeons. Closed by hand, it stays closed until you open Find a group again.
- **Several dungeons** — The dungeon list in the filter window now takes several picks. It stays open while you tick dungeons, and groups for any of them show. "All dungeons" clears the picks; the button reads e.g. "Gnomeregan +2".
- **Already in the group** — The filter window has a new section to pick roles and classes a group must already have. Pick several and only groups with all of them show.
- **Solo players and open roles** — With open roles picked, solo players who can fill one of them still show instead of being hidden.
- **Level ranges** — Every dungeon in the filter list and every listing in Find a group shows its suggested levels in DaylightUI's colors (dimmed below you, a warning above). A listing for several dungeons shows one range over all of them.
- **Apply** — A group's card has an "Apply" button: it whispers the leader a short note with your level, class, roles and the dungeon (the picked ones when it's listed for several), then reads "Applied". Shift-click opens the whisper with the note to change first. `/blasta apply <text>` (or `/blasta bewerbung`) sets your own note; {level} {class} {roles} {dungeon} are filled in, `reset` brings back the default.
- **Group card** — The card beside the list no longer has a lighter background: it's see-through like the rest of the window, with a thin line between list and card.
- **Playstyle** — The German "Ziehhilfe" now reads "Mitziehen".

## Training

- **Everything ahead** — The Training page's footer shows, beside "Learn now costs", what all spells still ahead cost together: learnable now, the next levels and later, pet spells and those waiting on a requirement (not talent spells, weapon skills, known or ignored ones). Red when it's more than you carry.

## Shadow Word: Death

- **Slanted marker** — On a slanted target frame or nameplate the kill estimate's line and glow now lean with the health bar's angled edge (also with "Reverse unit frame slant"), instead of standing straight.

## Tooltips and money

- **Daylight coins everywhere** — Prices other addons add to tooltips (Auctionator's auction and vendor prices), every money box the game updates (merchant, mail, quests) and Auctionator's auction house lists now use DaylightUI's coins. Switch: **Blasta → Tooltips & money → Daylight coins everywhere**, on by default.
- **Sell price per piece** — On a stack the game's sell price was for the whole stack while Auctionator's prices are per piece. The sell price now follows Auctionator: one piece, and "Sell price x20" for the stack with Shift (or the other way round, by Auctionator's "Shift for stack price" setting). Switch: **Blasta → Tooltips & money → Sell price per piece**, on by default.

## World map

- **Boat and zeppelin routes** — Builds on DaylightUI's "Boats and zeppelins" symbols. Hovering one on a zone map draws its route as a bold solid line, with an arrow where it leaves the map. On continent and world maps a small dock symbol stands at each dock and shows its routes on hover. Lines are solid gold with a thin dark edge so they read on any map. Switch: **Blasta → World & moments → World map → Boat and zeppelin routes**, on by default.

## Zone title

- **German texts** — "Discovered", "Resting" and a few other late additions (Only in combat, Kills to the next level, Blasta report, the zone title settings) now show in German. They never reached the German table before.

## Removed

- **Addon skins** — Blasta no longer skins other addons (RareScanner, BugSack, Delete Cheapest Item, Keep or Toss, Does It Die, Camping Kit, Loot Triage, OpenMap, Spoken, Forever Fishing, Polestar, Glowing Bars, Books on Map and GearQuest). The AddonSkins page in Blasta's settings is gone, and skin switches other plugins add stay on DaylightUI's own Game window skins page. Please use **AddonSkins by Glowey_** for these skins. Old skin settings stay in your profile but do nothing.

## Fixes

- **Frame shape** — The "Frame shape" option no longer errors when DaylightUI's corner setting is empty.
- **Nameplate shape** — Angled nameplates no longer depend on DaylightUI's border setting being filled in.

# Daylight Blasta 1.7.1 — 2026-11-17

Works with DaylightUI 1.9.3.

## Experience bar

- **Gain animation** — New experience shows at once as a light piece, and the fill runs after it with a soft light on its tip: quick for a kill, longer for a big quest turn-in. Kills in a row carry on without restarting.
- **Level up** — The fill runs to the end, a band crosses the full bar, the bar drains back to the left, and it fills again. The rested part grows back after it.
- **Reputation waits** — When a quest gives experience and reputation together, the reputation bar shows after the experience animation instead of covering it.
- **Settings** — Switch and test button under **Info panel → Gain animation**. DaylightUI's rising "+N" stays. Needs Motion effects.
- **Kills to the next level** — Hovering the bar shows about how many more kills the level takes, worked out from the experience of your last ten kills. Switch under **Info panel → Gain animation**.

## Bar animations

- **Only in combat** — A new switch under each bar's **Animation strength** lets the animation rest outside a fight and start when one begins. The preview on the settings page keeps moving.

## Tooltips

- **Live preview** — DaylightUI's Tooltips page now shows a Blasta tooltip at the top that changes as you move a slider. Chips pick an item, a comparison, a spell or a unit. The sample item has a line of every kind: name, small print, base stats, bonus stats, enchantment, effect, prices and source.
- **Click a line, find its setting** — Hovering a line in the preview names its text size, and a click jumps to that slider.
- **Three clear cards** — The Blasta rows no longer sit in the middle of DaylightUI's Look card. They have their own cards: Blasta tooltips, Tooltip text sizes, and Tooltip icon and header. The text sizes go from top to bottom in the order the lines appear, each named after the lines it changes, with a button to reset them.
- **No doubled rows** — Tooltip position, cursor offsets, scale and background no longer show twice.
- **Zoom** — The preview has DaylightUI's zoom slider, from 0.6x to 1.6x, to look closely at small text or fit a tall tooltip.
- **Your item** — A new chip shows something you actually wear (your weapon first) through the real Blasta tooltip, so your own gear shows how your settings look.

## Bug reports

- **/blasta report** — Opens a window with Blasta's and DaylightUI's versions, the game version and language, which Blasta parts are on, your other addons and this session's latest Blasta errors, ready to copy into a GitHub issue.

## Zone title

- **Zone title extras** — Three new switches for DaylightUI's zone title, under **Quality of Life → Zone title extras**, all off at first:
  - **Level range** — The levels the zone is meant for show under the title, colored like a quest of that level.
  - **Newly discovered** — When the game counts a place as newly explored, "Discovered" shows over its name.
  - **Resting** — Stepping into an inn or a city shows the place's name with "Resting" under it.
- A preview button plays the title for where you are, with the extras that are on.

## Swing timer

- **Fans out with the cast bar** — With DaylightUI 1.9.3's cast bar between your frame and the target's, "Retract swing timer while casting" no longer pulls the swing timers in, so they fan out under the cast bar as DaylightUI draws them.

## Fixes

- **"Opening - No Text" on the cast bar** — Picking up quest items and similar interactions now read "Öffnen" on German clients, instead of the game's untranslated spell name.
- **Bar moments on bars angled at both ends** — No more Lua error from the light bands for damage, heals and spent power on a bar slanted at both ends, like a power bar on its own with both ends angled. A band now keeps the frame's clip only at the empty end and lets its angled lead edge cut the full end, staying within the game's three masks per texture. Thanks to [AlexisWalravens](https://github.com/AlexisWalravens) (pull request #1).

# Daylight Blasta 1.7 — 2026-11-17

Requires DaylightUI 1.9.2.

## Settings in DaylightUI's menus

- **One menu** — Every Blasta setting that extends a DaylightUI feature now sits right beside that feature in DaylightUI's own menus. A small **BLASTA** badge marks each one, and cards that hold only Blasta settings read **From Blasta**.
- **Where things moved** — Nameplate auras are under **Nameplates → Auras**. Aura icons and the dispel highlight are on the unit frame pages, aura bars on **Player**, and bar effects under **Unit frames → Look**. Per-bar slants and pixel-aligned buttons are on **Bar Layout → Bars**, and resource costs on buttons under **Action Bars → Text**. The loot feed is under **Loot feed**, the character panel under **Character window**, and square spellbook icons and the dungeon finder on **Windows**. Zone level ranges are under **Game window skins → World map**. The experience bar, data text colors and info panel spacing are under **Info panel**, and the minimap buff layout and aura reminders under **Buffs**.
- **Blasta's own menu** — It keeps only what DaylightUI has nothing like: consumable bars, language, profiles and add-on skins.
- **One preview** — Blasta's own previews are gone. Aura bars, aura fitting, moved portrait icons, the dispel highlight test and the resource-cost sample buttons all show in DaylightUI's previews.
- **Design mode** — The leader crown, PvP flag, resting icon and level text can be dragged in DaylightUI's Design mode. So can the party portrait and the compact party resource bar in the party preview.

## Action bars

- **Finer button layout** — DaylightUI's button size slider on **Bar Layout → Bars** takes half pixels, and button spacing goes down to −10.
- **Resource costs** — Missing Rage and Energy now show on clients that keep power values restricted, with a separate green text for the surplus. Abilities in macros are recognized, and costs that depend on an inactive aura use the lowest cost.
- **/blastarage** — Prints why resource numbers do or don't appear, with one line per occupied action button.

## Bar animations

- **Eleven Blasta presets** — Frost, Arcane, Holy, Nature, Shadowflame, Lava, Radiance, Wild, Storm and Poison, plus **By class**, which picks one per class and follows the shown player's class on target, focus and party bars. Pick them under **Bar animation** on any page that offers it, including nameplates, cast bars and the swing timer. Needs Motion effects.
- **Hit and heal flash** — Hits and heals flash the bar's end.
- **Smaller files** — The animation sheets take about 8 MB instead of 54 MB and look and play the same.

## Tooltips

- **Clearer layout** — Item tooltips are sorted into parts: damage per second or armor first, then stats, equip effects, other addons' lines as a small label/value table, stat changes, and prices. Where the item comes from closes the tooltip, with the dungeon journal source, source paths and the item ID.
- **Less clutter** — The repeated slot and type line, duplicate prices and other addons' key hints are left out. Durability shows only on worn items: yellow under 50 %, red under 25 %.
- **Short equip effects** — Long equip texts read as values in English and German, such as "+26 Spell Power" or "+45 Attack Power · against Beasts". Conditions always stay visible.
- **Stat changes in two columns** — When comparing items, gains are on the left and losses on the right.
- **Text sizes** — Four new sliders set the size of base stats, bonus stats, enchantments and other effects.

## Bags

- **Blasta categories** — The switch (formerly "Enable BlastaBags") is at the top of **Bags → Categories**. It adds Blasta's material categories as DaylightUI categories.
- **Filter bar** — The Blasta filter bar has its own switch now.
- **Square item icons** — New switch under **Bags → Item icons**. With it on, quest items get a square gold border and quest starters a gold "!".

## Loot feed and party frames

- **Loot feed choice** — One switch picks DaylightUI's feed or Blasta's. With Blasta's on, choose **Blasta Standard** or **Blasta Elegant**.
- **Compact party resource bar** — While it is on, DaylightUI's own party power height and gap are grayed out, since the bar's own settings replace them.

## Removed

- **Quest level after the title** — DaylightUI shows quest levels itself now.
- **Blasta's own bag category lists** — Making, renaming, hiding and deleting categories is done on DaylightUI's Categories page.

## Fixes

- The target glow shows again in DaylightUI's nameplate preview for plates angled at both ends.
- The login message shows the full Blasta gradient again, not just blue.

## Performance

- Dispel highlights only listen for aura changes on your target and yourself.
- Class bar animations check new nameplates once per frame instead of once per plate.
- The Shadow Word: Death marker no longer allocates memory on each check.

# Daylight Blasta 1.6.2

## Bar effects

- **Damage and healing** — Damage briefly highlights the lost section of the player and target health bars, with optional sparks. Healing highlights the restored section on the player and target. Party members use shorter, particle-free damage and healing highlights. Enemy nameplates can show damage feedback.
- **Resource spending** — The spent part of your resource bar flashes after the cast succeeds and the resource value updates. The flash follows angled bar edges and sends a short fan of sparks from the new fill edge. Target and party bars can highlight readable resource drops. Focus feedback and a single target spark are optional.
- **Warnings** — A low-health heartbeat can pulse on your bar and at the screen edge. Full resources shimmer, and execute embers can appear on the target and enemy nameplates.
- **Controls and previews** — Set colors and strengths, preview effects on your own frame, or switch them all off under **Bar effects → General**. Your individual settings stay saved.

## Unit frames and auras

- **Compact party resource bar** — Position a shorter resource bar under or across each member's health bar. Adjust width, height, border thickness down to 1 px, both edge shapes, and horizontal and vertical offsets. The target outline follows the health bar. Requested by Pixel.
- **Remaining DoT damage** — Choose solid fill, diagonal hatching, wide diagonal bands, fine dots, or crosshatching on the target and enemy nameplates. Patterns use your chosen color and opacity, including on a separate finisher segment when DaylightUI supplies one.
- **Aura duration bars** — Icons snap to whole screen pixels to stay square at fractional UI scales.

## Performance

- The compact resource bar applies its width after you release the slider, reducing repeated group layout updates while dragging.
- Resource-cost overlays on action buttons refresh tracked costs when auras change. Modifier and target changes rescan action slots only when a tracked button uses a macro.

# Daylight Blasta 1.6.1 — 2026-11-16

- Bag organization filters follow DaylightUI 1.8.4's optional compact header and stay below its own filter rows. Category headings, list headers and item slots stay below the Blasta filter row when the bag layout changes.
- Both Blasta loot feeds use DaylightUI's localized skill-up parser when available.
