[Home](Home.md) > [Open Questions](Open-Questions.md) > [Retired Party Snapshot Scaling](Retired-Party-Snapshot-Scaling.md)

# Retired Party Snapshot Scaling

**Status: ARCHIVED / SUPERSEDED.** This preserves the previous Enemy Generation page from wiki commit `62bf1722e5255538a1c48ebb63babe2a31542e4d`. Its snapshot history, 0.5 damping, derived-only enemy architecture, multiplier examples, and unresolved capture/reset questions are historical reference, not current rules. The accepted replacement is in [Enemy Generation](Enemy-Generation.md).

[Home](Home.md) > [Enemy Generation](Enemy-Generation.md)

## Enemy Generation

> **Review note:** The gear-damping tuning advice appears reversed relative to its formula. Snapshot capture timing and gear-swap safeguards are also open. See [Open Questions](Open-Questions.md).

This page owns party snapshots, gear damping, generated lanes, archetype multipliers, zone tiers, and enemy authoring fields. The generator enters in V2; V1 uses fixed test enemies.

### Design Goals

- **Symmetrical feel, not symmetrical formulas.** Enemies live in the same numerical bands as players (same caps, same mitigation lanes, same hit-chance clamps), so combat reads as fair. They do not use the player's seven-stat growth curve; their numbers are generated against the party's actual scale.
- **Authoring speed.** A designer authors an archetype profile and a handful of overrides. The engine generates the rest from the party snapshot.
- **Readability.** Every enemy behavior the player can react to is telegraphed, per [Combat Overview](Combat-Overview.md) → Telegraphs & Readability.

### The Party Snapshot

Enemy generation is anchored to a snapshot of the party, not to an abstract level curve. To preserve the "Upgrade Feel" and prevent treadmill parity, the game uses a **Lagging Snapshot**.

- **Snapshot history:** Retain the party's unbuffed Effective Stat averages for the last two missions. Average across party members, not by adding their stats. The older Hub running-average description does not yet establish an approved sampling window or capture point.
- **The Lagging Snapshot (Mission N-2):** For an unchanged party composition and two available historical snapshots, generate the next mission from the older snapshot: mission 3 uses mission 1's snapshot; mission 4 uses mission 2's. This is the mission before last, not the most recent mission or combat encounter. It replaces the ambiguous Expedition N-1 wording. The existing Hub party-swap exception below remains subject to safeguard review.
- **Whole-mission anchor:** Freeze the selected generation anchor for the entire mission, including later enemy spawns. Do not rescale enemies from live party changes, buffs, debuffs, or Encyclopedia rewards.
- **The Power Spike Loop:** With the same party composition, the lagging anchor lets newly acquired power outperform the enemy curve before the snapshot catches up. The exact capture point remains open. Whether equipment should retain this delay or use current, damped equipment contribution is under discussion; the latter is not adopted.
- **What is included:** Inherent stats, gear bonuses, passives, and Skill Levels earned in previous runs.
- **What is excluded:** Buffs, temporary statuses, and any runtime modifiers.
- **Averaged, not summed:** Per-enemy quality scales off the *average*, so a bigger party does not inflate individual enemies. Encounter count handles party size.
- **Character progression only:** Player-owned progression, including [Salvaging](Salvaging.md), [Cartography](Cartography.md), and the Encyclopedia's material-gain rewards, is excluded from the party snapshot and enemy scaling. Included passives are permanent character passives, not player-level meta rewards.
- **Existing Hub Party-Swap Exception — under safeguard review:** When an active party member is swapped in the Hub, reset the snapshot history and recalculate the anchor for the updated party. Include inherent stats, gear bonuses, permanent character passives, and Skill Levels; exclude temporary buffs and runtime modifiers. Average rather than sum and retain the Gear Damping Weight. This affects the next mission, never an ongoing mission. Immediate reset on each Hub swap is the existing rule; replacing it with a departure-only recalculation or a stat-change trigger has not been agreed. See [Hub & Persistence](Hub-&-Persistence.md) and [Open Questions](Open-Questions.md).
- **New Hire Protection:** Adding a low-level recruit to the active party can lower its average. The Hub party-swap recalculation makes that updated composition available to the next expedition; merely hiring a recruit who stays behind does not change the active-party average.
- **First Expedition:** The very first expedition of a new game simply uses the hire-time snapshot of the starting party.
- **Bootstrap and reset history:** The second mission's anchor and how a roster reset initializes both historical slots remain open; do not invent two prior missions or assume an unapproved fallback.

#### Gear Damping Weight

If gear fed the snapshot at full weight, stronger gear would produce proportionally stronger enemies and upgrades would net to zero (a treadmill). To preserve the locked Upgrade Feel principle, the gear-and-passive portion of the snapshot is damped.

- **Gear Damping Weight (default 0.5, tunable):** The inherent/level portion of the snapshot feeds generation at full weight. The gear+passive delta feeds at this weight.
- Plain example: if new gear raises the party's average damage output by 20%, generated enemy numbers rise by roughly 10%. The party nets roughly 10% ahead. Upgrades retain a net advantage while zones remain calibrated.
- Raise the weight if playtests show gear feeling weak. Lower it if zones feel steamrolled. Lives in `TuningConfig`.

### Enemy Stat Generation

Enemies do not have STR/DEX/VIT/AGI/INT/WIS/LCK or growth curves. They have **generated flat derived values**, anchored to the snapshot.

#### Generated Lanes

At spawn, the engine produces:

- **Max Health**
- **Accuracy** (rolls against player Dodge)
- **Dodge Chance %** (rolls against player Accuracy)
- **Parry Chance %** (if the archetype parries)
- **Block Chance % and Block Mitigation %** (if the archetype carries a shield)
- **Armor %** (physical mitigation)
- **Magic Resistance %** (blanket elemental mitigation), plus any authored specific elemental resistances
- **Anti-Crit %** (small, authored or generated)
- **Damage profile:** base range + damage type split
- **Auto-Attack Speed**

Generation formula (conceptual): `value = snapshot_anchor(lane) × archetype_multiplier × zone_tier × rank_offset`, with the gear portion of the anchor damped by the Gear Damping Weight.

#### Shared Caps (Band Discipline applies to enemies)

Enemies are clamped to the same bands as players, so no enemy can ever sit outside the math the player understands:

- Dodge: 75% max
- Parry: 25% max
- Block Chance: 30% max; Block Mitigation: 75% hard cap
- Armor: 75% max
- Magic Resistance: 40% blanket max; 75% per-element total max
- Final hit chance on both sides: clamped 5–95%

#### Feel Targets as Generation Constraints

Generation must be validated against the provisional numerical pacing targets in [Tuning & Validation](Tuning-&-Validation.md):

- Trash time-to-kill ~30 seconds under party focus.
- Boss fights up to ~3 minutes.
- A dodge-focused tank is hit 40–60% of the time.
- Calibration scenarios (trash pack, miniboss, boss vs. level 10/30/50 reference builds) validate the generator, per the Tuning Protocol.

#### Authored Enemy Fields (the Resource)

The designer authors:

- **Archetype** (see below) and its multiplier profile.
- **Rank offsets:** trash +0, elite +2-equivalent, boss +5-equivalent (expressed as multipliers).
- **Ability list** (enemies use the same ability/telegraph framework as players).
- **Vulnerabilities and specific resistances** (overrides on top of generated values).
- **CC Thresholds and immunities.**
- **Leash radius.**
- **Threat modifiers** (e.g., an enemy ability that generates extra threat on the tank).
- **Tags** for AI, loot pools, and Encyclopedia/Intel queries.

Everything else is generated. Adding a new enemy should require zero GDScript edits, per [Coding Principles](Coding-Principles.md).

#### Example Archetype Profiles (provisional)

| Archetype | HP | Armor | MR | Dodge | Accuracy | Damage | Speed |
|---|---|---|---|---|---|---|---|
| Brute | ×1.6 | ×1.5 | ×0.5 | ×0.5 | ×0.9 | ×1.3 | slower |
| Swarm | ×0.4 | ×0.5 | ×0.8 | ×1.5 | ×0.9 | ×0.5 | faster |
| Caster | ×0.6 | ×0.5 | ×1.5 | ×0.8 | ×1.1 | ×1.1 | ranged |
| Artillery | ×0.7 | ×0.7 | ×1.0 | ×0.6 | ×1.2 | ×1.6 | slow, long range |
| Support | ×0.6 | ×0.8 | ×1.2 | ×1.0 | ×0.9 | ×0.4 | medium |
| Elite | ×2.5 | ×1.3 | ×1.3 | ×1.1 | ×1.1 | ×1.6 | varies |
| Boss | ×8–12 | ×1.4 | ×1.4 | ×1.0 | ×1.2 | ×2.0 | varies |

#### Zone Tier Multipliers (provisional)

Zones apply a difficulty multiplier on top of the snapshot so two zones can feel different for the same party: starter ×0.9, standard ×1.0, veteran ×1.2, endgame ×1.4+. Authored per zone.

### Mission Difficulty and Remaining Scaling Decisions

The frozen, unbuffed snapshot establishes normal mission difficulty. Easier and harder missions can apply authored modifiers around that baseline. Approximately 10% was discussed as a target difference; exact values, affected generated lanes, and interaction with zone/rank multipliers remain open. This does not replace the existing provisional zone table.

Temporary combat advantages and the Encyclopedia's small material reward do not feed back into that mission's difficulty. Material rewards support resources rather than modifying combat stats.

Resolve snapshot sampling/capture timing, reset history, gear-swap manipulation, and whether equipment retains the same lag as character progression. A ±5 change in stat averages, departure-only roster resets, historical safeguards, and using current gear with damping are discussion options, not adopted rules. See [Open Questions](Open-Questions.md).
