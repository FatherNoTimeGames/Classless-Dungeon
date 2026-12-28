[Home](Home.md) > [Combat Overview](Combat-Overview.md) > [Status Stacking & Control](Status-Stacking-&-Control.md)

# Status Stacking & Control

These rules separate source ownership, stack count, duration refresh, and control behavior. [Status Effects Schema](Status-Effects-Schema.md) defines authoring fields; [Status Catalog](Status-Catalog.md) defines individual effects.

## Damage-over-Time Stacks

- **Per source:** Each source unit owns a separate stack group of each DoT on a target. Its damage scales from that source and its damage/threat attribution remains with that source. Multiple abilities applying the same DoT contribute to their source's group unless an authored effect defines a distinct status.
- **Add and refresh:** Reapplication adds stacks up to the group's cap and refreshes that group's duration. Other sources' groups are unchanged. The group shares one expiration; stacks do not acquire separate expiration timers.
- **Reapply at cap:** A successful reapplication refreshes that source's group duration without adding stacks, restarting the tick timer, or granting an extra tick. The applying ability's normal direct-damage resolution is unchanged.
- **Common baseline cap:** Each DoT has a stack cap, normally using the same baseline across DoTs. The number is not selected. Authored passives may raise a specific DoT's cap for their owner; exact bonuses and stacking rules remain open.
- **Independent tick timer:** Refreshing duration does not restart the group's tick timer. Repeated applications must not postpone its scheduled ticks.
- **Dynamic source scaling:** Each damage tick uses its source's current applicable stats and scaling modifiers. Buffs and debuffs affect already-active DoTs while they apply; applying or refreshing a DoT does not preserve an expired stat boost. HoTs also use dynamic source scaling, as described below.
- **Default scope:** This is the direction for DoTs such as Burn, Bleed, and Poison. Poison still needs its own authored definition. HoTs and non-damage periodic effects do not automatically inherit DoT stacking rules.

For example, if A has 3 Burn stacks and B has 2 on one enemy, another application by A adds to A's group and refreshes its duration. B's count, duration, scaling source, and tick schedule are unchanged. The example assumes A is below the cap; application quantities remain ability data.

## Healing-over-Time Scaling

Each HoT tick uses the healer's current applicable stats and scaling modifiers. Buffs and debuffs affect active HoTs while present and expire normally rather than being snapshotted into the effect. This settles HoT scaling; HoT stacking and multi-source refresh behavior still need authoring. Other periodic effect types retain their authored scaling rules or remain open where unspecified.

## Effects Owned by a Downed Source

DoTs and HoTs already applied to other targets continue when their source enters the downed state. Source downing alone does not clear them. Their normal durations, tick schedules, ownership, attribution, and dynamic source scaling remain in effect.

These effects generate no new threat for their source while that source is downed. After resurrection, subsequent ticks generate threat normally; no threat from the downed interval is accumulated or paid retroactively. Resurrection does not restore threat cleared on downing. See [Threat & Targeting](Threat-&-Targeting.md).

This rule concerns the source going down. Cleanup when the affected target goes down, persistent-curse exceptions, and aura-provider behavior are separate decisions in [Recovery & Injuries](Recovery-&-Injuries.md) and [Open Questions](Open-Questions.md). It does not select behavior for minions or other source-owned effect types.

## Stack-Consuming Abilities

Default to consuming matching DoT stacks **from any source**, supporting cross-compatible builds and team combinations. Each ability must name the affected DoT or category and specify whether it consumes all matching stacks or a limited count. A limited-count ability also needs a selection rule across source groups.

Damage scales from the **number of stacks consumed and the user's applicable stats**. It does not inherit the DoT's damage, scaling stats, or damage remaining. Exact coefficients and damage profiles are authored per ability. No stack-consuming ability is fully authored yet.

Tooltips can read "Consume all Burn stacks on the target" or "Consume up to X Poison stacks from any source." Source-restricted consumption is an explicitly authored exception.

## Crowd-Control Reapplication

Control effects use one active instance of a given control type on a target, rather than separate source-owned copies.

- **Stun:** Compare the incoming effective duration with the current stun's **remaining** duration. If it is equal or shorter, the new stun has no effect. If longer, it replaces the old stun and starts its own full effective duration. Do not add the durations. Existing immunity, duration-reduction, and CC-threshold rules still apply.
- **Fear:** A successful reapplication refreshes the effect and changes its source; the target now flees from the new source.
- **Charm:** Reapplication refreshes the single Charm effect. The target acts autonomously using default auto-attacks and its weapon's normal range. A wand user stays at wand range; a staff user moves into melee, even if otherwise a caster. Charm does not provide direct orders from the player or applying character. Movement can make it a positioning tool. Target selection and break conditions remain undesigned; increased melee exposure may make it easier to break, but no melee-specific break rule is selected.

## Interactions Between Control Types

Override relationships must be explicitly authored and intuitive. Stun is intended to override other control behavior; whether Frozen is an exception remains open. Frozen itself has no complete status definition yet. Do not infer a full universal priority order from these examples.

**Default override lifecycle:** Suppress the overridden control's behavior while its duration continues to elapse in simulation time. When the overriding effect ends, re-evaluate the remaining active controls: a suppressed effect resumes only if it still has duration remaining and is no longer overridden. An effect that expires while suppressed ends normally. For example, Fear with 5 seconds remaining overridden by a 2-second Stun resumes with 3 seconds remaining. Exceptions must be explicitly authored.

Reapplication and overrides do not bypass enemy immunities, CC meters, stagger, or recovery protection. See [Enemy Behavior](Enemy-Behavior.md).

## Mark Target Progression

The base Mark Target ability grants its applying character the documented 10% damage bonus against the target. The party-wide upgrade grants the same benefit to the party, including its applying character. Learning the upgrade preserves access to the personal version; each character supplies one chosen mark type. [Status Catalog](Status-Catalog.md) retains the base status definition.

**Overlap:** Marks retain their source and duration independently. A personal mark benefits its own source; a party mark benefits the party. Each attacker can receive one personal contribution and one party contribution, added together: at current values, 10% personal + 10% party = 20%. Additional marks of the same type do not add further damage bonuses. Thus one character can supply the party mark while another supplies a personal mark and benefits from both.

**Progression:** Keep Mark Target available early for prototype testing. In the final game, the personal ability belongs in mid progression and the party-wide upgrade in late progression of whichever skill ultimately owns it. The retained Level 2 Perception entry in [Ability List](Ability-List.md) is a prototype test placement. Exact skill assignment, thresholds, upgrade name, and Ability Point costs remain open, as do active-version switching and target-count limits.

## Remaining Decisions

Choose the shared stack-cap value, exact per-stack damage behavior, cap-increase rules, and limited stack-consumption ordering. DoT and HoT source scaling is dynamic; HoT stacking/refresh ownership and unspecified scaling policies for other periodic effects remain open. Complete Charm targeting/break conditions, cross-type control overrides, and any simultaneous-event ordering. Mark Target's base/upgrade roles, additive personal-plus-party benefits, and final mid/late progression are settled; exact authoring and version-switching details remain open as described above and in [Open Questions](Open-Questions.md).
