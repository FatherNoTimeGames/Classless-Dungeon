[Home](Home.md) > [Gear Slots & Silhouette](Gear-Slots-&-Silhouette.md)

# Gear Slots & Silhouette

> **Design status:** Armor XP uses a separate, role-neutral budget from qualifying combat actions and the coverage weights below. Armor mastery benefits use the same coverage weights as XP; numerical strength and partial-suit handling remain open. See [Skill XP](Skill-XP.md) and [Open Questions](Open-Questions.md).

Characters equip items across **9 slots**: 5 Armor, 2 Weapon, and 2 Jewelry. The silhouette is intentionally lean to preserve the Relative Delta Rule (see [Tuning & Validation](Tuning-&-Validation.md)) and to keep the controller-first character sheet navigable.

## Armor Slots (5)

| Slot | Coverage Weight | Notes |
|---|---|---|
| Head | Minor (1 XP share) | |
| Chest | Major (2 XP shares) | |
| Legs | Major (2 XP shares) | |
| Hands | Minor (1 XP share) | |
| Boots | Minor (1 XP share) | |

These weights divide the armor XP budget: Chest and Legs contribute 2 shares each; Head, Hands, and Boots contribute 1 each. With all five slots equipped, 4 Heavy pieces plus a Light helmet give 6 Heavy shares and 1 Light share: **6/7 Heavy and 1/7 Light**. The same role-neutral rule applies to qualifying combat actions without type-specific or additional defensive-practice awards. Empty slots direct their XP shares to [Unarmored](Skill-List.md#armor-skills). Smaller shares slow cross-training. Armor mastery uses the same coverage weights: with all five slots equipped, each type grants its coverage shares / 7 of its reference skill-level benefit. See [Skill XP](Skill-XP.md) and [Open Questions](Open-Questions.md).

## Weapon Slots (2)

| Slot | Notes |
|---|---|
| Main Hand | Determines auto-attack delivery, damage type split, and Damage Scaling profile. |
| Off-Hand | Shield, [Focus](Skill-List.md#support-skills) (including a Tome), second 1H weapon (Dual Wield), or empty (Fencer). Governs which Support Skills are active. |

See [magical equipment variants](Weapon-Data-Model.md#caster-equipment-variants) for hybrid off-hand options.

The off-hand slot is never "locked." It is either occupied or explicitly empty, and both states are meaningful (Fencer requires empty; Shield requires occupied).

## Jewelry Slots (2)

| Slot | Notes |
|---|---|
| Jewelry 1 | Ring or amulet; draws from the full affix pool. |
| Jewelry 2 | Ring or amulet; draws from the full affix pool. |

Both jewelry slots are unrestricted. Build-defining, high-impact affixes are not sequestered to a single slot. A character may wear two rings, two amulets, or one of each. Jewelry does not participate in normal armor-family bonuses. Possible special jewelry sets are deferred to later bespoke-content design.

## Slot Count & the Relative Delta

At 9 slots, each piece's share of the total stat budget is thinner than at 7. The gear stat ceiling (+1 to +5 per stat) should be treated as a tuning floor, not a ceiling: if playtests show loot reading as noise, the first adjustment is raising the per-item stat bonus (+5 → +6/+7), not reducing the slot count. Recorded in the [Derived Stats](Derived-Stats.md) tuning protocol.

## Set Bonuses via Base Families

Every item is authored from a base shell supplying its slot and relevant inherent properties: armor rating for armor, or base damage range, scaling profile, and auto-attack speed for weapons. Every armor shell also requires a thematic set family tag, such as Iron, Steel, Shadowweave, or Ruby. This applies at every quality, including T0, regardless of whether the item is found, crafted, purchased, or recovered through Salvaging. Family membership belongs to the shell defined in [Armor Data Model](Armor-Data-Model.md); it is not an affix block.

- **Normal family bonuses are armor-only.** They apply to the 5 armor slots. Weapons and jewelry do not participate in this family system.
- **Bonus scales with pieces worn: 2 / 3 / 4.** Bonuses are authored once per family and reused across every piece of that family. A 5th piece of the same family adds no further set bonus, so swapping one piece for a better affix block does not silently lose extra set value.
- **Small by rule.** Because every family carries a bonus, each bonus is deliberately minor. A full set bonus must be worth less than one Major block swap. Ordinary items provide light build direction without requiring a predetermined build. Sets support an archetype; they do not gate a build.
- **Special sets are later bespoke content.** Normal family bonuses coexist conceptually with rare, hand-authored Signature sets outside the generator pool. Possible special armor sets, weapon pairs, and jewelry sets are later considerations; their membership rules and effects are not yet designed. Signature sets remain deferred from V1 alongside signature blocks. Their distinct effects should preserve the special appeal of collecting a set without making ordinary family bonuses mandatory.
- **Grammar reuse.** A family set bonus is conceptually a collection-scope tag. It uses the same matching grammar as blocks, applied at the item-set level instead of the ability level.

Balance risks:

- Families reintroduce a mild collection vector. This is acceptable because families are common and their bonuses supplement rather than determine builds. Watch for chase-feel in playtest.
- Set bonuses can compound with armor mastery benefits. Keep the small-sizing guardrail so hybrids remain viable. Armor-type mastery (Heavy/Medium/Light) and family set bonuses are distinct: mastery benefits depend on equipped type coverage, while set thresholds count matching family pieces. Mastery and XP use matching coverage weights; numerical strength remains tunable and XP training is role-neutral.
