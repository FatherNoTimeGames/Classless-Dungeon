[Home](Home.md) > [Skill XP](Skill-XP.md)

# Skill XP

> **Review note:** Strong Strike uses the normal hand shares and awards its common GCD ability XP on modifier consumption, alongside normal auto-attack XP. Armor XP uses the role-neutral, weighted-coverage rule below; numerical awards and remaining action boundaries are open. Magic/utility routing also remains open. See [Open Questions](Open-Questions.md).

This page owns action eligibility, XP routing, auto-attack normalization, ability awards, Hand Share XP, and armor XP allocation. The entire Hand Share XP model remains a provisional baseline, open to discussion and tuning.

## Skill XP Per Action

Shared [character XP](Core-Stats-&-Progression.md#character-xp) does not award skill practice to other party members. A character who takes no qualifying actions gains no combat Skill XP.

Skill XP is awarded **per qualifying action**, rather than generated as an end-of-encounter reward. A qualifying weapon action produces an XP budget `X` that is distributed across the character's weapon/support skills according to their equipped hands. Auto-attack budgets are normalized by attack interval as described below; activated-ability awards are documented separately; numerical tuning remains open.

**Conservation rule:** For an action awarding `X` XP, all hand-skill allocations must total exactly `X`. Repeated shares feed the same skill; they do not create extra XP budgets. Speed normalization changes the auto-attack budget per attack so faster and slower weapons can have comparable total XP rates. Hand Share XP then distributes that budget without multiplying it.

The amount `X` and exactly which actions qualify remain tuning/authoring decisions. Qualifying weapon abilities train the equipped weapons, regardless of the skill through which the ability was discovered. Separate unlock metadata, equipment legality, and XP routing when authoring abilities.

### Qualifying Action XP — Confirmed Eligibility

Award XP for a successfully executed qualifying cast/action. Distinguish execution failure from the attack's hit result:

| Outcome | XP eligibility |
| --- | --- |
| Action fails to execute, such as invalid target, insufficient resources, or an execution-blocking range/legality failure | No XP. |
| Cast/action is cancelled or interrupted before successful completion | No XP. |
| Ineffective repetition, such as healing that restores no health or a utility action that achieves no useful effect | No XP. |
| Qualifying attack executes and hits | XP. |
| Qualifying auto-attack or ability executes but misses through evasion/hit-chance resolution | XP. |

An executed miss is practice and is not a failed cast for XP purposes. Do not require positive damage to grant attack XP, and do not interpret a `Missed` or `Dodged` result as an execution failure. Determine eligibility from the action lifecycle and effect category, not simply from the damage number. Exact useful-effect tests for buffs and utility remain authoring work, consistent with the rule that ineffective repetition earns nothing.

### Cross-Compatible Ability XP

The skill that reveals an ability and the equipment on which the ability works are separate concerns. A character may use an ability discovered through Axe while wielding a Sword if its authored legality permits it.

**Confirmed routing:** Qualifying weapon abilities train the equipped weapon skills rather than the ability's unlock skill. An Axe-origin ability used with a Sword trains the Sword configuration; it does not train Axe merely because Axe revealed the ability. The current hand-share baseline distributes that weapon-action XP across the equipped weapon/support recipients specified in Hand Share XP.

Unlock skill, equipment requirements, and XP category/routing are separate authored concerns. An item boosting Axe abilities still boosts an Axe ability performed with a Sword; its authored Axe affix identity remains, while the action trains the equipped weapons. Do not interpret a single Axe tag as all these roles. Spell and utility XP rules need their own routing; holding a Sword does not turn every spell into a weapon-training action. See [Abilities & Spells](Abilities-&-Spells.md).

Strong Strike now uses normal equipped-hand routing; its former weapon-only exception is retired. Its ability award and the consuming auto-attack award are separate budgets, described below. See [Abilities & Spells](Abilities-&-Spells.md) and [Ability List](Ability-List.md).

### Hand Share XP

**Confirmed pacing goal.** At comparable qualifying practice, two Swords and a two-handed Sword should advance Sword at similar rates. **Confirmed support goal.** At comparable sustained use, both 1-Handed and Dual Wield should reach mastery around the time 2-Handed does for a greatsword user. Compare ordinary attacks and activated weapon abilities together. Extra support skills come with the equipment and should not penalize specialization. Deliberately practicing different weapon families can spread that progress. Under the draft below, two Swords receive 12 Sword XP per 30 while a two-handed Sword receives 20. This misses the goal. The replacement weights and how to achieve support parity remain open. Check total Skill Point credit and permanent growth before accepting a solution.

**Status: PROVISIONAL BASELINE — open to discussion and tuning.** This applies to the entire hand-share system, including recipient selection, multiplicities, and allocation weights. The examples below are the current working baseline, not locked design. Any revised allocation must conserve the action's total XP budget.

| Equipment configuration | XP recipients and multiplicities | Allocation |
| --- | --- | --- |
| 1H Axe + 1H Sword | Axe ×1, Sword ×1, Dual Wield ×1, 1-Handed ×2 | Five shares: each share receives `X / 5`; 1-Handed receives `2X / 5` in total. |
| 2H Sword | Sword ×2, 2-Handed ×1 | Provisional three-share baseline: Sword receives `2X / 3`; 2-Handed receives `X / 3`. |
| Fist weapon + empty off-hand | Unarmed/Fists ×2, 1-Handed ×2, Fencer ×1 | Five shares: Unarmed/Fists `2X / 5`, 1-Handed `2X / 5`, Fencer `X / 5`. |
| Both hands empty | Unarmed/Fists ×2, 1-Handed ×2, Dual Wield ×1 | Five shares: Unarmed/Fists `2X / 5`, 1-Handed `2X / 5`, Dual Wield `X / 5`. |

For example, an Axe/Sword action awarding 30 XP gives Axe 6, Sword 6, Dual Wield 6, and 1-Handed 12. The total is 30 XP. A fist-weapon/empty-hand action gives Unarmed/Fists 12, 1-Handed 12, and Fencer 6; bare hands give the same first two allocations and Dual Wield 6.

**Provisional 2H allocation — open to discussion and tuning:** The current baseline honors both weapon-hand shares and divides by **three**, so a 30-XP action gives Sword **20 XP** and 2-Handed **10 XP**. The relative weapon/support weighting may change after discussion or playtesting. Any revised allocation must still preserve the 30-XP total. This corrects the earlier `XP / 2` shorthand without locking the 2:1 ratio.

For any specified configuration, calculate:

```text
xp_per_share = action_xp / total_share_weight
xp_for_skill = xp_per_share × that_skill_share_weight
```

The divisor is the total share weight, not the number of distinct skills. For dual-wielded weapons of the same type, both weapon shares accumulate into that one weapon skill; the total remains unchanged.

### Weapon Speed and Auto-Attack XP — Provisional Baseline

**Agreed direction:** Account for weapon speed in the auto-attack award formula rather than compensate with a different XP-cost curve for each weapon skill. Normalize the total auto-attack training budget before distributing it through Hand Share XP.

```text
auto_attack_xp = target_auto_attack_xp_per_second × effective_attack_interval_seconds
skill_xp = auto_attack_xp × skill_share_weight / total_share_weight
```

The target rate is an exported tuning value. As an illustrative example, a target of 10 XP/second gives a 0.8-second Dagger 8 XP per qualifying attack and a 2.4-second Greatsword 24 XP per qualifying attack. Under uninterrupted qualifying attacks, both generate 10 total XP/second before distribution. This is a formula baseline, not a locked numerical XP rate.

This replaces the earlier goal of identical auto-attack XP per action with comparable total auto-attack XP per combat time. Hand-share weights still intentionally affect how much each individual skill receives; equal total rates do not guarantee equal per-skill progression. Actual encounter rates can differ through movement, interruptions, and action eligibility.

**Confirmed interval choice:** Use the effective simulation interval after speed modifiers, not the authored base value and not how long the player happened to wait before attacking. A Sword changed from 1.4 seconds to 1.0 second by a speed buff uses 1.0 second in the XP formula. This keeps the theoretical total auto-attack XP rate neutral to haste. Waiting or pausing alone does not generate training credit. Snapshot the interval associated with the qualifying attack rather than retroactively changing a completed attack's award when a modifier changes.

Dual-wield attack cycles and off-hand strikes still need one explicit XP-event boundary. The normalization must not accidentally award two complete shared budgets for one combined action. See [Weapon Data Model](Weapon-Data-Model.md).

### Activated Ability XP — Agreed Provisional Structure

Use a common GCD-only award, a bounded cooldown bonus, and explicitly tuned exceptions for rare unusual abilities. This structure is agreed as a provisional baseline; numerical awards, bonus shape, and the cap remain tuning work.

```text
ability_xp = gcd_only_xp × bounded_cooldown_bonus
```

The bonus is 1 for an ordinary GCD-only ability. Abilities with their own cooldown may receive a larger award, but the bonus is bounded rather than increasing without limit for every second of cooldown. Rare exceptions use explicit authored values instead of hidden special cases or separate weapon-skill XP-cost curves.

**GCD participation:** Most, ideally all, activated combat abilities respect the GCD, including those with personal cooldowns. Explicit off-GCD exceptions should be few and far between. Auto-attacks retain their independent timer. Review existing interrupt, counter-attack, and movement exceptions explicitly rather than silently removing them.

**Confirmed ordinary timer semantics:** The shared GCD and an ordinary ability's personal cooldown run concurrently; do not add the GCD duration to the personal cooldown. With a 1-second GCD and a 2-second personal cooldown, the same ability is reusable after 2 seconds, while a different ready ability can be used after the GCD ends. Both timers must permit an action, alongside the normal combat-legality checks. Personal cooldowns remain specific to their abilities. Pending attack modifiers are an explicit staged exception: GCD on readiness, personal cooldown on consumption, no second GCD. Their XP timing is defined below. The bounded XP bonus does not require sequential timers for ordinary abilities. See [Combat Timing & Actions](Combat-Timing-&-Actions.md).

**Mission pacing direction:** Prefer short cooldowns suitable for mission-based play, generally no longer than roughly 1 minute. This is a tuning guideline, not an established hard cap. Existing multi-minute estimates, including forced stealth's 3–5 minutes, need review against this direction; no replacement duration has been chosen.

**Rotation consideration:** A character can rotate several personally cooled abilities while respecting the common GCD. A bounded bonus limits the extra training reward from that rotation; it does not mathematically equalize every rotation's total XP rate. Whether that additional reward is desirable is a balance question, not evidence that each skill needs a different XP curve.

Bonus shape/cap, base-versus-effective personal cooldown selection, cast/channel duration, charges/resets, one-award-per-activation boundaries, and interaction with auto-attack XP remain open. Waiting longer than an ability's configured recovery does not increase its award. The confirmed action eligibility rules above apply regardless of the final formula.

### Consumed Attack Modifier XP — Strong Strike Resolution

Readying a pending modifier does not yet grant XP. Once an eligible modified attack executes, credit **two distinct, conserved budgets once each**:

- The attack's normal award, such as effective-interval-normalized auto-attack XP.
- The consumed modifier's activated-ability award. Strong Strike has only the GCD, so this is the common `gcd_only_xp` award with no personal-cooldown bonus. A future modifier with an authored personal cooldown uses the bounded-cooldown rule when its award is defined.

Both qualifying weapon budgets use the normal hand shares for the executed action's equipment. There is no special Strong Strike XP multiplier and no weapon-only routing exception. Awarding a separate activated action is not duplicating the auto-attack award; never award either budget twice or pay an extra activation award when readiness occurred.

**Illustration only:** If an auto-attack awards 6 XP and the common GCD award is 9 XP, a Strong Strike consumed by a 2H Sword auto-attack awards 15 in total: Sword 10 and 2-Handed 5. The attack contributes Sword 4 / 2-Handed 2; the modifier contributes Sword 6 / 2-Handed 3. These are examples, not selected tuning values.

Unused, overwritten/repeated without consumption, or explicitly cancelled modifiers earn no modifier XP. Stun pauses the pending state and does not itself consume it or grant XP. Execution is the swing/projectile release boundary, not later damage arrival; an executed attack remains eligible under the existing miss/mitigation rules. If execution is blocked by target/range/resource legality, neither an unexecuted attack nor its unconsumed modifier earns XP. [Combat Timing & Actions](Combat-Timing-&-Actions.md) owns the one-pending, reservation, and delayed personal-cooldown lifecycle.

This resolves Strong Strike's budgets; multi-hit/periodic/triggered actions and the exact normalized armor award for a combined attack/modifier consumption still need explicit boundaries. Do not infer duplicate full armor awards from the two weapon budgets.

## Armor Skill XP

**Agreed rule:** A character's qualifying combat actions generate a small, role-neutral armor XP budget, divided among the armor types they have equipped. Tanks, damage dealers, healers, and other support characters use the same rule; no particular action category favors Heavy, Medium, or Light armor.

Use `A` for the armor XP budget, distinct from the weapon/support budget `X`. Dividing armor XP does not change the Hand Share XP recipients or multiply either budget. The size of `A` and its rate relative to other skill XP remain tuning work.

### Equipped Coverage Shares

| Armor slot | XP shares |
| --- | --- |
| Chest | 2 |
| Legs | 2 |
| Head | 1 |
| Hands | 1 |
| Boots | 1 |

With all five slots equipped, there are **7 shares**. Add the shares belonging to each armor type and distribute that action's armor budget proportionally. Four Heavy pieces with a Light helmet receive **6A / 7 Heavy XP** and **A / 7 Light XP**; all allocations total `A`. A full suit of one type receives the whole armor budget, rather than a separate full award for every piece. Empty-slot handling and capped-skill redistribution still require explicit rules.

### Eligibility and Action Normalization

- Reuse the qualifying-action eligibility above: successful execution is required; failed/cancelled actions and ineffective repetition earn nothing. Executed attacks that miss through hit/evasion resolution still qualify.
- Reuse auto-attack normalization by the effective attack interval after speed modifiers. Faster weapons should not produce more armor training merely by attacking more often; waiting alone earns nothing.
- Reuse the common GCD-only ability award, bounded cooldown bonus, and explicitly tuned exceptions as the normalization principles for activated actions. Armor award sizes remain tunable.
- Define multi-hit, periodic, triggered, and overlapping action boundaries consistently with the action rules above; extra hits or ticks must not accidentally create duplicate full budgets.
- **No type-specific XP bonuses.** Casting, dealing damage, dodging, taking hits, or holding threat do not favor one armor type's training rate.
- **No additional defensive-practice award.** Receiving a hit, dodging an incoming attack, or holding highest threat does not independently award extra armor XP.

Exact useful-effect tests for support/utility actions and the combined rate from auto-attacks plus activated abilities remain authoring/tuning work. Armor mastery benefits use the same coverage weights but remain distinct from XP awards; see [Armor Data Model](Armor-Data-Model.md).

## Progression and Feedback

- **Capped skills:** The existing rule that capped skills drop out and redistribute their share is retained in principle. Its exact interaction with weighted shares and all-capped configurations needs definition under the per-action model.
- **Permanent growth:** Qualifying earned skill levels grant XP-cost-weighted training contributions through their canonical Growth Splits; see [Core Stats & Progression](Core-Stats-&-Progression.md). The former 1.5x 2-Handed growth bonus is removed. It was not included in the share calculations above: a 30-XP 2H Sword action remains Sword 20 / 2-Handed 10. Do not apply shares again to permanent growth after allocating skill XP.
- **No manual XP exclusion toggle:** Manual XP-exclusion controls are not supported. Eligibility and equipment determine the recipients; capped-skill exceptions are explicit.
- **Transparency:** Each awarded action should be inspectable by total XP and recipient allocation. An encounter summary can aggregate those awards; it does not create a second XP budget.
- **Retired encounter gate:** The old encounter-wide 15% output / three-use contribution threshold and end-of-encounter forfeiture rules are superseded by the per-action model. Any future anti-farming or meaningful-action restrictions need explicit authoring rather than silently restoring that encounter gate.

## Remaining Allocation Work

- Verify a level 1 character using each [starting function](Abilities-&-Spells.md#discovery--default-spells) can reach the first purchase pair without buying an ability. Include a shield user without Bulwark Slam, a caster holding a Focus who never auto-attacks, and utility skills with field actions. Focus eligibility and exact rates remain open.

- Tune the small armor budget and define empty-slot handling, useful-effect tests, combined action rates, and capped-skill behavior. The role-neutral rule, 2/2/1/1/1 XP weights, and exclusion of type-specific/defensive bonuses are agreed. Mastery uses matching coverage weights; numerical strength and partial-suit handling remain separate work; see E05/E14 in [Open Questions](Open-Questions.md).
- Implement the agreed role-separated tag/Inspector authoring approach; exact schema names, requirements syntax, and validation remain to be specified.
- Specify Shield/Focus and other hand configurations not covered by the confirmed examples.
- Define XP events and allocation for Magic and Utility skills, including their relationship to other action budgets.
- Define one XP-bearing action for dual strikes, multi-hit attacks, periodic ticks, and triggered counter-attacks to prevent accidental duplicate awards. Completed attacks that miss through hit/evasion resolution still qualify for XP.
- Define rounding/remainders and maximum-level redistribution while preserving the intended action budget.
- Compare XP per unit of combat time as well as XP per action; equal awards per action do not by themselves normalize different attack speeds.

## Related Pages

[Skills & Proficiencies](Skills-&-Proficiencies.md), [Ability Tags & Authoring](Ability-Tags-&-Authoring.md), [Combat Timing & Actions](Combat-Timing-&-Actions.md), [Tuning & Validation](Tuning-&-Validation.md)
