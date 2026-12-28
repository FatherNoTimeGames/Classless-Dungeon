[Home](Home.md) > [Glossary](Glossary.md)

# Glossary

A quick reference for design terminology. Linked system pages contain the full rules and prototype scope. Numeric tuning remains provisional.

## A

- **[Accuracy](Skills-&-Proficiencies.md):** Measure of mastery with equipped tools. Derived from Skill Level. Rolls against Dodge Chance.

- **[Affix Block](Affixes-&-Modularity.md):** Reusable, authored component attached to item shells. Provides stat bonuses, damage modifiers, status effects.

- **[Anti-Crit](Derived-Stats.md):** Defensive stat reducing incoming critical strike chance. Granted by armor mastery skills (0.25% per level reference); equipped coverage uses the same weights as armor XP, with numerical strength and partial-suit handling still open.

- **[Armor Rating](Armor-Data-Model.md):** Flat value from equipped armor contributing to physical damage mitigation.

- **[Auto-Attack](Weapon-Data-Model.md):** Universal toggleable ability firing on weapon's independent timer. Does not trigger GCD.

## B

- **[Base Shell](Affixes-&-Modularity.md):** Foundational item template defining its slot and inherent weapon/armor properties. Every armor shell requires a set-family tag, including T0. Stat bonuses are affix-block properties.

- **[Block](Combat-Resolution.md):** Defensive roll partially mitigating incoming damage. Governed by equipped Shield.

- **[Buff](Status-Catalog.md):** Beneficial status effect applied to allies or self.

## C

- **[Cartography](Cartography.md):** Player-owned skill that retains discovered fixed geography, develops current-mission map markers and Encyclopedia knowledge, qualifies Hub Intel upgrades, and enables alternative entrances at higher levels. Levels, XP, marker precision, and unlock rules remain open.

- **[CC (Crowd Control)](Enemy-Behavior.md):** Status effects restricting enemy movement or actions (Stun, Slow, etc.).

- **[CC Threshold](Enemy-Behavior.md):** Meter filling when CC effects land on elites/bosses. At 100 points, enemy Staggers.

- **[Coverage Weight](Gear-Slots-&-Silhouette.md):** Armor XP allocation weight: Chest/Legs 2 shares each; Head/Hands/Boots 1 each. Qualifying combat actions generate a small role-neutral budget, with no type-specific or additional defensive award. Mastery benefits use the same weights; for a full five-slot loadout, each type grants its coverage shares / 7 of its reference skill-level benefit. Numerical strength and partial-suit handling remain open.

- **[Crafting Scraps](Hub-Economy-&-Crafting.md):** Generic crafting currency obtained by salvaging unwanted items.

- **[Critical Strike](Derived-Stats.md):** Damage or healing multiplier (baseline 2.0×), with chance governed by the source's Luck. Damage and actual non-ally healing apply target Anti-Crit; allied healing ignores it. Light healing damaging undead follows damage rules. See [Healing & Undead](Healing-&-Undead.md).

## D

- **[Dungeon](Dungeon-&-Mission-Design.md):** Fixed multi-route geography supporting different missions, with varying placements, objectives, and active entrances/exits. When referring to a run, dungeon, expedition, and mission are interchangeable; a contract is separate.

- **[Damage Classification](Combat-Resolution.md):** Physical or magical classification used to route mitigation. Magical sources include elemental and generic magic damage.

- **[Damage Type](Combat-Resolution.md):** Specific damage categories: Slash, Pierce, Blunt, Fire, Frost, Lightning, Holy, Nature, Dark.

- **[Debuff](Status-Catalog.md):** Harmful status effect applied to enemies.

- **[DoT (Damage over Time)](Status-Stacking-&-Control.md):** Periodic damage with separate source-owned stack groups. Reapplication adds stacks and refreshes that group's duration without restarting ticks. Stack consumers normally use matching stacks from any source and scale from the user's stats and consumed count.

- **[Directive](Tactical-Directives.md):** Single rule in character's Tactical Directives. 10 directive slots per character.

- **[Dodge](Combat-Resolution.md):** Primary avoidance roll. Governed by AGI and Light Armor proficiency.

- **[Drop Engine](Loot-Generation.md):** Bounded procedural generation system assembling items from base shells and affix blocks.

## E

- **[Encyclopedia](Encyclopedia.md):** Always-accessible in-game reference with encounter-unlocked catalogs and dungeon maps. Enemy fields and map capabilities progress through Cartography/Hub Intel. Informational entries do not grant gameplay abilities or crafting recipes.

- **[Effective Stats](Core-Stats-&-Progression.md):** Inherent Stats + gear + buffs + passives. Used for all combat calculations.

- **[Expedition](Hub-&-Persistence.md):** A mission/dungeon run where the party explores, fights enemies, and collects loot. Each run costs one day under [Calendar](Calendar.md); contracts are separate objectives.

- **[Expedition Materials](Hub-Economy-&-Crafting.md):** Specific materials dropping from enemies, used in crafting.

## F

- **[Forced Stealth](Stealth.md):** Explicit forced-stealth effects have a maximum 3-second untargetable window and an earlier provisional 3–5 minute cooldown estimate for repositioning or follow-up abilities, now under review against the newer roughly one-minute mission-pacing guideline. See [Stealth](Stealth.md) for state and break-rule details.

## G

- **[Guaranteed Hit](Combat-Resolution.md):** Executed attack bypasses the hit/Dodge roll, Parry, and Block. Does not bypass normal damage mitigation or status immunity. Internal resolution name: `guaranteed_hit`; tooltips state all bypasses explicitly.

- **[GCD (Global Cooldown)](Combat-Timing-&-Actions.md):** Per-unit cooldown applied after most activated abilities. Current baseline 1.2 seconds; a rounded 1.0-second replacement is proposed. Ordinary personal cooldowns run concurrently with the GCD; do not add the durations. Pending modifiers explicitly start GCD on readiness and any personal cooldown on consumption, with no second GCD. Required timers must allow the relevant action.

- **[Gear Damping Weight](Retired-Party-Snapshot-Scaling.md):** Retired 0.5 weight from the historical effective-stat scaling proposal. The current party-level reference does not count equipment or passive effects directly.

- **[Growth Split](Skill-List.md):** Canonical 70/30 primary/secondary stat split distributing each earned skill level's XP-cost-weighted permanent training contribution. A shared strength coefficient applies; 2-Handed has no extra growth multiplier.

## H

- **[Hand Share XP](Skill-XP.md):** A provisional baseline, open to discussion and tuning, for distributing a qualifying weapon action's XP budget by equipped hands. Auto-attack budgets scale with attack interval; current dual-1H and fist/bare-hand configurations use five shares, and 2H uses three. Recipients and weights may change; distribution conserves each action's budget.

- **[Healer Threat Grace](Threat-&-Targeting.md):** A provisional 1–2 second window that delays enemy target switches caused by healing while healing threat accumulates normally. Show a visible UI indicator; trigger/refresh details remain open.

- **[Hub](Hub-&-Persistence.md):** Between-mission base for managing party, upgrading equipment, training skills.

- **[Hub Intel](Hub-Intel.md):** Cartography-gated Hub forecasting progression. The first enemy-focused purchase pair offers Attack Types versus bundled Weaknesses/Resistances; either can be bought first and both remain learnable. Ownership, leveling, and costs remain open. Intel does not gate Encyclopedia recording.

## I

- **[Inherent Stats](Core-Stats-&-Progression.md):** stat_base + all accumulated stat_growth. Used for leveling growth formula. Excludes gear.

## L

- **[Lagging Snapshot](Retired-Party-Snapshot-Scaling.md):** Retired mission-before-last difficulty anchor, superseded by average active-party character level at launch and Easy/Normal/Hard profiles.

- **[Leashing](Threat-&-Targeting.md):** An enemy drawn beyond its allowed pursuit area disengages, becomes temporarily Untargetable/damage-immune, clears threat, heals, and returns to spawn. Non-boss enemies share one leash-distance rule/setting regardless of type; bosses are intended to use arena boundaries. Protection ends on reset completion. This is reset protection, not combat damage-type immunity or merely a character-to-enemy distance check.

## M

- **[Magic Resistance](Derived-Stats.md):** Blanket mitigation from WIS (its contribution caps at 40%) plus additive blanket bonuses such as Warding. Generic magic resistance caps at 75%. Each element adds its specific resistance to the blanket pool before applying the same 75% total cap.

- **[Mana](Resources.md):** Resource consumed by spells, magical buffs/debuffs, healing magic. Maximum scales with INT, regeneration scales with WIS.

## P

- **[Pending Attack Modifier](Combat-Timing-&-Actions.md):** One readied modifier per character, consumed by a future eligible attack; no stacking or future-modifier FIFO. Reserve Stamina on readiness, retain it through Stun, spend on execution, and release on explicit cancellation. GCD starts on readiness; any personal cooldown starts on consumption.

- **[Perception](Skills-&-Proficiencies.md):** Character-owned detection of traps, false walls, and similar environmental features. Detailed abilities remain open; instant enemy-stat inspection is removed.

- **[Parry](Combat-Resolution.md):** Secondary avoidance roll. Governed by equipped Weapon Skill Level. Fully mitigates damage.

- **[Party Progression Reference](Enemy-Generation.md):** Initially, average active-party character level at mission launch. Enemy presets and the selected difficulty use this reference for the whole mission; gear and temporary effects do not change it. Historical party-stat snapshots are retired.

- **[Pause Commands](Combat-Timing-&-Actions.md):** Tactical commands issued while game is paused. Each unit can queue max 3 commands.

- **[Pity Timer](Loot-Generation.md):** Per-tier/zone quality protection counting individual eligible equipment drops. A tier-or-higher result resets its counter; lower-tier drops advance it. After the below-tier streak reaches its threshold, the next eligible item meets the minimum tier, subject to availability gates. V1 uses basic drop rates without pity.

- **[Proficiency](Skills-&-Proficiencies.md):** Mastery represented by skill level. Armor mastery benefits depend on equipped type coverage; this is separate from earned permanent stat growth and family set bonuses.

## Q

- **[Quality Tier](Loot-Generation.md):** Item rarity classification (T0-T5). Determines point budget for affix blocks.

## R

- **[Resource Reservation](Resources.md):** Stamina held for a pending modifier remains part of current Stamina but is unavailable for other spending. Spend it once on attack execution or release it on cancellation; release is not a refund. Regeneration only restores actual missing Stamina.

- **[Relative Delta Rule](Tuning-&-Validation.md):** Tune gear bonuses relative to expected character stats so upgrades feel impactful. +1 to +5 is a provisional reference range, not a permanent stat or progression ceiling.

- **[RTwP (Real-Time-with-Pause)](Combat-Overview.md):** Combat system where game runs in real-time but can be paused to issue tactical commands.

## S

- **[Salvaging](Salvaging.md):** Player-owned Hub/between-fights inventory skill for scraps, component recovery/recycling, and primary recipe discovery through analysis. Qualifying found and crafted items/blocks use the provisional per-item XP budget equally in batches or individually. Recovery is generous but partial, with values/unlocks open. No direct battle use or character-training interaction.

- **[Set Family](Gear-Slots-&-Silhouette.md):** Required thematic family tag on every armor base shell, including T0. Wearing 2/3/4 matching pieces activates minor family bonuses; a fifth adds no further bonus. Possible later bespoke sets are distinct from this normal armor-only system.

- **[Signature Block](Affixes-&-Modularity.md):** Hand-authored affix outside the generator pool. It consumes no budget points and is deferred from V1.

- **[Skill](Skills-&-Proficiencies.md):** Progression owned by a character or the player. Character skills train weapon types, support stances, armor types, magic schools, or utility disciplines. Player-owned Salvaging and Cartography have separate progression rules and meta progression passives.

- **[Skill Points](Abilities-&-Spells.md):** General-use ability-purchase currency within each owner's pool, previously called Ability Points. Character reward draft: completed qualifying skill-level XP cost / shared XP-per-point constant, with fractional credit carried per owner and whole points awarded on level-up. Requires testing; eligibility exceptions, player/Hub income, and final costs remain open. Owners do not share points, and purchases do not gate further skill XP.

- **[Skill XP Per Action](Skill-XP.md):** Each qualifying action produces an XP budget distributed to eligible skills. Weapon/support XP uses equipped-hand shares and conserves the total budget. This replaces the old end-of-encounter Skill XP Pool.

- **[Split Calculation](Combat-Resolution.md):** System for hybrid weapons dividing damage into pockets by damage type percentages.

- **[Stagger](Enemy-Behavior.md):** At the elite/boss CC threshold, apply the authored stagger. Provisional baseline: 100 points, a 3-second stun, and +20% damage taken; recovery immunity prevents stun-locking.

- **[Stamina](Resources.md):** Resource consumed by physical/martial abilities. Baseline maximum: 100. Regenerates quickly.

- **[Stat Growth](Core-Stats-&-Progression.md):** Working formula: (stat_base + accumulated_skill_bonus) ÷ (stat_current + 5). The skill term is permanent training potential, separate from spendable Skill Points. Contribution values require tuning; the earlier additive-outside formula is retained for comparison in the owner page.

- **[Stealth](Stealth.md):** A targeting state that retains threat and suppresses auto-attacks. Existing source-attributed DoT ticks do not break the source's stealth; taking damage and new hostile actions can.

- **[Sticky Aggro](Threat-&-Targeting.md):** Enemy threat system where enemies don't switch targets unless new target exceeds current by +10% (melee) or +30% (ranged).

## T

- **[Tactical Directives](Tactical-Directives.md):** Companion behavior rules supplied by a preset or authored by the player. 10 directive slots per character.

- **[Telegraph](Combat-Feedback.md):** Consistent authored visual/audio indicator of an incoming action. No skill or other mechanic modifies telegraphs. All reactable enemy behaviors remain telegraphed.

- **[Threat](Threat-&-Targeting.md):** Value determining enemy targeting. 1 damage = 1 threat, 1 effective healing = 1.5 threat.

- **[Training Grounds](Hub-&-Persistence.md):** Hub feature where recruits left behind can passively gain Skill XP in chosen weapon/armor.

## U

- **[Unavoidable](Combat-Resolution.md):** Attack bypasses only the hit/Dodge roll; it can still be parried or blocked. Internal name: `unavoidable`. Tooltips must explicitly state this behavior rather than relying on the label alone.

- **[Unblockable](Combat-Resolution.md):** Attack bypasses Block only. Dodge and Parry still apply unless separately bypassed.

## V

- **[Vulnerability](Combat-Resolution.md):** Increased damage taken from a specific type. Recorded knowledge follows Cartography/Intel progression; live resolution feedback remains readable.
