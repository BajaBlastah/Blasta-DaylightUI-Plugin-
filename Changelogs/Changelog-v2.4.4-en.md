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

