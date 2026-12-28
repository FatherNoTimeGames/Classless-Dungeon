[Home](Home.md) > [Enemy Generation](Enemy-Generation.md)

# Enemy Generation

**Status: ACCEPTED INITIAL PLAN.** Shared actor stats, party-progression scaling, and Easy/Normal/Hard difficulty are the selected architecture. Numeric curves, modifiers, and reward rates still require tuning. The generator enters in V2; V1 retains fixed test enemies.

This page owns enemy presets, the party progression reference, mission generation, difficulty profiles, and enemy authoring fields. The superseded specification is preserved in [Retired Party Snapshot Scaling](Retired-Party-Snapshot-Scaling.md).

## Shared Actor Framework

- Recruits and generated enemies use the same seven core attributes and shared derived-stat and combat calculations. Recruits obtain starting attributes through constrained random generation; enemies obtain them from authored presets.
- Enemy presets preserve roles such as Brute, Swarm, Caster, Artillery, and Support. Scaling advances their numerical progression without copying the party's attribute distribution or changing an enemy's role.
- Reusable traits support rank differences, such as additional boss health. Exact trait values and the conversion of prior archetype/rank examples remain to be authored.
- Shared calculations do not require simulating an enemy's lifetime of skill XP and recruit growth events. The preset-to-progression calculation, skill/proficiency inputs, and any necessary growth-policy differences remain implementation work.
- Abilities, statuses, mitigation, hit resolution, and applicable caps use the shared systems. Adding an enemy with supported behavior should require no GDScript edits, per [Coding Principles](Coding-Principles.md).

LCK is part of the shared attribute array; the retired derived-only model's claim that enemies have no LCK is no longer current. Reconcile enemy crit defaults with shared LCK/Anti-Crit calculations before implementation. The earlier authored-only crit policy does not by itself specify the new generator's defaults.

## Party Progression Reference

Use the **average character level of the active party at mission launch** as the initial progression reference. Normal difficulty is calibrated against representative parties at that progression, with expected equipment and skill development.

- Equipment, purchased passive effects, temporary buffs/debuffs, player-owned skills, and Encyclopedia rewards are not inputs to this initial level-based reference. They can improve actual performance without directly raising the mission's baseline.
- Gear and build advantages remain useful. Level-based enemy growth need not exactly cancel character advancement; tune the curves against reference parties.
- Average across the active party rather than summing levels. Merely hiring a reserve recruit does not change the active party reference.
- Party size remains an encounter-composition concern separate from average progression. Handling incomplete parties still requires validation.
- Character changes are reflected when the next mission launches. No historical snapshot reset is required.
- Test whether character level predicts progression adequately, especially given permanent skill-driven stat growth. Incorporating inherent growth is a possible later refinement only if validation demonstrates a need; no additional rating weights are selected now.
- Fractional averages, incomplete parties, and large level differences within the party need explicit handling and validation.

## Mission Generation and Persistence

At mission launch:

1. Calculate the active party's progression reference.
2. Generate enemies from their presets at that progression through the shared stat framework.
3. Apply the chosen difficulty's authored adjustments and applicable enemy rank traits.
4. Retain that progression/difficulty baseline for the whole mission, including enemies spawned later.

Leveling, changing equipment, or gaining temporary effects inside the mission does not recalculate its difficulty baseline. Ordinary combat statuses still affect actors through their normal rules.

The prior two-mission lag, effective-stat snapshots, Hub swap resets, and **0.5 gear/passive damping are retired**. They are not additional layers on this plan.

## Easy, Normal, and Hard

| Difficulty | Combat target | Reward target |
| --- | --- | --- |
| Easy | More room for mistakes, developing recruits, and weaker equipment. | Lower expected resource rewards. |
| Normal | Baseline progression experience for an ordinarily developed party. | Standard rewards and progression pace. |
| Hard | Greater pressure on builds, preparation, and execution. | Higher expected rewards for the additional challenge. |

Begin with health and damage adjustments. Do not indiscriminately multiply all derived values. Keep enemy identity, ability timings, and telegraphs consistent across difficulty settings. Later authored encounter-composition differences are an option to evaluate, not an initial implementation requirement.

No exact percentages are selected. Earlier approximately 10% suggestions and the old zone multiplier table are historical tuning ideas, not active Easy/Normal/Hard values. Mission/zone-specific adjustments, if retained, must be reconciled with this model rather than stacked automatically.

## Rewards and Equipment Progression

Rewards depend on both the mission's progression bracket and selected difficulty. A high-progression Easy mission can provide appropriate equipment, while a low-progression Hard mission remains within its own progression bracket.

- Difficulty can adjust material quantities, Gold, and equipment-quality probabilities. Exact rewards and rates remain open in [Loot Generation](Loot-Generation.md).
- Initially favor improved yields and quality odds on Hard rather than exclusive equipment essential to a build. Normal should support the baseline progression path.
- Continue using authored base-shell variants for equipment brackets; do not dynamically rewrite individual item stats. See [Item Levels & Scaling](Item-Levels-&-Scaling.md).
- This does not reinstate build-sensitive smart drop weighting or change per-action Skill XP. Any difficulty XP modifiers remain a separate tuning question.

## Generated Combat Values and Shared Caps

The shared framework produces Max Health, Accuracy, Dodge, Parry where applicable, Block Chance and Block Mitigation, Armor, blanket and specific Magic Resistances, Anti-Crit, damage range/type split, and auto-attack behavior. Weapon/natural-attack data and ability authoring still supply appropriate behavior; difficulty does not alter telegraphs.

Retain the shared ordinary caps, explicit authored overrides, and firm absolute caps:

- Dodge: normal cap 75%; an applicable authored +5-percentage-point cap increase raises it to 80%. Early cap-only benefits remain under review.
- [Parry proficiency, DEX and opposing Accuracy](Derived-Stats.md#parry): normal cap 25%; an applicable authored +5-percentage-point cap increase raises it to 30%. These modifiers do not themselves raise the underlying chance.
- Use the shared [Block Chance soft cap](Derived-Stats.md#block) and 75% absolute Block Mitigation cap.
- Armor: 75% max.
- Magic Resistance: WIS contributes up to 40 percentage points; blanket bonuses add to the same pool. Generic magic resistance and each element's combined blanket + specific resistance cap at 75%, using the same rules as players in [Derived Stats](Derived-Stats.md).
- Ordinary rolled hit chance: clamped 5–95% on both sides. `guaranteed_hit` bypasses hit/Dodge, Parry, and Block; `unavoidable` bypasses only hit/Dodge. Follow [Combat Resolution](Combat-Resolution.md) rather than treating the ordinary clamp as universal.

## Authoring and Validation

Author an enemy's attribute/progression preset, role/rank traits, equipment or natural attacks, proficiencies, ability list, vulnerabilities/specific resistances, CC thresholds/immunities, spawn/pursuit reference, threat modifiers, behavior, and tags for AI, loot, and Encyclopedia/Intel queries. Non-boss enemies share the same leash-distance rule/setting regardless of type; bosses are intended to use arena boundaries. Do not author per-type chase radii. Exact shared distance/reference and arena reset conditions remain open in [Threat & Targeting](Threat-&-Targeting.md). Shared generation supplies the resulting combat numbers.

Validate Normal first against level 10/30/50 reference builds: dodge tank, INT burst caster, and WIS sustain support. Retain the existing tuning targets of roughly 30-second trash time-to-kill under party focus, bosses up to 3 minutes, and a dodge-focused tank being hit 40–60% of the time. Validate Easy/Hard and expected rewards relative to that baseline.

Remaining work includes growth/preset formulas, rank traits, difficulty modifiers, progression brackets and rewards, party-level spread, and whether level alone remains a reliable reference. See [Tuning & Validation](Tuning-&-Validation.md) and [Open Questions](Open-Questions.md).
