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
