[Home](Home.md) > [Loot Generation](Loot-Generation.md)

# Loot Generation

This page owns quality tiers, drop assembly, selection rules, pity, shell variants, and set-family drops. Numeric values are tuning baselines. [Prototypes](Prototypes.md) owns the agreed version scope; [Open Questions](Open-Questions.md) tracks remaining mechanical decisions.

## Loot & Progression Hooks

- Enemy rank and archetype feed the zone loot pool tier weights ([Loot Overview](Loot-Overview.md)): trash favors T1–T2, elites T2–T3, bosses T3–T4.
- Skill XP is awarded per qualifying action, rather than generated from defeated enemies at encounter end. Any enemy rank/difficulty modifiers to action XP remain tuning work; do not reuse the old post-combat pool rule. See [Skills & Proficiencies](Skills-&-Proficiencies.md).
- Tune authored base-shell variants and item levels against the Normal enemy progression curve and expected equipment at each bracket. Gear does not directly raise the initial party-level scaling reference. Historical snapshots and gear damping are retired; see [Enemy Generation](Enemy-Generation.md) and [Item Levels & Scaling](Item-Levels-&-Scaling.md).

## Difficulty and Reward Profiles

Balance ordinary progression around Normal. Easy provides lower expected resource yields; Hard provides higher expected rewards for increased challenge. Reward eligibility depends on both the mission's progression bracket and the selected difficulty. A low-progression Hard mission remains within its own equipment bracket; a high-progression Easy mission can still provide progression-appropriate equipment.

Initial reward controls are material quantities, Gold, and equipment-quality odds. Favor improved yields and odds over exclusive build-essential equipment on Hard. Exact profiles, rates, quality gates, and interaction with authored zone/rank pools and pity remain tuning work. Keep authored shell variants and fixed component values. Do not reinstate build-sensitive weighting or alter per-action Skill XP through this decision.

## Design Principles (Recap)

These are inherited from [Equipment & Build Synergy](Equipment-&-Build-Synergy.md) and [Design Principles](Design-Principles.md), restated here so the loot system cannot drift from them.

- **Authored-composed loot.** Items are built from reusable affix blocks. The designer authors the blocks; the engine assembles them at drop time within the item's tier budget. There are no random stat ranges (no "+1 to +50 STR"). Every possible drop is mathematically valid because every block is pre-authored.
- **No drop-rate chase.** There are no 0.01% legendary drop rates. Curated loot pools and quality-tier pity timers limit arbitrary drop frustration. (See [Design Principles](Design-Principles.md) → Transparency Over Mystery, Manageable Frustration.)
- **Future handcraft freedom.** Bespoke items and signature sets may be authored outside the block system later. This is a design-freedom principle, not a mechanical rule.
- **Relative Delta Rule.** +1 to +5 per stat is a provisional reference range, not a lifetime cap. At each progression bracket, tune an upgrade toward roughly 2–5 percentage points of a derived stat or 5–15% of a pool. If loot reads as noise, review magnitude before adding equipment slots. See [Tuning & Validation](Tuning-&-Validation.md).
- **Tooltip bubbles.** Item tooltips display block effects in natural language with bubble-highlighted terms (e.g., "Your [Fire Magic] abilities deal +12% damage"). The engine maps those terms to tags internally. The word "tag" never appears in a normal tooltip. (See [Ability Tags & Authoring](Ability-Tags-&-Authoring.md) → Tooltip Bubbles and Engine Tags.)

## Quality Tiers

Every item belongs to a quality tier. The tier determines the item's point budget (how many affix blocks it can carry), its visual color coding, and its place in the drop and crafting progression.

| Tier | Name | Points | Generator-Legal Compositions | Feel |
|---|---|---:|---|---|
| T0 | Base | 0 | No blocks. Clean shell only. | Crafting blank, vendor equipment, or recovered shell. |
| T1 | Starter | 1 | 1 Minor | One clean trick. |
| T2 | Standard | 2 | 1 Major · 2 Minor | Solid, unfocused. |
| T3 | Refined | 3 | 1 Major + 1 Minor · 3 Minor | A real build piece. |
| T4 | Notable | 4 | 2 Major · 1 Major + 2 Minor · 4 Minor | Build-defining. |
| T5 | Relic | 5 | 2 Major + 1 Minor · 1 Major + 3 Minor · 5 Minor | High-impact Relic item. |

- **T0 items** are unmodified base shells. A T0 Iron Breastplate has armor rating and a set family tag, but zero affix blocks. **Provisional availability baseline:** T0 equipment comes from crafting and vendors, with higher-level [Salvaging](Salvaging.md) intended to recover T0 shells from composed gear. Ordinary enemy and chest equipment drops begin at T1. Source restrictions and recovery thresholds remain open to tuning. See [Hub Economy & Crafting](Hub-Economy-&-Crafting.md).
- **Signature blocks** are outside the generator pool. They are manually authored, attachable to any tier, and consume no budget points. A T1 item may carry a hand-placed signature if intentionally designed. Signature blocks are **deferred from V1**.
- **T4 and T5** have a general level gate or expedition-count gate (e.g., T4 items do not drop before Expedition 5 or Character Level 20). Exact gates are tuning candidates.

## The Drop Engine (Bounded Procedural Generation)

When an enemy dies or a chest is opened, the engine generates loot using **bounded procedural generation**. Assembly is constrained by curated pools and item budgets.

### How a Drop Is Generated

1. **Pick a base shell.** The engine selects from the zone's authored list of base shells (e.g., Iron Sword, Iron Breastplate, Shadowweave Helm). Each zone has a curated list of shells appropriate to its theme and level bracket.
2. **Determine quality tier.** The engine rolls for tier within the mission's progression bracket and selected difficulty's reward profile, using authored enemy/rank and zone pools plus any active pity timers (see below). Trash enemies favor T1–T2. Elites favor T2–T3. Bosses favor T3–T4. T5 is reserved for endgame content and special drops. Exact difficulty adjustments remain to be tuned against existing quality gates.
3. **Assemble blocks.** The engine randomly selects affix blocks from the zone's authored block pool, respecting the tier's point budget and the block's slot restrictions. The engine does not roll random values; it picks whole blocks. A T3 chest gets 3 points, so it might get one Major block (2 pts) and one Minor block (1 pt), or three Minor blocks (3 pts).
4. **Inherit the armor family tag.** Every armor shell requires a set family (e.g., Iron), which the item inherits. Normal family bonuses activate at the matching-piece thresholds. Weapons and jewelry do not participate in this family system. (See [Gear Slots & Silhouette](Gear-Slots-&-Silhouette.md) → Set Bonuses via Base Families.)
5. **Deliver.** The item appears in the shared party loot window. (See [Classless Characters](Classless-Characters.md) → Shared Party Inventory.)

### What the Designer Authors vs. What the Engine Chooses

| Designer authors | Engine chooses at drop time |
|---|---|
| Base shells (name, slot, armor rating / base damage, damage type split, scaling profile, auto-attack speed, required set family for armor) | Which shell drops from which enemy |
| Affix blocks (name, tier, scope tags, effect type, effect payload, slot restrictions) | Which blocks are assembled onto the shell |
| Zone loot pools (which shells and blocks are available in each zone) | Quality tier roll (weighted, with pity protection) |
| Tier point budgets | A legal block composition within the selected tier's budget |

The designer authors the available components; the engine selects combinations at drop time. Every generated combination must be prevalidated to prevent broken or invalid items.

## Drop Selection

Select drops from authored zone pools using the enemy/rank, quality-tier, budget, and item-legality rules. Drop selection does not adapt to the party's skills, XP activity, equipment, or current builds.

**Smart drop weighting is removed from the design.** A five-character party should support varied builds and hybrids. Favoring skills already in use could reinforce established builds and limit discovery of new combinations. Loot should give the player opportunities to change direction across the party.

Zone pools and enemy-based quality-tier probabilities remain authored rules. Removing party-based weighting does not require every legal item or tier to have equal drop odds.

## Pity Timers (Bad Luck Protection)

Pity timers limit long streaks without a qualifying quality-tier drop. They apply to the **general expedition loot table**, not just boss kills. They guarantee minimum quality, not suitability for the party's current builds.

### How Pity Timers Work

- The engine tracks a per-tier counter for each expedition zone. Count **individual eligible equipment drops** from the general expedition loot table, not kills or chest openings. Two equipment items from one enemy/chest are two events; Gold, materials, and an event producing no equipment do not advance these quality counters. Vendor purchases, crafting, and salvaging are not expedition drop events.
- For each active tier counter, a drop of **that tier or higher resets the counter to 0**. A lower-tier equipment drop increments it by 1. For example, a T3 drop resets both T2 and T3 counters; it does not reset an active T4 or T5 counter.
- When a counter reaches its threshold, the **next eligible equipment drop** from that zone is guaranteed to be at least that tier. Apply the result to the counters before processing another item, including another item from the same enemy/chest. This preserves the existing next-drop timing rather than guaranteeing the item that just completed the below-tier streak.

| Tier | Pity Threshold (consecutive eligible equipment drops below this tier) | Notes |
|---|---|---|
| T2 | 5 drops | Early-game upgrades should occur steadily. |
| T3 | 10 drops | Mid-game upgrades should remain accessible. |
| T4 | 15 drops | Higher threshold. T4 is gated by level/expedition count first, then pity. |
| T5 | 20 drops | T5 is endgame-only. |

- **T4 and T5 gates.** Before pity timers even apply, T4 and T5 items are gated behind a general level threshold or expedition-count threshold (e.g., "T4 items begin dropping after Expedition 5"). Exact gates are tuning candidates.
- **Counting example:** With the provisional T2 threshold of 5, five consecutive eligible T1 equipment drops leave the T2 counter at 5; the sixth eligible equipment drop is at least T2 and resets that counter. The example clarifies the existing boundary, not a new threshold value.
- **Pity affects quality.** If a pity timer forces a T3 drop, select its shell and legal blocks from the authored pools without adapting to the party's builds.
- **Transparency.** The pity counter is not shown to the player directly (to avoid UI clutter), but the combat log can report "Pity timer triggered: guaranteed T3 drop" when it fires, consistent with [Design Principles](Design-Principles.md) → Transparency Over Mystery.

Tier availability gates remain binding; pity does not unlock an otherwise unavailable tier. Exact counter persistence between expeditions, source/pool eligibility, and arbitration when multiple counters are due still need specification. The recorded 5/10/15/20 thresholds remain provisional tuning values; V1 still has no pity system.

## Base Shell Variants (Scaling Approach)

When the player revisits a zone at a higher level, the gear must still be relevant. Use **authored base shell variants** rather than dynamic zone-level scaling.

- Each set family has tiered base shells for different level brackets.
  - *Example:* The Iron family might have **Iron** (Level 1–10), **Cold-Iron** (Level 15–25), and **True-Iron** (Level 30–40) variants. Later armor variants have higher base armor rating and retain the same family tag for set bonuses. Weapon shells can likewise have higher-base-damage variants; they do not acquire normal armor-family membership.
- For example, a Cold-Iron Breastplate is a distinct authored upgrade from an Iron Breastplate, rather than a hidden increase to the same shell.
- The number of variants per family and their level brackets are content-authoring decisions, not system rules. They live in the zone loot pools.
- **Item levels** (the exact numeric scaling of base shells across brackets) are parked pending [Enemy Overview](Enemy-Overview.md), which will define the enemy damage/health curve that gear must keep pace with.

## Stat Modifier Variants

Stat magnitudes can advance through authored progression variants while retaining their Minor/Major budget class. Once progression introduces the stronger standard variant, weaker counterparts leave future eligible drops rather than remaining equivalent-cost alternatives. The +2-to-+4 Strength example illustrates the rule without choosing numeric brackets.

Recipe progression is separate from drop availability: unlocking the stronger recipe replaces the weaker crafting output. Neither transition changes already-owned gear or loose blocks. Plain stat labels communicate their values without decorative names. [Affixes & Modularity](Affixes-&-Modularity.md) owns the magnitude/budget distinction; [Hub Economy & Crafting](Hub-Economy-&-Crafting.md) owns recipe replacement and [Salvaging](Salvaging.md) owns partial recycling.

## Set Family Drops

Normal set-family bonuses apply only to armor (see [Gear Slots & Silhouette](Gear-Slots-&-Silhouette.md) → Set Bonuses via Base Families).

- Every armor base shell belongs to a set family (Iron, Shadowweave, Ruby, etc.), at every quality including T0. T0 family membership does not change the current T0 source restrictions.
- Set bonuses activate at 2, 3, and 4 pieces worn. A 5th piece of the same family adds no further set bonus.
- Set bonuses are small (worth less than one Major block swap). They support an archetype; they do not gate a build.
- Because set bonuses are tied to the family tag on the base shell, the drop engine does not need special set-drop logic. The player naturally accumulates family pieces by playing a zone that drops that family.
- **Signature sets** (hand-authored multi-item effects) are deferred alongside signature blocks. Possible special armor sets, weapon pairs, and jewelry sets are later bespoke-content considerations, not additions to the current drop generator.
