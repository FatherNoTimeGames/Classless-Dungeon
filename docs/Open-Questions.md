[Home](Home.md) > [Open Questions](Open-Questions.md)

# Open Questions

## Editorial Findings Requiring Review

This page consolidates existing open work and editorial findings. A finding identifies a conflict or missing specification; it does not approve a mechanical change. Unresolved disputed values remain in their source-derived sections and the preserved baseline. Accepted resolutions are recorded separately below.

Use [current repository workflow and status](STATUS.md). Historical audit notes below refer to the archived wiki history.

**Last wiki review:** The ten design commits after audit checkpoint `7a0eb3b` through `9317312` were reviewed on 2026-10-16. All 63 pages were included in consistency, navigation, formatting, and preservation checks; 41 are unchanged from the previous checkpoint, 19 existing pages changed, and three pages were added. The review checks the resolved Warden's Focus/healing Anti-Crit rules, weapon-versus-school scaling, all Light healing against undead, calendar/shop dependencies, and the agreed recovery framework. Corrections remove an older growth-only spell-scaling contradiction, clarify healing criticals in the glossary, update stale treatment-baseline wording, and align Home navigation. Historical growth references, retired scaling, XP allocations, ability costs, loot budgets, and unrelated status fields remain preserved. Major injuries, wipes, treatment prices/upgrades, and Engineering/Tinkerer remain open. The following **Audit wiki checkpoint** commit begins the next review interval; this audit selects no additional mechanics or tuning values.

**Previous full review:** The ten design commits after audit checkpoint `f0a9b9b` through `3e931f5` were reviewed on 2026-10-16 and published as checkpoint `7a0eb3b`. That review covered all 60 pages, preserved historical growth references/formulas and the retired scaling archive, and checked pity, required armor families/generic jewelry slots, resistance, DoT/HoT, control, and Mark Target rules. Corrections aligned affix jewelry-slot labels, armor-versus-weapon shell variants, generic-magic references, and the older Burn-consumption example. E25 and E26 recorded Warden's Focus and healing Anti-Crit as unresolved at that time; both have since been resolved. The V1 ability review remains a checkpoint before Godot implementation. That audit selected no new balance coefficients, thresholds, or XP awards.

**Earlier review:** The ten design commits after `2f5a890` through `653addc` were audited on 2026-10-15 and published as checkpoint `f0a9b9b`. Its growth-table, cap/leash, cooldown, and terminology corrections remain preserved.

### E02 — T0 Sources and V1 Salvage — Partially Resolved

**Resolved portion — provisional baseline:** T0 equipment comes from crafting and vendors; higher-level [Salvaging](Salvaging.md) is also intended to recover T0 shells from composed gear. Ordinary enemy and chest equipment drops begin at T1. Source restrictions and recovery thresholds remain open to tuning. See [Loot Generation](Loot-Generation.md) and [Hub Economy & Crafting](Hub-Economy-&-Crafting.md).

**Superseded example:** Occasional T0 enemy drops were previously included to test the base-shell data model. The current source baseline replaces that example.

**Salvaging direction:** The player owns the skill independently of party characters and Hub crafter NPCs. It is available in the Hub and between fights during dungeon runs; active and paused combat use are excluded. It has no direct battle use or consequence and no interaction with character training. Abilities are meta progression passives, with higher-level shell retention and/or block extraction intended. The earlier Hub-only restriction is superseded.

**XP and progression:** Per-source-item XP is the provisional baseline for qualifying found and crafted sources: individual and batch processing give equal totals, and multiple recovered outputs or analysis within one item's operation do not multiply its XP. Crafted origin alone does not exclude Salvaging XP. Generous partial recovery leaves a meaningful net material cost to training through repeated crafting/salvage without tagging salvaged materials. Progression should favor clear recovery capabilities and predictable outcomes, while keeping basic inventory cleanup quick and advanced recovery optional. Item analysis is integrated into Salvaging as the primary crafting-recipe discovery route.

**Resolved prototype scope:** V1 tests item destruction and scrap output through a debug operation. V2 introduces player-facing Salvaging, basic recipe discovery, crafting, and crafter progression. V3 adds advanced reforge/composition features. Crafter NPC implementation is not required in V1. See [Prototypes](Prototypes.md).

**Remaining decisions:** Define equipped-item handling, other XP eligibility/amounts, passive pairs and Skill Point income/costs, generous partial recovery rates/rounding, recipe-ingredient recovery eligibility/unlocks, discovery thresholds/outputs, and advanced recovery milestones. Define recovery/component XP event boundaries and tune XP against net resource costs; no origin tracking is required solely for XP exclusion. Paired purchases use the player's own point pool. General tier salvage examples remain T1=5, T3=30, T5=100; numerical outputs remain tunable. V1 test output does not establish final yields. See [Salvaging](Salvaging.md).

**Retired scope proposal:** The appended loot scope previously specified a V1 Hub inventory salvage button giving +10 Scraps per item. That player-facing scope and fixed-output example are superseded by the debug-only V1 operation; V2 owns player-facing Salvaging.

**Source pages:** `Prototypes.md`, `Loot,-Drops-&-Economy.md`.

### E05 — Armor XP coverage allocation — Resolved

**Resolution:** Chest and Legs contribute 2 armor XP shares each; Head, Hands, and Boots contribute 1 each. A fully equipped character has 7 shares (1+2+2+1+1). A Light helmet with the other four pieces Heavy receives 1/7 Light and 6/7 Heavy of the qualifying action's small, role-neutral armor XP budget. The former 8/9 and 1/9 were arithmetic errors, not a separate nine-share design.

**Alternative not selected:** Equal one-share-per-piece allocation would give 4/5 Heavy and 1/5 Light in that example. The weighted option is now selected for both XP allocation and armor mastery benefits. Coverage expresses armor commitment and supports mixed training. Empty-slot handling and numerical mastery strength remain open under E14.

**Source pages:** `Gear-Slots-&-Silhouette.md`, `Armor-Data-Model.md`.

### E06 — Armor midpoint arithmetic — Corrected Without Retuning

The listed Heavy midpoints total 64.5 AR; the displayed formula with Heavy skill 20 and full Heavy coverage gives 42.25% mitigation. Light midpoints total 26 AR, giving 13% from gear before other modifiers. The examples in [Armor Data Model](Armor-Data-Model.md) use that arithmetic without changing authored ranges, coefficients, or caps. Mixed mastery now uses the agreed matching XP/benefit coverage weights; numerical strength and partial-suit handling remain open.

**Retired erroneous estimates:** Heavy ~56 AR → 28% + 10% = 38%; Light ~23 AR → 11.5%. These are preserved as audit history, not current reference results.

**Source pages:** `Armor-Data-Model.md`.

### E07 — Growth formula and reference mathematics — Baseline Selected, Tuning Open

**Working baseline:** `stat_growth = (stat_base + accumulated_skill_bonus) ÷ (stat_current + 5)`. The skill contribution is permanent, stat-specific growth potential split by canonical skill spreads, not spendable Skill Points. Both natural and trained growth pass through the diminishing-return denominator. Retain the former additive-outside formula for comparison testing. Recalibrate contribution coefficients rather than reusing the former +0.035 STR / +0.015 DEX Sword 10 per-level awards as numerator values.

**Permanent contribution rule agreed:** Each eligible combat-earned skill level contributes `growth_scale × completed_level_xp_cost / reference_xp_cost`, then splits that contribution through its canonical stat spread. Initially normalize against the common Level 1 → 2 XP cost. Contributions remain fractional and permanent; spending/rounding Skill Points does not affect them. Numerical growth strength and timing/pacing require testing, not a decision on whether the contribution is automatic.

**2-Handed correction:** Remove the former 1.5x `accumulated_skill_bonus` compensation. It was intended to be superseded by Hand Share XP and was mistakenly retained as an active separate rule. It was never part of the share arithmetic: a 30-XP 2H Sword action remains Sword 20 / 2-Handed 10. No replacement equipment-specific growth multiplier is adopted; retain the old value only as retired design history.

**Reference arithmetic resolved; history retained:** [Core Stats & Progression](Core-Stats-&-Progression.md) now publishes the verified zero-training table. With base STR 8 and nine level-ups, the recurrence gives approximately 12.7635, the approximation 12.6918, and the historical table 13.1. With zero training contribution the two candidate growth formulas coincide. Level 1 uses starting stats and `t = level - 1` level-ups, without intermediate rounding. The old table and approximation remain explicitly historical/unverified; played-build histories and training coefficients still require specification.

**Skill Point reward draft — requires testing:** [Abilities & Spells](Abilities-&-Spells.md) owns proportional point credit: completed qualifying skill-level XP cost divided by a shared XP-per-point constant, initially the common Level 1 → 2 cost. Carry fractional credit across the owner's skills and award whole points on skill level-up. The flat one-point-per-level proposal favors cheap levels and is superseded as the working reward draft; testing concerns the replacement's pacing, affordability, and implementation, not preserving the old flaw. Earlier abilities generally cost fewer points and later abilities more. Ability purchases are not required for further skill XP or leveling.

**Remaining work:** Validate specialist/hybrid point timing, fractional carry, allocation/event accounting, ability costs and finite-point affordability. Define point eligibility for starting/free, bought, and idle-trained levels and separate player/Hub progression. Permanent growth uses the agreed XP-cost-weighted scale with bought levels excluded; its numerical coefficient, starting/idle-training treatment, and timing relative to general level-ups remain to be specified/tested. Point-reward eligibility does not automatically change growth eligibility.

**Field-skill eligibility clarification:** Character-owned utility skills can involve field use, while permanent-growth text currently specifies combat-earned levels. Explicitly define growth eligibility for such earned levels, including Perception's environmental detection, rather than silently extending or excluding them. Player-owned skills still grant no character growth.

**Source pages:** `Core-Stats-&-Progression.md`, `Stat-math-&-Derived-Values.md`, `Abilities-&-Spells.md`.

### E08 — Stat headroom wording — Clarified

[Core Stats & Progression](Core-Stats-&-Progression.md) has no hard stat cap. [Tuning & Validation](Tuning-&-Validation.md) and the glossary describe the older 25–30 band and +1 to +4/+5 gear examples as provisional reference values, not permanent ceilings. Numerical balance, played reference builds, later variant magnitudes, and cap headroom still need tuning. E07's zero-training table is verified arithmetic; it does not validate the historical estimates or select a training-strength coefficient.

**Source pages:** `Core-Stats-&-Progression.md`, `Stat-math-&-Derived-Values.md`.

### E09 — Gear-damping advice — Superseded

The old 0.5 gear/passive damping and its reversed tuning advice belong to the retired effective-stat snapshot approach. They are not active tuning rules under the accepted party-level reference. The prior specification and numerical examples are preserved in [Retired Party Snapshot Scaling](Retired-Party-Snapshot-Scaling.md).

**Original source pages:** `Enemy-Design-&-Threat.md`.

### E10 — Historical snapshot timing and gear safeguards — Superseded

The two-mission history, mission-before-last anchor, roster-swap resets, and proposed stat-change triggers are retired. Capture timing, reset-slot initialization, and defenses against manipulating those historical gear averages no longer need resolution for the current plan. Preserve these ideas as historical reference in [Retired Party Snapshot Scaling](Retired-Party-Snapshot-Scaling.md), not current requirements.

**Accepted replacement:** Shared actor attributes and derived formulas, authored enemy presets, average active-party character level at launch as the initial progression reference, and Easy/Normal/Hard challenge/reward profiles. Keep the launch baseline for the whole mission, including later spawns. See [Enemy Generation](Enemy-Generation.md).

**Remaining work:** Author preset/progression formulas and rank traits; tune Normal against expected equipment/skills; then tune Easy/Hard health, damage, and rewards. Define progression brackets, fractional averages, incomplete parties, large party level spreads, and handling of mission/zone modifiers. Test whether differing permanent skill-driven growth makes character level an inadequate reference before adding any inherent-stat rating input. No numeric difficulty/reward multipliers are selected.

**Original source pages:** `Enemy-Design-&-Threat.md`, `Prototypes.md`, `Hub-&-Persistence.md`.

### E11 — Cap precedence and guaranteed hits — Partially Resolved

**Resolved hit semantics:** `guaranteed_hit` bypasses the ordinary hit/Dodge roll, Parry, and Block. `unavoidable` now bypasses only hit/Dodge; its tooltip must explicitly say it can still be parried or blocked. The 5–95% clamp applies to ordinary rolled attacks, not these hit-roll bypasses. `unblockable` bypasses Block only. Guarantees do not override execution legality, damage mitigation/absorbs, or status immunity/CC thresholds.

**Existing-content migration:** Strong Strike is a true guaranteed hit. Magma Fissure retains its explicitly authored three-layer bypass by changing from the old `Unavoidable` label to `guaranteed_hit`; Severing Arc follows the existing area no-Dodge baseline with explicit wording. Piercing Volley's cone-shaped projectile spread still needs a per-arrow policy. [Ability Tag Assignments](Ability-Tag-Assignments.md) maps all current catalog entries and records the full ability-review queue.

**Cap precedence agreed:** The two authored increases are +5 **percentage points**, raising the ordinary Parry cap from 25% to 30% and Dodge from 75% to 80% when learned/applicable. Separately declared absolute caps remain firm. A higher cap does not itself raise the underlying stat.

**Progression direction agreed:** Cap-only increases belong later in progression; an ability that also directly increases the affected stat can be appropriate earlier. Parry Mastery currently also grants a counter-attack, and Evasion Mastery also grants Movement Speed, but neither directly raises its associated defensive chance. Review their current Level 2 cap components without silently removing those other effects. Exact new thresholds, any direct chance-bonus values, and multiple cap-increase stacking/upper bounds remain open. [Abilities & Spells](Abilities-&-Spells.md) owns the progression rule; A01 in [Ability Tag Assignments](Ability-Tag-Assignments.md) tracks the redesign work.

**Source pages:** `RTwP-Combat-Core.md`, `Ability-List.md`, `Affixes-&-Modularity.md`.

### E12 — Damage immunity and leashing — Resolved

**Resolution:** Enemies of every rank follow the no-damage-type-immunity rule while fighting. When an enemy is drawn beyond its authored leash radius/allowed pursuit area, it disengages, becomes temporarily Untargetable and damage-immune, clears threat, rapidly heals to full, and returns to spawn. Protection ends once the reset completes and it resumes idle behavior. This is an explicit reset-state exception, not combat resistance, a boss-phase immunity, or a special enemy rank. The trigger is crossing the authored pursuit boundary, not simply a character moving a fixed distance away from the enemy.

**Leash consistency:** Non-boss enemies, including elites, share the same leash-distance rule and setting regardless of enemy type. The shared numerical distance and its measurement/reference-boundary details remain open. Boss boundaries are intended to follow their arenas; exact arena-exit/reset conditions remain to be specified.

[Threat & Targeting](Threat-&-Targeting.md) owns the full trigger/sequence. [Combat Feedback](Combat-Feedback.md) displays "Resetting" rather than implying an immunity such as "Immune: Fire." Boundary authoring, status cleanup, and other reset details remain implementation/content work; this resolution does not invent them.

**Source pages:** `Threat-&-Targeting.md`, `Combat-Resolution.md`, `Combat-Feedback.md`.

### E13 — Strong Strike XP and pending modifier lifecycle — Resolved

**Resolution:** Strong Strike earns the common GCD-only ability award through normal Hand Share XP when consumed by an executed auto-attack, alongside that attack's normal interval-normalized award. Credit each budget once. The former weapon-only XP exception is retired; readiness alone, unused repetition, or cancellation grants no modifier XP. A special extra Strong Strike multiplier is not required.

**Modifier lifecycle agreed:** One pending modifier per character, with no stacking on one attack and no FIFO for future attacks. Reserve Stamina on successful readiness and trigger the GCD. Stun pauses the pending state/reservation. On the eligible modified attack's execution, spend the reservation, clear the pending slot, and begin any authored personal cooldown; do not trigger a second GCD. Strong Strike itself has no personal cooldown beyond the GCD. Explicit cancellation releases the reservation, grants no XP, and starts no personal cooldown; the already-triggered GCD is not refunded.

[Combat Timing & Actions](Combat-Timing-&-Actions.md) owns execution/queue rules, [Resources](Resources.md) owns reservation accounting, and [Skill XP](Skill-XP.md) owns the two distinct XP budgets. This modifier slot does not change the existing pause-command queue limit.

**Deferred authoring details:** Specify second-selection cancel/replace/reject UI, other cancellation events, resource drains/cost/cap changes, save/load, and exact combined armor-XP event handling. Universal affix identity remains E24. These details do not reopen the agreed single-pending lifecycle or Strong Strike's normal hand routing.

**Source pages:** `Ability-List.md`, `Abilities-&-Spells.md`, `Skills-&-Proficiencies.md`.

### E14 — Armor XP and coverage-based mastery — Partially Resolved

**Resolved XP structure:** Qualifying combat actions generate a small, role-neutral armor XP budget, divided among equipped armor types using E05's 2/2/1/1/1 weights. Reuse the action eligibility and normalization principles in [Skill XP](Skill-XP.md): effective intervals for auto-attacks, a common GCD-only award with bounded cooldown bonuses and authored exceptions for activated abilities, and no duplicate full awards from hits/ticks. There are no type-specific bonuses and no additional defensive-practice award for taking hits, dodging, or holding threat. Armor allocation is distinct from the conserved weapon/support hand budget.

**Remaining XP work:** Tune the armor budget/rate, useful-effect tests for support/utility actions, combined auto-attack/ability rates, multi-hit/tick/trigger boundaries, empty-slot allocation, rounding, and capped-skill redistribution. Do not restore the retired encounter-wide pool or add defensive/type-specific bonuses while resolving these details.

**Retired brainstorm:** Heavy/Medium XP bonuses for taking hits (more for Heavy), Light bonuses for dodges/spells, Medium bonuses for attacks, and all worn types for highest threat were considered. These bonuses are not part of the adopted role-neutral system; armor types are not assigned to combat roles by XP triggers.

**Mastery baseline agreed, open to tuning:** Proficiency means skill mastery. Automatic armor skill bonuses use the same 2/2/1/1/1 coverage weights as XP. For a full five-slot loadout, multiply each type's reference mastery benefit at its own skill level by that type's coverage shares / 7. Four Heavy pieces plus a Light helmet therefore grant 6/7 of the Heavy benefit and 1/7 of the Light benefit. Tooltips must state the coverage condition and that Chest/Legs count twice. Numerical benefit strength and partial-suit behavior remain tuning/implementation work. The Heavy proficiency term adds mitigation percentage points, despite older Armor Rating wording; do not implement both as separate bonuses. Earned permanent stat growth is separate and remains permanent; coverage requirements for purchased abilities need explicit authoring. Family set bonuses already use 2/3/4 matching-family pieces, cap at four, and remain worth less than one Major block swap. They are distinct from Heavy/Medium/Light mastery benefits. Magic and utility XP routing also remain open.

**Source pages:** `Skills-&-Proficiencies.md`, `Armor-Data-Model.md`, `Gear-Slots-&-Silhouette.md`, `Glossary.md`.

### E15 — Pity counter semantics — Core Rules Resolved

**Resolution:** Count individual eligible equipment drops, not kills/chest openings. Two equipment items from one source count as two sequential events; non-equipment rewards and sources with no equipment do not increment quality counters. A drop of the target tier **or higher** resets that tier's counter. For example, T3 resets T2 and T3, while active higher-tier counters still advance because T3 is below their targets. Keep the existing per-tier/zone model and tier-availability gates; pity cannot unlock a gated tier.

**Boundary clarified:** After N consecutive eligible below-tier equipment drops, the next eligible item is guaranteed to meet that tier. Thus the provisional T2 threshold of 5 means five T1 items followed by a sixth item at least T2, absent an earlier qualifying drop. Process each generated item before evaluating the next, even within one source's multi-item drop. The 5/10/15/20 thresholds remain tunable; V1 remains without pity.

**Remaining work:** Define counter persistence between expeditions, detailed source/pool eligibility, and arbitration for multiple due counters. These implementation/design details do not reopen individual-item counting, tier-or-higher resets, or availability gates. [Loot Generation](Loot-Generation.md) owns the rule.

**Source pages:** `Loot-Generation.md`, `Prototypes.md`.

### E16 — Set membership and jewelry slots — Resolved

Every armor shell requires family membership at every quality, including T0; this supersedes the schema's former optional field and agrees with the loot rules. Normal family bonuses provide light build direction at 2/3/4 matching pieces, with no additional fifth-piece bonus and total value below one Major block swap. Weapons and jewelry do not participate in normal armor-family bonuses. Possible special armor sets, weapon pairs, and jewelry sets are deferred bespoke-content considerations, with membership rules and effects still undesigned.

The two jewelry slots are generic: each accepts a ring or amulet and draws from the full affix pool. Two rings, two amulets, or one of each remain valid. [Gear Slots & Silhouette](Gear-Slots-&-Silhouette.md) owns these rules.

**Source pages:** `Armor-Data-Model.md`, `Gear-Slots-&-Silhouette.md`, `Affixes-&-Modularity.md`, `Loot,-Drops-&-Economy.md`.

### E17 — Staff catalog wording

The catalog now points to [Weapon Data Model](Weapon-Data-Model.md)'s melee-delivered 100% Magic Staff default. Blunt/Magic descriptions are retained as variant history rather than a competing default. Exact alternate profiles remain content-authoring work; no growth split or damage default has changed. Club wording likewise follows its documented Blunt/Magic default while allowing authored mundane Blunt variants.

**Source pages:** `Skill-List.md`, `Weapon-Data-Model.md`, `Skills-&-Proficiencies.md`, `Abilities-&-Spells.md`.

### E18 — Warding mitigation operation — Resolved

Warding increases Magic Resistance by 5 percentage points, adding to the same blanket pool as WIS. The former `magic_damage_taken -5%` representation is superseded by an additive `magic_resistance` modifier. WIS contributes up to 40 percentage points; additional blanket bonuses can raise the pool beyond that. Generic magic uses blanket resistance capped at 75%. Each element adds its specific resistance to the blanket pool before applying its 75% total cap. [Derived Stats](Derived-Stats.md) and [Combat Resolution](Combat-Resolution.md) own the calculation; [Status Catalog](Status-Catalog.md) owns Warding's definition.

**Source pages:** `Buffs-List.md`, `Ability-List.md`, `Status-Effects-Schema.md`.

### E19 — Tag vocabulary and status ownership — Partially Resolved

**Vocabulary resolution:** Damage-classification metadata uses canonical `physical` / `magical`. Burn's legacy damage-classification `magic` spelling is normalized in [Status Catalog](Status-Catalog.md) and periodic schema examples; ids and effects do not change. Status/dispel-category uses of magic are a separate role, not a grant of magic-damage classification to a heal or aura. [Ability Tags & Authoring](Ability-Tags-&-Authoring.md) now defines resolution vocabulary and [Ability Tag Assignments](Ability-Tag-Assignments.md) maps existing abilities; exact Resource field names and runtime migration remain implementation work.

**Resolved DoT direction:** Each source owns a separate stack group of each DoT on a target. Reapplication adds stacks and refreshes that group's duration without restarting its tick timer. Each DoT has a cap, normally sharing one baseline value; specific cap-increasing passives may be authored later. Stack-consuming abilities normally consume matching stacks from any source and scale from consumed count and the user's applicable stats, not the DoT's damage. Exact affected types and all-versus-limited consumption must be explicit.

**Resolved control direction:** Each control type has one target-wide instance. An incoming Stun only replaces the current Stun if its effective duration exceeds the remaining duration; equal/shorter Stuns do nothing. Fear refresh changes whom the target flees from. Charm uses autonomous weapon-range auto-attacks rather than direct orders. Cross-type overrides must be authored and intuitive; Stun is intended to override other control behavior, with Frozen's relationship still open. [Status Stacking & Control](Status-Stacking-&-Control.md) owns these rules.

**Resolved DoT/HoT scaling:** Dynamic source scaling is the default for damage-over-time and healing-over-time effects. Each tick uses the source's current applicable stats and scaling modifiers; buffs/debuffs affect active effects while present and expire normally rather than being snapshotted. HoT stacking/refresh ownership and unspecified scaling policies for other periodic effects remain open.

**Resolved at-cap behavior:** A successful DoT reapplication at the cap refreshes that source's group duration without adding stacks, restarting its tick timer, or granting an extra tick. The applying ability's normal direct-damage resolution is unchanged.

**Resolved Mark Target direction:** The personal base ability grants its source the documented 10% bonus. The party-wide upgrade unlocks a version benefiting the party while preserving personal access; each character supplies one chosen mark type. Marks retain their source/duration independently. An attacker can receive one personal and one party contribution, added together (10% + 10% = 20% at current values); additional same-type marks do not add bonuses. Keep early prototype access for testing. Final-game placement is personal mid progression and party upgrade late progression within its eventual owning skill. Exact skill assignment, numeric thresholds, upgrade name, costs, version switching, and target-count limits remain open. [Status Stacking & Control](Status-Stacking-&-Control.md) owns the rule.

**Resolved control override lifecycle:** By default, an overridden effect's behavior is suppressed while its duration continues in simulation time. When the overriding effect ends, re-evaluate remaining active controls; the suppressed behavior resumes only if the effect remains active and is no longer overridden. Expiration ends it normally, and exceptions require explicit authoring. See [Status Stacking & Control](Status-Stacking-&-Control.md).

**Remaining decisions:** The shared cap value, exact per-stack damage behavior and cap-increase rules; limited-consumption ordering across sources; Charm targeting/break conditions; the full control override matrix; exact Mark Target upgrade authoring, version switching, and target-count limits; HoT stacking/refresh ownership; and unspecified scaling policies for other periodic effects. The earlier refresh-only DoT direction is superseded; no exact cap or new damage coefficient is selected.

**Source pages:** `Abilities-&-Spells.md`, `Affixes-&-Modularity.md`, `Status-Effects-Schema.md`, `Debuffs-List.md`.

### E20 — GCD and cooldown values

Concurrent GCD/personal cooldowns are agreed. 1.2 seconds remains the recorded GCD baseline; 1.0 is proposed. Reduced-GCD Skirmisher's Cut and existing movement/interrupt/counter exceptions need explicit review. The roughly one-minute guideline is not a hard cap; forced stealth's earlier 3–5 minute estimate remains under review.

**Explicit pending-modifier exception:** GCD begins when the modifier is readied; any personal cooldown begins on the consuming attack's execution, without a second GCD. This is not a rule that adds the GCD duration to every ability's cooldown. Strong Strike has no personal cooldown. See E13 and [Combat Timing & Actions](Combat-Timing-&-Actions.md).

**Source pages:** `RTwP-Combat-Core.md`, `Prototypes.md`, `Ability-List.md`.

### E21 — Documentation status and missing plans

The repository includes design documentation and the Recruitment Lab. The game is still in preproduction. Distinguish scoped features from implemented ones, especially for Directives, persistence and the art and item-level outlines. See [current status](STATUS.md).

**Source pages:** `Prototypes.md`, `Ability-List.md`, `Home.md`, `Tactical-Directives.md`, `Hub-&-Persistence.md`.

### E22 — V1 ability count

**Pre-implementation checkpoint:** Review V1 abilities directly with the user before implementing them in Godot. Settle the test roster and essential behavior/values using [Ability List](Ability-List.md) and [Ability Tag Assignments](Ability-Tag-Assignments.md), including provisional placements and explicit prototype simplifications. [Prototypes](Prototypes.md) records this checkpoint.

The original estimate was 27 skill catalog entries. See [current catalog coverage](Ability-Tag-Assignments.md) for counts after the Shield revision. Perception still has one unfilled Level 1 detection slot and its older Perception Level 2 entries also need review. Strong Strike still appears under both Sword and Bow. Distinguish authored entries, planning slots, and unique implementations when estimating work.

**Inventory clarification:** Deduplicating Strong Strike gives 25 named skill-table abilities; adding universal Auto-Attack gives 26 distinct named catalog abilities. [Ability Tag Assignments](Ability-Tag-Assignments.md) covers all 26 plus the unfilled Perception starting slot. Named later concepts are tracked separately and do not count as complete abilities.

**Source pages:** `Prototypes.md`, `Ability-List.md`.

### E23 — Bare hands and support-skill descriptions

The latest provisional hand-share table awards bare hands Dual Wield XP and fist-weapon/empty-hand Fencer XP. Older support descriptions say Dual Wield levels with two 1H weapons and Fencer with a 1H weapon or Unarmed plus an empty off-hand. Align the catalog with the distinction between an equipped fist weapon and virtual unarmed hands, while keeping the hand-share baseline provisional.

**Source pages:** `Skill-List.md`, `Skills-&-Proficiencies.md`, `Gear-Slots-&-Silhouette.md`.

### E24 — Universal ability skill-scope identity

Borrowed Axe abilities retain Axe affix identity while training the equipped weapons. Universal Strong Strike has several weapon-skill unlock paths. Specify its authored scope identity and same-axis matching behavior so its multiple unlock paths do not accidentally create conflicting affix requirements.

**Source pages:** `Ability-List.md`, `Abilities-&-Spells.md`, `Affixes-&-Modularity.md`.

### E25 — Warden's Focus mitigation operation — Resolved

Warden's Focus increases Magic Resistance by 8 percentage points: `magic_resistance`, operation `add`, value +8 percentage points. It joins the same blanket pool as WIS and Warding, protecting against elemental and generic magic. WIS contributes up to 40 percentage points; generic resistance and each element's combined blanket + specific resistance cap at 75%.

The earlier “Magic damage taken −8%” wording is superseded by this explicit additive-resistance operation. The block remains V1, Major, generator-sourced, globally scoped, and restricted to armor/jewelry, with effect type `mitigation_mod`. [Affixes & Modularity](Affixes-&-Modularity.md) owns its definition.

**Source pages:** `Affixes-&-Modularity.md`, `Ability-Tags-&-Authoring.md`, `Derived-Stats.md`, `Status-Catalog.md`.

### E26 — Healing critical chance and target Anti-Crit — Resolved

Direct healing and HoTs ignore an allied recipient's Anti-Crit. Actual healing of a non-ally, when permitted by the ability, applies target Anti-Crit against the healer's critical chance. The previous blanket application to allied healing is superseded. Damage always uses its normal target Anti-Crit rule, including restorative Light converted to Holy damage against allied undead. Resolve the outcome before one critical roll; the baseline critical multiplier remains 2.0×.

Every Light Magic healing ability deals Holy damage to undead regardless of allegiance, including direct heals, HoTs, and future healing spells. Damage scales from the school's 70 WIS / 30 INT split. Allied Light heals can critically damage friendly undead, with normal target Anti-Crit. This supersedes the earlier WIS-only shorthand. Dark Magic healing is exclusive to undead. [Healing & Undead](Healing-&-Undead.md) owns these interactions and the remaining target/hit/bonus-matching questions. Ordinary Light resurrection is intended to require a somewhat rare, expensive reagent; routine healing such as Mending Light retains its Mana-only cost. Resurrection abilities, values, and exact reagents remain to be authored before implementation.

**Source pages:** `Derived-Stats.md`, `Combat-Resolution.md`, `Status-Effects-Schema.md`, `Armor-Data-Model.md`.

## Resolved Editorial Findings

### E04 — Randomness terminology — Resolved

**Resolution:** Drops randomly select and combine legal authored components. Each component has fixed authored values without an additional random strength roll; those values can be flat, percentage-based, or mechanical effects. Crafting is deterministic. Replace the ambiguous blanket statement that there are no procedural RNG rolls.

**Original source pages:** `Equipment-&-Build-Synergy.md`, `Affixes-&-Modularity.md`, `Loot,-Drops-&-Economy.md`.

### Stat Modifier Progression and Recycling — Direction Established

Progression magnitude is separate from quality budget and Minor/Major cost. Stronger standard variants replace weaker future drops as progression advances; discovering the improved recipe replaces its weaker output when craftable. Owned equipment and loose blocks never upgrade automatically. Straightforward stat recipe improvements retain ingredient types, with quantities tunable, and use plain effect labels rather than requiring decorative names.

Obsolete loose blocks can be recycled toward newer recipes with generous partial material recovery. Crafted items/blocks can grant ordinary qualifying-source Salvaging XP. Partial recovery makes repeated crafting/salvaging resource-funded training; no salvaged-material tag is adopted. Exact recovery outputs, rates, eligibility, unlocks, progression thresholds, and drop-pool mappings remain open. No separate direct block-upgrade system is selected. See [Affixes & Modularity](Affixes-&-Modularity.md), [Hub Economy & Crafting](Hub-Economy-&-Crafting.md), and [Salvaging](Salvaging.md).

### Equipment Access and Recruitment — Direction Established

[Starting roles](Classless-Characters.md#recruitment-and-starting-roles) follow attribute generation. The earlier wiki discussed investing in a veteran versus hiring a high-potential prodigy. Whether exceptional or poor recruits differ in total points, in suitability for particular builds or both remains open. No quality bands or probabilities are confirmed.

Acquired gear has no character-level, attribute, class, or proficiency equip gates. Slot/hand compatibility and ability-use requirements remain. Gear helps recruit catch-up without replacing personal skill/ability progression; validate mixed-level-party scaling accordingly.

Party establishment/recruitment is primarily an early/mid-game consideration; building an army or repeatedly replacing veterans is not the intended focus. Constrain starting-stat totals through a fixed budget or narrow range so recruits offer different strengths rather than universally superior rolls. Exact totals/distribution, compatibility with the preserved 3–10 per-stat / minimum-28 baseline, and the strength of role-optimal candidates remain to be determined. See [Classless Characters](Classless-Characters.md) and [Core Stats & Progression](Core-Stats-&-Progression.md).

### E03 — Crafting and crafter scope — Resolved

**Resolution:** V1 validates item destruction and scrap output through a debug operation. V2 implements player-facing Salvaging, basic recipe discovery, the crafting bench, and crafter NPC progression. V3 adds advanced reforge/composition features. Crafter NPC implementation is not required in V1; advanced Salvaging recovery milestones remain open.

**Superseded statements:** Static crafter presence in V1 is not a prototype requirement. Older notes deferring all crafting/composition to V3 apply only to the advanced features; they do not defer the V2 basic loop. The duplicate loot-page scope has been consolidated in [Prototypes](Prototypes.md).

**Original source pages:** `Prototypes.md`, `Loot,-Drops-&-Economy.md`, `Affixes-&-Modularity.md`.

### E01 — Smart Drop Weighting — Removed

**Resolution:** Remove smart drop weighting from the game and every prototype scope. Drops use authored pools and item-generation constraints without adapting to the party's skills, XP activity, equipment, or current builds. See [Loot Generation](Loot-Generation.md).

**Rationale:** The full party has five characters, and hybrids and varied builds should be viable. Favoring skills already in use could reinforce established builds and steer the player away from discovering new combinations.

**Retired proposal:** The old design gave each drop a tunable 30–50% chance to favor blocks matching the party's active skill XP activity, with the remaining 50–70% selected without that bias. Sword, Heavy Armor, and Fire Magic activity could favor STR/VIT/INT and those skill-scoped blocks. Its conflicting V1/V2 placement is superseded by removal. Quality-tier pity protection remains separate from build suitability.

**Original source pages:** `Prototypes.md`, `Loot,-Drops-&-Economy.md`.

### Enemy Inspection — Scrutiny Removed

Scrutiny is removed. Its retired behavior was a 0-cost, 10-second-cooldown active reveal of target resistances, vulnerabilities, and immunities. Perception remains character-owned with a trap, false-wall, and similar environmental-detection direction. Replacement ability details and review of older marking/combat abilities remain open.

### Dungeon Geography and Recorded Enemy Stats — Direction Established

Dungeon geography is fixed; placements, objectives, and active entrances/exits vary by mission. Previously discovered geography persists. Recorded enemy stats should be general, potentially archetype-based for readability, rather than exact cached mission numbers. Profile format and disclosure stages remain open.

## Cartography, Encyclopedia, and Intel Open Work

The working progression and encountered-entry rules are recorded in [Cartography](Cartography.md), [Encyclopedia](Encyclopedia.md), and [Hub Intel](Hub-Intel.md). Remaining design decisions include:

- Stable area identity and current-mission placement/entrance/exit data, with retained map discovery.
- Exact Cartography XP events/awards and repeat rules, levels, caps, and numeric Intel prerequisites/costs. The direction is meaningful discoveries, distinct mission objectives, and new enemy knowledge beyond first-time terrain.
- Evidence requirements for eligible retroactive updates from retained encounters; a forced repeat encounter is not the baseline.
- Intel's progression owner, leveling/XP method, later passive pairs, thresholds, point income/costs, and their relationship to existing Gold upgrades. The first enemy-focused pair is Attack Types versus bundled Weaknesses/Resistances; either can be purchased first and both remain learnable.
- Enemy-stat disclosure milestones and general/archetype profile labels and granularity.
- Current versus last-known map markers, their detail, and whether markers reveal surrounding terrain.
- Encounter definitions, Intel previews of unseen enemies, and undiscovered items in revealed drop pools. Early records include observed drops; later progression reveals complete pools/quality information.
- Globally encountered ability/effect entries versus gated enemy capability associations, while preserving actionable combat telegraphs and feedback.
- How Perception's environmental detections are recorded on the shared map, including fixed secrets and variable trap placements.
- When existing boss-based derived-stat previews become available under the new boss-information gates.
- Alternative entrance prerequisites, mission restrictions, and chest-marker unlocks.
- Prototype scope and always-accessible Encyclopedia UI/pause behavior.

Cartography directly unlocks recording. Intel upgrades govern pre-mission forecasts; purchasing Intel is not a recording requirement. The early Intel pair allows either Attack Types or defensive information first. Cartography's own pairings and recording thresholds and Intel's later pairs remain open.

## Shared Ability Progression — Remaining Work

[Abilities & Spells](Abilities-&-Spells.md) owns the shared model: starting abilities/functions enable use and XP; the first of five character purchase pairs appears at level 2; paired choices should extend to every skill where practical, including player and Hub crafting skills. All abilities remain learnable, subject to availability and point cost. Skill Points are general-use per owner, never transferred between owners.

Define player/Hub point sources, income relative to ability availability, purchase costs, skill-specific pairs and thresholds, and crafting-perk versus recipe/build-permission boundaries. Preserve Strong Strike's level 1 introduction and the default magic spells. See E13 for the resolved XP lifecycle and E11 for hit guarantees. Universal affix identity remains open in E24.

## Encyclopedia Lore and Material Rewards — Remaining Work

Lore text expands automatically alongside entry knowledge: encounter descriptions first, related blurbs with later fields such as attack types. This is complementary information, not a separate Lore skill or aesthetic/story reward track.

Encyclopedia progress grants a small, bounded material-gain benefit, with most value earned through ordinary exploration and milestone progress rather than mandatory completion. It is excluded from the party-level enemy-scaling reference. Define milestones, eligible materials/sources, chance versus quantity, values, stacking, and the ceiling. No damage or XP bonus is adopted. See [Encyclopedia](Encyclopedia.md).

## Telegraph Invariance — Remaining Interaction Review

No skill or other mechanic modifies telegraphs. Intel and knowledge progression cannot change their live presentation. Existing cast-time and 2-Handed AoE-radius modifiers need reconciliation with truthful attack indicators; do not silently alter those existing mechanics or display inaccurate telegraphs. See [Combat Feedback](Combat-Feedback.md), [Skill List](Skill-List.md), and [Affixes & Modularity](Affixes-&-Modularity.md).

## Dungeon and Mission Open Work

Multiple routes, entrances, exits, and different mission experiences within fixed dungeon geography are the direction in [Dungeon & Mission Design](Dungeon-&-Mission-Design.md), with Blackrock Depths as a structural reference. Placements, objectives, and active entrances/exits vary. Mission eligibility, authoring, and arrival/departure rules remain open.

## Affix Concepts and Deferred Work

- **Damage conversion details.** Physical-to-magic, magic-to-elemental, and related conversion effects are conceptual only. They are deferred until the ability/equipment balance pass.
- **Club and Staff damage splits.** [Weapon Data Model](Weapon-Data-Model.md) owns the documented Club Blunt/Magic and Staff 100% Magic defaults, stat profiles, and allowed variants. These defaults are not unresolved alternatives here; numerical variant authoring and interactions still require tuning.
- **LCK damage identity.** LCK is currently treated as a Critical Strike modifier, not a damage classification. True damage is not planned for V1.
- **DPS meter.** Deferred. However, the engine must preserve damage attribution, source, classification, periodic vs. direct origin, and threat linkage so a future meter or breakdown tool does not require rebuilding the combat core.
- **Advanced crafting / reforge.** V3 scope. Basic forging/composition, recipes, and crafter progression are V2 scope; see [Prototypes](Prototypes.md).
- **Ability tagging pass.** The current catalog is mapped in [Ability Tag Assignments](Ability-Tag-Assignments.md) using [Ability Tags & Authoring](Ability-Tags-&-Authoring.md). Resource implementation and the recorded incomplete fields/review queue remain open; the documentation mapping itself is complete for existing entries.

## Crafting and Stat Variant Dependencies — Remaining Work

- Map crafter levels and paired Skill Point purchases to production capabilities. The older level 1 → T1/T2, 5 → T3, 10 → T4, 15 → T5 examples do not distinguish equipment quality, component magnitude brackets, and Minor/Major cost classes. Empty shells remain T0; preserve the examples without treating “T3 block” as a new class.
- Define the progression trigger and exact drop pools affected when a stronger stat variant replaces its weaker counterpart, including revisits and mixed-level parties. Discovery of the recipe and availability of the stronger drop are separate events. Owned item definitions/instances must retain their original variant values.
- Reconcile generous partial material recovery with intact shell/block recovery and crafter XP from composition. Returning all intact inputs and recomposing them could bypass a material-loss rule unless costs or XP boundaries account for it. Retaining shells/blocks remains the direction; no extra fee, tag, or XP exception is selected by this audit.

## Enemy Open Questions

- **Enrage timers:** See [Enemy Behavior](Enemy-Behavior.md).
- **Enemy LCK and crit defaults:** LCK belongs to the newly shared seven-stat framework. The retired derived-only “no enemy LCK” statement is superseded. Reconcile the earlier authored-only enemy crit policy with shared LCK/Anti-Crit calculations, enemy presets, and rank traits; do not silently assume either universal enemy crits or a completed no-crit exception. Exact defaults remain open in [Enemy Generation](Enemy-Generation.md).
- **Search behavior depth:** how long enemies investigate last-known positions while all targets are Stealthed. Prototype-level detail.
- **Boss CC Meter visibility:** visible live bar and its relationship to Cartography/Intel boss-mechanic information remain a UI decision. The older Perception-reveal option is superseded by its environmental-detection direction.

## Hub and Persistence Open Work

- **Overall Hub progression beyond feature unlocks:** Decide whether the Hub has an overarching progression structure, what advances it, and how it governs upgrade availability and purchase costs alongside individual NPC/service progression. No Hub-wide level, XP track, or additional progression currency is selected.
- Save/load schema, versioning, migrations, and recovery.
- Persistence of player-owned skill progression, including Salvaging, independently of party membership.
- **Calendar details:** [Calendar](Calendar.md) owns the agreed one-expedition/one-day clock, manual day advancement, availability direction, and return-day treatment timing. Expedition return begins the next day; newly started recovery counts from that day, with completion on start day plus duration and no retroactive credit for the expedition. Define the ordering of other day-transition events, availability schedules/previews, passive training eligibility on manually passed days, and implementation milestones. [Hub Economy & Crafting](Hub-Economy-&-Crafting.md) owns the initial three-day restock and Scout Fee escalation/reset; exact costs remain for testing.
- **Recovery and minor injuries:** [Recovery & Injuries](Recovery-&-Injuries.md) owns 0-HP downing, in-dungeon resurrection, extraction to Hub recovery, full resource restoration for returning non-downed characters, persistent curses, purchased Triage improvements without treatment XP, guaranteed minor injury on the first downing of each run, the one-new-minor-injury-per-character-per-run cap, accumulation of untreated injuries across runs, deployment eligibility, and concurrent treatment. Minor injuries are randomly selected with equal weight from a shared authored pool; each named injury has exactly two negative numerical effects, initially on specific combat values rather than core attributes. Aim for comparable practical severity across builds and penalties that influence treatment/deployment decisions. Duplicates remain separate instances whose matching penalties add, with combined injury reductions capped at 50% per affected value as an initial baseline. This is not an injury-count limit. Initial treatment baselines are one day for minor injuries, two days for returning downed, unlimited simultaneous patients, and time-only routine treatment; curse durations are authored individually. Test those baselines, extend/balance the catalog, and define total concurrent-injury limit if any, upgrade costs/availability, curse-specific treatment durations/eligibility, treatment upgrades, and authored resurrection abilities. Resurrection does not automatically cure injuries. Avoid overkill-based baseline severity.
- **Initial injury test — agreed dependency:** Bruised Ribs reduces maximum Health and maximum Mana by 10% each; Concussion reduces damage dealt and healing done by 10% each. Each initially has a 50% selection chance, with a 50% ceiling on combined injury reductions per affected value. Test these entries at the end of the version implementing party mechanics and the downed state, or in a subsequent version, once those mechanics work. Assign the exact version number when that prerequisite milestone is scoped; do not assume a new V1 requirement. See [Prototypes](Prototypes.md) and [Recovery & Injuries](Recovery-&-Injuries.md).
- **Treatment costs and cancellation — resolved baseline:** Routine triage initially costs time only, with no admission/treatment fee or payment to refund. Improvements are purchased separately; their currency, costs, and availability remain open. Optional treatment can be canceled for a character otherwise eligible to deploy. Unfinished treatment progress resets and a later attempt requires the full applicable duration; completed concurrent treatments remain completed. Cancellation cannot bypass mandatory downed recovery. [Recovery & Injuries](Recovery-&-Injuries.md) owns these rules. Treatment fees may be reconsidered after testing; none are adopted.
- **Downed resources — resolved baseline:** Retain remaining Mana and Stamina, subject to applicable maximums. Normal regeneration pauses while downed and resumes after resurrection. Ordinary resurrection restores Health only; particular abilities may explicitly add resource restoration. Define the actual Health restoration and each ability's additional benefits/costs during resurrection authoring. See [Resources](Resources.md), [Recovery & Injuries](Recovery-&-Injuries.md), and [Healing & Undead](Healing-&-Undead.md).
- **Downed targeting and threat — resolved baseline:** Downed characters are invalid enemy targets and take no further damage. Entering downed clears their accumulated threat from enemy tables; resurrection does not restore it. Their already-applied DoTs/HoTs continue on other targets without generating new threat for a downed source; subsequent ticks after resurrection resume normal threat, without retroactive accumulation. See [Recovery & Injuries](Recovery-&-Injuries.md), [Status Stacking & Control](Status-Stacking-&-Control.md), and [Threat & Targeting](Threat-&-Targeting.md).
- **Downed target cleanup and auras — clarification pending:** The direction is to clear buffs/debuffs from the downed character and reapply eligible party auras on resurrection. Clarify whether persistent curses are exempt, preserving their earlier explicit-removal/triage rule, and whether an aura provider going down removes that provider's aura from allies until resurrection. Hold the target-cleanup entry until these questions are resolved; injuries retain their agreed treatment requirement.
- **Major injuries and failure — separate discussions:** Major-injury escalation, permanence, limb loss/prosthetics, party wipes, failed-expedition consequences, and loot retention remain open. The minor-injury cap does not settle those systems. Engineering/Tinkerer ownership and progression, potentially analogous to Cartography/Intel, also need a separate discussion.
- **Undead resurrection design:** Define the proposed late-game Dark ability that raises an ally with the undead trait, its exceptionally rare initial reagent, and subsequent high-Mana-only undead resurrection. Decide whether transformation is permanent/reversible, its thematic benefits/drawbacks, and its interaction with injuries/recovery. The earlier Fire/Holy/Blunt weakness and Dark/Lightning resistance ideas are illustrative; no profile or magnitudes are selected. The Blood example was corrected to physical damage and does not propose a separate Blood damage type or school-specific undead resistance. See [Healing & Undead](Healing-&-Undead.md).
- Recruitment and dismissal costs and safeguards.
- Constrained total recruit base-stat budget/distribution, early/mid-game party-establishment focus, and mixed-level scaling with unrestricted acquired equipment. [Classless Characters](Classless-Characters.md) confirms that five is the active-party size, with one or more benched characters expected for build flexibility, training, and treatment absences. Characters cannot reset skill levels or undo/refund ability purchases; continuing to learn additional skills/abilities remains possible. Exact total roster capacity remains open; a large reserve army is not the focus.
- Stash/inventory limits and expansion.
- Training rates and permanent-growth treatment.
- Numeric Hub Intel upgrade requirements/costs and its interfaces; factions, contracts, reputation, and trade interfaces.

## Loot and Crafting Deferred Work

- **Item Levels & Scaling:** How base shell numbers (armor rating, base damage) scale across level brackets. Gated on [Enemy Overview](Enemy-Overview.md), which defines the enemy curve gear must keep pace with.
- **DPS Meter / Damage Tracking:** Deferred. The engine must preserve damage attribution (source unit, ability, classification, periodic vs. direct, threat linkage) so a future meter or breakdown tool does not require rebuilding the combat core.
- **Crafting / Reforge:** The existing structure is documented in [Hub Economy & Crafting](Hub-Economy-&-Crafting.md). V2 implements the basic loop; V3 extends it with advanced reforge/composition features. See [Prototypes](Prototypes.md).
- **Set Balance Tuning:** Set bonus values and the "less than one Major swap" guardrail need playtest validation once armor sets are in the player's hands.

## Directive Authoring Open Work

See [Tactical Directives](Tactical-Directives.md) for confirmed preset behavior and compatibility rules.

The established rules define the philosophy, slot limit, and pause override. Evaluation priority, scheduling, condition/action schemas, target selection, retry rules, conflict handling, and the editing UI are not yet specified. Do not infer those rules from the existence of ten slots.
