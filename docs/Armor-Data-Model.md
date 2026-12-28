[Home](Home.md) > [Armor Data Model](Armor-Data-Model.md)

# Armor Data Model

> **Design status:** Armor XP and automatic armor mastery benefits use matching 2/2/1/1/1 slot coverage weights as the current baseline, open to tuning. XP comes from a separate, role-neutral budget for qualifying combat actions. Empty slots train [Unarmored](Skill-List.md#armor-skills). Numerical awards and partial-suit mastery effects remain open. See [Skill XP](Skill-XP.md) and [Open Questions](Open-Questions.md).

This page defines the authored properties of every armor item. Armor is the primary source of physical mitigation and the vehicle for Armor Skill proficiency growth. All values below are **provisional starting points** for prototype tuning and live in `TuningConfig` per [Derived Stats](Derived-Stats.md).

## Authored Properties (Per Item)

Every armor item carries the following authored fields:

- **Armor Type:** Heavy, Medium, or Light. Identifies the skill receiving that piece's armor XP share and the relevant coverage-based mastery benefits. See [Skill List](Skill-List.md).
- **Slot:** Head, Chest, Legs, Hands, or Boots. Determines the armor XP coverage weight.
- **Coverage Weight:** Major (Chest, Legs = 2 XP shares) or Minor (Head, Hands, Boots = 1 XP share). A fully equipped character has 7 shares. This divides the per-action armor budget, not the retired encounter-wide Skill XP Pool. See [Gear Slots & Silhouette](Gear-Slots-&-Silhouette.md) and [Skill XP](Skill-XP.md).
- **Armor Rating:** Flat physical mitigation value authored per item. Feeds the mitigation formula below.
- **Set Family Tag (required):** a thematic family id (iron, steel, shadowweave, …) on every armor shell, including T0 and all higher qualities. Matching pieces enable the family's 2/3/4-piece bonuses. These normal family bonuses apply only to armor; possible special armor sets, weapon pairs, and jewelry sets belong to later bespoke-content design (see [Gear Slots & Silhouette](Gear-Slots-&-Silhouette.md) → Set Bonuses via Base Families).

## Mitigation Formula

The existing unweighted formula is retained as a numerical reference:

```
Physical Mitigation % = (Total Armor Rating / 2) + (Heavy Armor Skill Level × 0.5)
```

**Coverage application:** For a full five-slot loadout, each type's automatic mastery benefit equals its reference benefit at that skill level multiplied by its equipped coverage shares / 7. Chest and Legs count 2 each; Head, Hands, and Boots count 1 each. Thus the Heavy term above becomes `Heavy Armor Skill Level × 0.5 × Heavy coverage shares / 7`. This scales only the mastery term, not the Armor Rating supplied by gear. Apply the same coverage principle to Medium Health, Light Dodge, and each type's Anti-Crit contribution. Numerical coefficients remain provisional; partial-suit behavior is deferred.

- Cap: 75%.
- `Total Armor Rating` is the sum of Armor Rating from all 5 equipped armor pieces plus any flat Armor Rating bonuses from affixes, buffs, or abilities (e.g., Fortify's +40).
- The Heavy Armor Skill Level term represents mastery: a trained character benefits more from equipped Heavy armor than an untrained character wearing the same pieces. This is not a minimum proficiency requirement to equip gear.
- Medium Armor grants scaling Maximum Health (not Armor Rating). Light Armor grants scaling Evasion/Dodge (not Armor Rating). These are skill-level benefits, not inherent item bonuses. Skill level determines the reference benefit; the matching XP/mastery coverage weights determine the equipped portion.
- **Units and mixed armor:** The formula above expresses the Heavy proficiency term as percentage points of mitigation, although older prose called it Armor Rating. Do not add a second flat Armor Rating bonus from that wording. Mitigation, Dodge, Health, and Anti-Crit mastery benefits all use the matching coverage weights. Numerical strength and partial-suit handling remain open.
- Mitigation **blocks** (see [Affixes & Modularity](Affixes-&-Modularity.md)) read in derived % and are added on top of the formula output, then clamped to 75% — they never back-solve into Armor Rating. The raw Total Armor Rating is surfaced transparently in the hover breakdown (see [Combat Feedback](Combat-Feedback.md) → Derived-Stat Tooltips).

## What Armor Pieces Do NOT Carry (Inherently)

- **Anti-Crit:** Granted by the Armor Skill (0.25% per skill level, all types). An armor piece may carry Anti-Crit as an **affix block**, but it is not an inherent armor property.
- **Specific Elemental Resistances:** Granted exclusively by affix blocks, passives, or status effects. Not inherent to any armor type.
- **Stat Bonuses:** Granted by affix blocks (+STR, +AGI, etc.), not inherent to the armor piece itself.
- **Dodge / Health / Armor Rating from type:** The type tag (Heavy/Medium/Light) determines which skill levels. The skill's level determines the benefit. The item does not directly grant Dodge or Health based on its type.

## Armor Piece Anatomy (Summary)

```
[Inherent Shell]
  ├── Armor Type: Heavy / Medium / Light
  ├── Slot: Head / Chest / Legs / Hands / Boots
  ├── Coverage Weight: Major (2) / Minor (1)  [derived from slot]
  ├── Armor Rating: flat value (e.g., 12)
  └── Set Family Tag: required (every armor shell, including T0)

[Affix Blocks] (0–N composed per item, authored, within the item's point budget)
  ├── Stat bonus (e.g., +2 STR)
  ├── Specific resistance (e.g., +10% Fire Resist)
  ├── Anti-Crit (e.g., +2% Crit Reduction)
  ├── Mitigation in derived % (e.g., "Physical damage taken −5%")
  ├── Utility effect (e.g., "Reduce Stamina cost of Shield abilities by 5%")
  └── ...any block from the [Affixes & Modularity](Affixes-&-Modularity.md) library
```

## Default Armor Rating Ranges (Provisional)

| Slot | Coverage | Heavy | Medium | Light |
|---|---|---|---|---|
| Head | Minor (1) | 8–12 | 5–8 | 2–5 |
| Chest | Major (2) | 18–25 | 12–18 | 6–12 |
| Legs | Major (2) | 14–20 | 9–14 | 5–10 |
| Hands | Minor (1) | 6–10 | 4–7 | 2–4 |
| Boots | Minor (1) | 6–10 | 4–7 | 2–4 |

Using the exact midpoints of the listed provisional ranges, a full Heavy set totals **64.5 Armor Rating** → 32.25% from gear + 10 percentage points from Heavy Armor 20 = **42.25% physical mitigation** under the displayed formula. A full Light set totals **26 Armor Rating** → **13%** from gear before any other modifiers. These are arithmetic illustrations of the listed ranges, not newly selected armor values or a decision about mixed-armor proficiency scaling.

## Mixed-Set Example (Coverage Weight in Action)

A character wears 4 Heavy pieces (Chest 22, Legs 17, Hands 8, Boots 8 = 55 AR) and 1 Light Helm (3 AR). Total Armor Rating = 58, giving 29% mitigation from gear before mastery. Under the agreed 2/2/1/1/1 weights, Heavy has 6 shares and Light has 1: **6/7 Heavy and 1/7 Light** of the qualifying action's armor XP budget. The same fractions apply to each type's reference mastery benefit, evaluated at its respective skill level. The former 8/9 and 1/9 were arithmetic errors. Family set bonuses still cap at 4 matching pieces, so a fifth family piece adds no set threshold. Matching armor type alone does not establish matching family membership.

## Set Family Bonuses (Armor Only)

The `Set Family Tag` lights up a family's 2/3/4-piece bonuses when that many pieces of one family are worn. Bonuses are authored once per family and are deliberately small (worth less than one Major block swap) so they support an archetype without gating a build. Full rules and guardrails live in [Gear Slots & Silhouette](Gear-Slots-&-Silhouette.md) → Set Bonuses via Base Families.

## Armor Proficiencies & Anti-Crit

Proficiency means skill mastery, not a separate progression resource. Automatic armor skill benefits use the same coverage weights as XP. Tooltips should state the per-equipped-coverage condition explicitly (for example, "Increase X per [armor type] coverage share; Chest and Legs count twice"), with values derived from the tuned reference benefit. This direction does not remove permanent stat growth already earned through skills; [Core Stats & Progression](Core-Stats-&-Progression.md) still owns that growth. Any coverage conditions on purchased abilities must be authored explicitly rather than inferred from XP weights.

Because VIT only governs Health, survivability and specialized mitigation are handled by a character's proficiency in their equipped armor type. All armor skills grant a scaling amount of **Anti-Crit** (Crit Reduction) to prevent specialized builds from being instantly deleted by critical strikes.

- **Heavy Armor:** Grants scaling physical mitigation and Anti-Crit. The current formula expresses the skill bonus as mitigation percentage points; see the units/mixed-armor review above.
- **Medium Armor:** Grants scaling **Maximum Health** bonuses and Anti-Crit.
- **Light Armor:** Grants scaling **Evasion (Bonus Dodge Chance)** and Anti-Crit. Enables the Dodge Tank archetype when paired with high AGI, and provides excellent survivability for spellcasters.
