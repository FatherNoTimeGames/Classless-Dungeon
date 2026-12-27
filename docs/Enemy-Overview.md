[Home](Home.md) > [Enemy Overview](Enemy-Overview.md)

# Enemy Overview

**Status: STRUCTURE LOCKED.** All generated values, multipliers, thresholds, and CC weights in the linked specifications are provisional tuning candidates under the [Tuning & Validation](Tuning-&-Validation.md) → Tuning Protocol.

Generated enemies share the actor attribute and combat framework with recruits, using authored presets instead of random recruit generation. Generation, behavior, threat, and fixed V1 test enemies are documented separately.

## Confirmed Decisions

- **Stat architecture:** shared seven-attribute and derived-stat framework; authored enemy presets and reusable role/rank traits. Exact progression formulas remain to be tuned.
- **Scaling:** average active-party character level at mission launch is the initial progression reference. Exclude equipment, passive effects, temporary modifiers, and player meta progression from that reference. Test whether permanent growth later needs to supplement character level.
- **Difficulty:** balance progression around Normal, with Easy and Hard offering different challenge and expected rewards. Initially adjust health/damage, preserve ability timings, and keep the selected baseline for the whole mission, including later spawns.
- **Retired approach:** historical mission snapshots, Hub reset rules, derived-only enemy generation, and 0.5 gear/passive damping are superseded. See [Enemy Generation](Enemy-Generation.md) and [Retired Party Snapshot Scaling](Retired-Party-Snapshot-Scaling.md).
- **Sticky Aggro:** +10% melee / +30% ranged to switch targets; Taunt bypasses.
- **No global positional bonuses** for enemies, symmetric with players.
- **Shared caps:** enemies clamp to the same derived-stat bands as players.
- **Enrage timers:** parked, not locked.
- **V1:** hand-authored dummies; generator lands in V2.

## Related Pages

[Enemy Generation](Enemy-Generation.md), [Enemy Behavior](Enemy-Behavior.md), [Enemy Catalog](Enemy-Catalog.md), [Threat & Targeting](Threat-&-Targeting.md), [Encyclopedia](Encyclopedia.md), [Dungeon & Mission Design](Dungeon-&-Mission-Design.md)
