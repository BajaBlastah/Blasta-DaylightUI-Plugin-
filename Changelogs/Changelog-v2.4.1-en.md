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
