[Home](Home.md) > [Combat Feedback](Combat-Feedback.md)

# Combat Feedback

This page defines the player-facing combat log system. The combat log is a core transparency tool for **Classless Dungeon**. It must explain what happened, why it happened, and which system caused it.

Core combat simulation rules live in [Combat Overview](Combat-Overview.md).

The combat log exists to support tactical readability, AI debugging, build verification, damage/healing review, status interaction clarity, and player trust in simulation rules. Because the player programs party behavior through Tactical Directives, the log must make cause and effect explicit.

## Expedition results

**Confirmed for the first playable.** On returning to the Hub, summarize loot and individual combat performance alongside each member’s character XP, skill XP by skill, level gains and attribute growth. Keep shared character awards distinct from individual practice. Use the recorded run to explain differences between characters so the player can adjust the next expedition.

**Proposed breakdown.** Start with damage dealt and taken, effective healing and threat changes. Display the [test XP rates](Tuning-&-Validation.md#expedition-xp-rates) alongside rewards to make accelerated runs recognizable.

## Party Performance records

**Confirmed direction.** Use shared combat and progression records for the live [Party Performance window](Interface-Design.md#party-performance) and [expedition results](#expedition-results). Support party totals, individual breakdowns and comparison of selected characters. Include damage dealt and received, effective healing and overhealing, defensive outcomes, threat generation and aggro duration, individual skill gains, attribute growth and Ability Points awarded. Distinguish shared character XP from individual skill practice.

Provide views for totals, averages, per-second rates, current and completed expeditions, and lifetime statistics. Update the current expedition view during play. Feed the [compact HUD meter](Interface-Design.md#party-performance) with the same records and calculations as the detailed view. Preserve data needed for lifetime and run-to-run comparisons. **Open.** Define event aggregation, rate denominators, who is included in each lifetime scope, detailed history retention, and implementation staging beyond the first playable summary. The ten-run history limit remains a candidate.

## Entry Fields

Each combat log entry should include enough data to support filtering, sorting, tooltips, and explanation.

Recommended entry fields:

- **Timestamp:** Combat time or real time.
- **Message:** Human-readable summary.
- **Tags:** One or more filter tags.
- **Source Unit / Target Unit:** Units involved.
- **Ability Reference:** Ability, item, status, or effect involved.
- **Value:** Damage, healing, threat, resource amount, duration, or stack count.
- **Resolution Type:** Explicitly states what kind of event occurred. See below.
- **Mitigation Type:** If applicable, states how damage was reduced or avoided. Examples: Dodged, Parried, Blocked, Resisted, Vulnerable, Immune, Ignored Armor.
- **Directive Reference:** Matched Directive rule, if the action came from Tactical Directives.
- **Failure Reason:** Reason an action failed, if applicable.
- **XP Outcome:** When XP feedback is shown, distinguish completed casts/actions from hit results. Executed attacks that miss through hit/evasion resolution can still earn XP; failed, cancelled, and ineffective actions earn none. See [Skills & Proficiencies](Skills-&-Proficiencies.md).
- **Pending Modifier / Reservation:** Show the one readied modifier and distinguish resource reservation, final spending, and release. Stun pauses the pending modifier; it is not a cancellation/refund event. On consumption, show normal attack XP and modifier ability XP as distinct budgets when XP detail is inspected. See [Combat Timing & Actions](Combat-Timing-&-Actions.md) and [Resources](Resources.md).

## Resolution Types

Every combat log entry should use one or more clear resolution types. This helps players distinguish guaranteed effects from rolled avoidance, mitigation, and critical strike outcomes.

- **Guaranteed Utility:** The event does not use a hit roll. Examples: Guaranteed Interrupt, Guaranteed Heal, Forced Taunt, Status Application from a guaranteed effect.
- **Guaranteed Hit:** An executed attack bypassed hit/Dodge, Parry, and Block through `guaranteed_hit`. Report normal crit/mitigation/absorb results separately; a guaranteed hit is not guaranteed unmitigated damage. An `unavoidable` attack bypasses only hit/Dodge and may still log Parried or Blocked. Resolution labels must match the explicit wording in [Ability Tags & Authoring](Ability-Tags-&-Authoring.md).
- **Rolled Avoidance:** The event used hit chance, dodge, parry, block, or crit rolls. Examples: Hit, Missed, Dodged, Parried, Blocked, Critted.
- **Mitigated:** Damage was reduced after landing. Examples: Blocked, Resisted, Vulnerable, Armor Reduced, Magic Resistance Reduced, Ignored Armor.
- **Periodic Tick:** A DoT, HoT, resource drain, or resource gain tick occurred.
- **Status Applied:** A status effect was applied.
- **Status Removed:** A status effect expired, was dispelled, was consumed, or broke.
- **Stealth Broken:** A Stealthed state was removed.
- **Auto-Attack Toggle:** Auto-Attack was enabled or disabled.
- **Failed:** The action did not occur. Reason must be included.

## Tags

Every combat log entry should have one or more type tags to make filtering easy.

Current tag list:

- `ability`
- `damage`
- `healing`
- `resource`
- `status`
- `periodic`
- `mitigation`
- `interrupt`
- `revive`
- `downed`
- `threat`
- `directive`
- `command`
- `movement`
- `auto_attack`
- `stealth`
- `high_frequency`

Entries may have multiple tags. Example: a Burn tick is `damage`, `status`, `periodic`, and `high_frequency`.

## Default Log-Worthy Events

Default log-worthy events include:

- Ability used / Ability failed
- [Manual command expired or cancelled](Combat-Timing-&-Actions.md#command-expiration), including the reason
- Auto-Attack enabled / disabled
- Auto-attack dealt / auto-attack suppressed, when relevant to debugging or player clarity
- Attack modifier readied, paused, consumed, or explicitly cancelled; reservation created, spent, or released. A cancelled unused modifier has no XP award or personal cooldown; its already-triggered GCD is not refunded.
- Damage dealt / Healing done
- Resource insufficient
- Status applied / removed / resisted / dispelled / broken
- Stealth broken
- Cast interrupted
- Unit downed / Revive completed
- Threat forced by taunt
- Pause command issued
- Directive action executed
- Periodic tick damage/healing, optionally filtered by default
- Shield absorb events
- Bleed or other armor-ignoring damage, when the player needs to understand why Armor did not reduce it

## Optional Filters, Disabled by Default

- GCD started/ended
- Auto-attack timer ticks
- Resource regeneration tick
- Minor threat value changes
- Periodic status tick damage, where not user-relevant
- Movement path updates
- Repeated Directive evaluation attempts

## Filtering and Views

Players should be able to filter log entries using checkboxes for each entry tag.

- Simple checkbox list, controller-friendly navigation.
- Grouped categories: Combat, Status, Resources, AI, Movement, Periodic, Mitigation, Stealth.
- Select all / deselect all options.
- Saveable filter presets.

Players should be able to create multiple combat log views.

- Multiple tabs and multiple detachable windows.
- Each tab/window can have its own filter set.
- Windows should be movable and separable where feasible.
- Players may maintain several logs at once, such as one for damage, one for Tactical Directives, and one for verbose debugging.

## Tactical Directive Explanation

When an ally acts because of Tactical Directives, the combat log must explain why. The [party intent display](Interface-Design.md#party-intent) uses the same rule and reason. Turning off that display preserves the log.

Example success:

```text
Ally A interrupted Enemy B. (Guaranteed Utility)
Directive Rule #3 matched: Enemy Casting.
```

Example failure:

```text
Ally C failed to cast Heal.
Reason: Insufficient Mana.
Directive Rule #2 matched: Ally Health < 40%.
```

## Healing Grace Feedback

Show a visible indicator for the [healer threat grace window](Threat-&-Targeting.md#healer-threat-grace), initially 1.5 seconds and tunable. Healing threat accrues normally; grace delays enemy target switches caused by healing without refreshing on further heals. Log relevant start/end events and delayed target switches so the outcome is inspectable.

## Periodic, Mitigation, Auto-Attack, and Stealth Examples

```text
Enemy B took 12 Bleed damage. (Periodic Tick; Physical; ignores Armor)
Ally A's Burn tick dealt 9 Fire damage. (Periodic Tick; Elemental; resisted 20%)
Ally C blocked Enemy D's attack. (Mitigated; Blocked; 40% damage reduction)
Ally E enabled Auto-Attack against Enemy F. (Auto-Attack Toggle)
Ally E broke Stealth with an auto-attack. (Stealth Broken; Auto-Attack)
Enemy G's shield absorbed 30 damage. (Mitigated; Shield; Physical)
```

These examples are not final text strings, but the log should be able to communicate these facts clearly.

## Telegraphs & Readability

All significant enemy actions and player abilities must communicate intent clearly. Readability trumps realism.

**Invariant rule:** No skill or other mechanic modifies telegraphs. Cartography, Intel, Lore, gear, statuses, and progression cannot improve, degrade, hide, or add information to a live telegraph. Each authored action must communicate its actual behavior consistently, independent of player knowledge.

- **AoE Indicators:** High-contrast shapes such as circles, cones, and rectangles.
- **Threat Colors:** Warning states and imminent states should be visually distinct.
- **Occlusion:** Important telegraphs should render clearly even when partially behind terrain.
- **Audio Support:** Telegraphs should include audio cues where helpful.
- **Modifier reconciliation:** Existing cast-time and AoE-radius modifiers require a design check against the invariant rule. A telegraph must remain truthful to the action; do not silently resolve that interaction by showing an inaccurate area or timing.
- **No Hidden Mechanics:** If an action can be reacted to, the player must be given a readable indication of it.
- **Floating Text Feedback (Resists vs Immunities):**
  - *Damage during combat:* Enemies of every rank lack damage-type immunity while fighting. If an attack hits a heavy resistance, floating text or the combat log should indicate **"Resisted"** (or show reduced damage numbers). If it hits a vulnerability, it indicates **"Vulnerable"**.
  - *Leashing/reset protection:* If an enemy is drawn beyond its allowed pursuit area, it disengages and becomes temporarily Untargetable/damage-immune while clearing threat, healing, and returning to spawn. Show **"Resetting"** and identify the reset state in the log; do not describe it as damage-type immunity such as "Immune: Fire." Protection ends when the reset completes. See [Threat & Targeting](Threat-&-Targeting.md).
  - *Status/CC:* If a status effect or crowd control ability fails due to a target's complete immunity (or Boss Threshold), floating text must appear above the target (e.g., "Immune: Stun", "Immune: Charm") to provide immediate visual confirmation.
- **Information Gathering:** The [Encyclopedia](Encyclopedia.md) is always accessible, but enemy fields and map markers follow [Cartography](Cartography.md)/[Hub Intel](Hub-Intel.md) progression. Recorded stats are general profiles, potentially archetype-based. Perception detects environmental features such as traps and false walls; enemy-stat inspection is removed. Detection feedback and target-frame disclosure remain to be designed in [Skills & Proficiencies](Skills-&-Proficiencies.md).

## Derived-Stat Tooltips

- **Transparency UI (Derived-Stat Tooltips):** The Character Sheet shows each mitigation/avoidance stat as its **raw input** number (Total Armor Rating, Dodge %, Magic Resist %, Crit %, Block %, Block Mitigation). Inspecting that number (hover on mouse; a Details/inspect button on controller, per the Controller-First platform priority) opens a **breakdown tooltip** showing the formula output, any block-added flat %, the running total, and the cap.
  - *Dodge sub-case:* the breakdown additionally lists the expected enemy hit chance against the boss — **in the Hub**, for each available mission (side-by-side expedition planning); **during a Mission**, for the current mission's boss only.
  - *Knowledge-gate review:* The existing boss-based preview above predates Cartography/Intel boss-information gates. Decide when that preview becomes available without concealing the character's own formula breakdown.
