[Home](Home.md) > [Threat & Targeting](Threat-&-Targeting.md)

# Threat & Targeting

This page owns threat generation, target selection, Sticky Aggro, healing grace, and leashing.

## Tank priorities

**Confirmed direction.** Give tanks time to manage enemy attention. Build routine protection into passive defenses and actions a tank already uses to manage threat or control enemies. Avoid defensive buffs that players or companion Directives must refresh on cooldown. Preserve distinct emergency buttons for dangerous moments.

**Balance hypothesis.** Pursuing all three [raised defensive caps](Abilities-&-Spells.md#defensive-masteries) should make sustained threat harder to maintain as equipment and Ability Points go toward survival. Test the opportunity cost before considering any extra rules. Compare a specialist and a tank pursuing all three at the same gear quality and point budget against the same party damage. Track target losses after forced targeting ends on a boss and across a pack. Include counterattack damage from [Parry Mastery](Ability-List.md) and lower healing threat when the tank takes less damage.

**Provisional.** Consider at most one dedicated emergency defense per relevant skill tree. Some trees may have none. Review the combined options available to a classless character before setting a limit. [Fortify](Ability-List.md#5-heavy-armor-armor) is a candidate. Exact distribution, stacking and cooldowns remain open.

## Early threat access

**Confirmed.** Only Shield level 2 reveals basic Taunt for purchase alongside [Reinforced Bulwark](Ability-List.md#4-shield-support). Once purchased, Taunt remains usable without a shield. This lets a character retain threat recovery when changing equipment. Other skills can offer distinct threat abilities, including supplementary options in support skills. This preserves Shield’s identity while allowing other tank builds to control enemies without unlocking the same ability through multiple paths. Discovery does not determine equipment requirements after purchase.

**Basic Taunt — confirmed behavior.** Single-target, instant, normal GCD. Use 10 Stamina and an 8-second personal cooldown as provisional tuning values, with the first-playable range proposed at 10 m. On successful execution, set the taunter’s threat on the affected enemy to the current highest threat +1 and immediately switch that enemy’s target to the taunter, bypassing Sticky Aggro for this switch.

**Forced-target duration — confirmed tunable.** Give basic Taunt a per-enemy timed debuff that references the taunter. Its authored duration defaults to 0 seconds: the immediate switch and threat adjustment still occur, but there is no persistent forced-target state or active debuff icon. Positive duration keeps that enemy targeting the taunter while valid, with normal threat accumulation continuing. Show the duration in the status UI when active. At expiration, resume normal target selection and Sticky Aggro using the accumulated threat. Never force unrelated enemies to switch. Duration is configurable without code changes. Rules for overlapping taunts, immunities and invalid taunt sources remain open where relevant.

**Validation.** When a healer has 100 threat and the tank has 50, Taunt sets the tank to 101 and the enemy switches immediately. With the default zero duration, ordinary threat rules apply at the next evaluation. Repeat with positive duration and higher healer threat during the window; verify the lock expires and new accumulated threat is still present. Test a shieldless taunter and a separate enemy that was not targeted.

**Working direction.** Offer at least one early purchasable way to draw or hold threat in every weapon skill, including ranged weapons. Consider selected magic schools where appropriate. This lets evasive, magical and hybrid tanks develop without mandatory Shield training. An increase to threat generation alone may fail to recover an enemy already attacking the healer.

**Tutorial direction.** Follow the [opening difficulty ramp](Dungeon-&-Mission-Design.md#opening-difficulty). Plan for many early tanks to have access to a Shield-taught Taunt. Recommend it without forcing the purchase. Design weapon options to complement that recovery tool when present and remain useful without it. Check both a shield wielder who declines it and a tank who never trains Shield. Test swapping the shield out after purchase and confirm the Taunt Directive stays eligible when its other conditions are met.

**Open.** For alternative abilities, define which options recover a target immediately, how much behavior can be shared, and which [purchase pair](Abilities-&-Spells.md#threshold-choice-structure) contains each option. Test the [tutorial](Classless-Characters.md#opening-party-progression) with a fresh tank and an experienced hire. Verify point affordability, skill eligibility and how a preset behaves if the player declines the recommendation.

## Threat & Aggro

Threat is the combat system's targeting pressure layer. It is exposed to [Tactical Directives](Tactical-Directives.md) and enemy behavior.

- **Threat Tables:** Each enemy maintains a threat table of valid hostile units.
- **Baseline Threat Generation:** 1 point of damage dealt generates 1 point of threat on the target hit. 1 point of **effective** healing generates **1.5 points of threat**, split evenly across all enemies currently in combat. Overhealing generates no threat. This makes healers naturally attractive targets in single-target fights (the tank must work to hold aggro) while remaining manageable in multi-target packs.
- **Threat Generation (Other):** Taunts and explicit effects generate or modify threat. Tank-oriented abilities may carry threat multipliers or flat threat additions; these belong to ability design ([Abilities & Spells](Abilities-&-Spells.md)).
- **Default Targeting:** By default, an enemy targets the highest valid threat unless overridden by statuses, abilities, or behavior effects.
- **Downed Characters:** Downing clears that character's accumulated threat from enemy tables and makes them an invalid enemy target. Enemies retarget among the remaining valid active targets. A downed character takes no further damage while downed. Resurrection does not restore cleared threat. Their already-applied DoTs/HoTs continue on other targets but generate no new threat while the source is downed. Subsequent ticks after resurrection generate threat normally, without banking threat from the downed interval. See [Recovery & Injuries](Recovery-&-Injuries.md) and [Status Stacking & Control](Status-Stacking-&-Control.md).
- **Taunt Effects:** Taunt effects can force target, add threat, or set threat to a defined value.
- **Threat Reduction:** Threat reduction, threat transfer, and threat decay are possible through abilities, gear, or status effects where explicitly defined.
- **Inspectable Values:** Threat values must be inspectable in debug and usable by Directive conditions.
- **No Class Assumptions:** Threat behavior emerges from builds, abilities, gear, and Directives—not from class labels.
- **Stealth and Threat:** Combat-forced Stealth does not clear threat. A Stealthed unit remains in threat tables but is not a valid target while Stealthed. Non-combat regular stealth does not alter threat.

### Healer Threat Grace

Use a tunable healer threat grace period, with a visible UI indicator. Start at **1.5 seconds** and allow zero for comparison.

**Confirmed behavior:** Delay enemy target switches caused by healing. Healing threat accumulates normally during the window: 1.5 threat per point of effective healing, split across engaged enemies, with no threat from overhealing. Grace does not defer threat generation, erase threat, or grant damage immunity.

**Confirmed trigger and refresh.** Each enemy starts its timer when healing-generated threat would otherwise cause an ordinary target switch under Sticky Aggro. Continue accumulating threat normally. Further healing does not refresh the active timer. At expiration, reevaluate accumulated threat under normal targeting rules without restarting the grace window for the same pending switch. Taunt and explicit targeting effects can bypass grace. Grace only delays healing-caused switches; other targeting legality and threat rules remain in force.

**Validation.** With a tank at 100 threat and a healer outside melee range at 120, a 10-point effective heal adds 15 threat and crosses the 30% switch threshold. Start the 1.5-second timer. A further heal after 0.5 seconds adds threat without extending the timer. Compare the outcome at 1.5 seconds with a trial in which the tank recovers threat in time, and a zero-duration trial. Test independent enemy tables and a Taunt during the timer.

The UI and combat log should identify the grace window and healing-caused target switches that it delays. See [Combat Feedback](Combat-Feedback.md) and [Enemy Overview](Enemy-Overview.md).

## Threat & Aggro (Enemy Side)

Players generate Threat per [Combat Overview](Combat-Overview.md). This section defines how enemies read it.

- **No decay:** Threat does not decay during combat. It clears on leash or death.
- **Sticky Aggro (locked):** An enemy does not switch targets unless a new target exceeds the current target's Threat by **10% (melee range)** or **30% (outside melee range)**. This prevents ping-pong targeting and makes positioning meaningful.
- **Taunt override:** A successful basic [Taunt](#early-threat-access) bypasses Sticky Aggro for its immediate switch. Authored forced-target duration defaults to zero. Other abilities may define different explicit threat effects.
- **Stealth interaction:** A Stealthed unit remains in the table but is not a valid target (see [Stealth](Stealth.md)). The enemy retargets to the next valid highest Threat and moves toward last known positions. Threat is not cleared.
- **Forced Target:** Enemy abilities or statuses may apply `Forced Target`, overriding the table per [Status Effects Schema](Status-Effects-Schema.md).
- **Multi-enemy:** Each enemy resolves its own table independently. Packs do not share aggro.

### Healing Grace Interaction

Follow [Healer Threat Grace](#healer-threat-grace) for the confirmed trigger, non-refreshing timer and expiry. Grace does not erase threat or cause ordinary threat to decay.

### Leashing

**Trigger:** When a party character draws an enemy outside its allowed pursuit area, that enemy disengages and resets. This is a pursuit-boundary check, not simply a fixed distance between the character and the enemy.

**Shared non-boss rule:** Non-boss enemies use the same leash-distance rule and shared distance setting regardless of enemy type, including elites. Do not author different chase radii by archetype or enemy type. The numerical shared distance and exact distance/reference-boundary implementation remain open.

**Boss direction:** Boss leashing is intended to use the boss arena's boundary instead of a different distance chosen by enemy type. Exact arena-exit/reset conditions remain to be specified; this direction does not select when one party member versus the whole party leaving should reset a boss.

During the reset:

1. The enemy stops fighting and becomes **Untargetable and temporarily immune to damage**.
2. Its Threat table clears.
3. Its Health regenerates to full rapidly while it returns to its spawn point.
4. Once the reset is complete, the temporary protection ends and the enemy resumes idle behavior.

**Example:** A party character lures an enemy beyond its allowed pursuit area. The enemy stops chasing, becomes protected from damage, clears its threat, heals, and returns to spawn. This is leashing/reset protection, not resistance or immunity to a particular damage type. Moving away while remaining inside the allowed pursuit area does not by itself satisfy this boundary trigger.

**Damage-immunity exception:** Enemies of every rank follow the no-damage-type-immunity rule while fighting. Temporary immunity during leashing protects a disengaged enemy while it resets; it is not a combat resistance, a boss-phase mechanic, or a permanently immune enemy type. The protection covers incoming damage while the reset is active, including already-running damage ticks. This does not define status removal or other reset cleanup; those details remain to be authored.

Show the enemy as **Resetting**, rather than presenting this protection as "Immune: Fire" or another damage-type immunity. Attack guarantees do not override the reset's target legality or damage protection. See [Combat Feedback](Combat-Feedback.md) and [Combat Resolution](Combat-Resolution.md).

Leashing prevents exploit-pulling and keeps zone pacing intact.
