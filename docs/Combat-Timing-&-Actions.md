[Home](Home.md) > [Combat Timing & Actions](Combat-Timing-&-Actions.md)

# Combat Timing & Actions

This page owns action timing, cast legality, positioning, and pause-command behavior.

## Global Cooldown

The GCD prevents ability spam while enabling fluid combos. It is a soft cooldown applied per-unit after most **activated** actions.

- **Scope:** The GCD governs abilities, consumables, and activated items. It does **not** govern auto-attacks, which run on an independent per-weapon auto-attack timer (see [Weapon Data Model](Weapon-Data-Model.md)). The two systems are orthogonal: a unit can auto-attack on its weapon timer while simultaneously being on GCD for abilities.
- **Base Duration:** Current baseline 1.2 seconds, tunable. A rounded **1.0-second** replacement is proposed for discussion; it is not yet adopted. Preserve the distinction between GCD duration and an ability's personal cooldown.
- **Exceptions:** Movement, dodges, interrupts, auto-attacks, auto-attack toggles, and abilities tagged `No GCD` do not trigger the GCD.
- **Visibility:** The UI must clearly show remaining GCD for the selected unit and party frames where useful.
- **Pause Interaction:** Pause commands do not bypass the GCD. If a commanded action is legally usable outside the GCD, it may execute immediately. Otherwise, it waits until the unit can legally perform it.
- **Personal Cooldowns:** Most, ideally all, activated combat abilities respect the GCD even when they have their own cooldown. Off-GCD exceptions should be rare and explicitly authored.
- **Concurrent Personal Cooldowns — Confirmed:** The shared GCD and an ability's personal cooldown run concurrently. Do not add their durations. The ability must be clear of both timers before reuse; a different ready ability may be used once the GCD ends. With a 1-second GCD and a 2-second personal cooldown, the original ability is reusable after 2 seconds, not 3. Personal cooldowns remain specific to their abilities; ordinary combat-legality checks still apply.
- **Queued-modifier exception:** A readied attack modifier starts the GCD when accepted, but its personal cooldown, if any, starts when the modified attack executes. It does not trigger a second GCD on consumption. This explicit two-stage lifecycle is defined below; it does not change ordinary abilities' concurrent-timer rule.

## Pending Attack Modifiers

Each character can have **one pending attack modifier**. It readies an effect for a future eligible attack, not a queue of modifiers for several future attacks. Multiple modifier abilities cannot stack on one attack. An ability must specify what consumes it; Strong Strike modifies the next auto-attack that actually executes.

| Event | Pending state and resource | Timing | Skill XP |
| --- | --- | --- | --- |
| Modifier successfully readied | Store one pending modifier; reserve its Stamina cost. | Start its normal GCD. No personal cooldown yet. | No award yet. |
| Stun prevents attacking | Retain the modifier and reservation; wait until the character can attack again. | No consumption and no personal cooldown start. | No award. |
| Eligible modified attack executes | Apply the single modifier, spend its reservation, and clear the pending slot. | Start its personal cooldown if authored; no second GCD. | Award the attack's normal XP and the consumed modifier's ability XP once each. |
| Modifier explicitly cancelled before execution | Clear the slot and release its reservation. | No personal cooldown; do not refund the already-triggered GCD. | No award for the cancelled modifier. |

**Execution boundary:** Spend and consume when the eligible attack actually executes, such as committing a swing or firing a projectile, not when damage later arrives. The attack still must pass its normal execution-legality checks. A later miss, Parry, Block, mitigation, or absorb does not reverse a completed execution; hit guarantees retain their separate resolution rules.

**No stored stacks:** Repeating an activation must not create additional pending modifiers, bank future attack modifiers, or generate repeat XP. A second selection needs a defined reject/cancel/replace interaction; the exact UI behavior is still open. No second pending slot or automatic FIFO is permitted.

**Stuns pause readiness:** Being unable to attack does not by itself cancel the modifier. Explicit cancellation releases the reservation; which other events cancel it, such as death, mission transitions, or incompatible equipment changes, still needs authoring. Resource drains, capacity/cost changes, and save/load handling also need explicit rules; they must preserve the one-pending invariant and consistent reservation accounting.

This pending modifier is separate from the pause-command queue below. The existing pause-command limit is unchanged; commands cannot create extra pending modifiers. [Resources](Resources.md) owns reservation accounting, [Skill XP](Skill-XP.md) owns the two distinct XP awards, and [Ability Tags & Authoring](Ability-Tags-&-Authoring.md) owns authoring metadata.

## Cast Bars & Casting States

Cast bars are part of the core combat simulation because they define timing, interrupts, and action locks.

- **Visible Cast Times:** Major spells, heals, channels, and other timed abilities display cast bars.
- **Full Cast Interruptibility:** A cast is interruptible for its full duration unless the cast or caster has an explicit uninterruptible property.
- [Interrupt Directives](Tactical-Directives.md#directive-types) follow the same full-duration interruptibility rule.
- **Cast locks — confirmed:** A timed spell prevents movement and auto-attacks by default. An ability may explicitly permit either. An interrupted or cancelled cast releases these locks immediately; a qualifying manual order or higher-priority Interrupt can still cancel a cancellable cast.
- **Cast resource and timing rules — confirmed:** Reserve Mana at the start of a timed spell, spend on successful execution, and release the unspent reservation on interruption or cancellation. Start the standard GCD when casting begins; interruption does not refund or restart it. See [Resources](Resources.md#timed-spell-reservations). Award no skill XP for an interrupted, undelivered cast.
- **Open:** Exact auto-attack timer behavior during a cast lock, personal cooldown timing for future timed abilities, and channel-specific delivery/cost rules. A cast lock does not create additional stored attacks.
- **Failure Feedback:** Failed casts must clearly state why they failed: interrupted, out of range, insufficient resource, on cooldown, disabled by status, etc.

## Positioning & Facing

Positioning matters, but it should not become a universal global damage tax.

- **Melee vs Ranged:** Range matters for attacks, spells, and abilities.
- **Line of Sight:** Ranged attacks and spells require line of sight unless an ability says otherwise.
- **Facing Queries:** The combat system provides facing and position queries for skills that care about them.
- **No Global Positional Bonuses:** There are no automatic global flanking, rear, blind spot, or height bonuses.
- **Skill-Granted Positional Effects:** Positional bonuses exist only when granted by skills, passives, equipment, or status effects.
- **Height Bonus Deferred:** Height-based modifiers are not part of the core MVP and may be revisited later.

Example future behavior:

> A skill may say, "Deal bonus damage when attacking from behind." That is a skill-specific positional rule, not a global combat rule.

## Auto-pause

**Confirmed.** In both the management version and the direct-control game, let players choose Ignore, Notify or Pause per event. Ignore leaves ordinary combat feedback intact. Notify signals the event without stopping play. Pause stops play and identifies the cause. In combat, apply the normal [pause command rules](#pause-commands). Settings are separate from character Directive slots.

**Confirmed trigger.** [Command expiration](#command-expiration) has auto-pause disabled by default. The combat log records the reason regardless of alert settings.

**Candidate triggers.** A character goes down, an unexpected enemy joins, a boss encounter begins, a pull fails, a resource becomes critical, an ability becomes available for purchase or the route requires a meaningful choice. Exact triggers, defaults and release scope per trigger remain open.

**Proposed test.** Pause when the healer crosses a low-Mana threshold. On resume, suppress another alert for the same condition until Mana has recovered and drops again. If events coincide, show their causes together and pause once.

## Quick party orders

**Proposed for direct play.** Give the player quick access to formation orders during live play and tactical pause. One input coordinates several companions while the player retains control of their character. See the [full-game design goal](Design-Principles.md).

- **Spread Out** asks companions to increase separation while respecting reachable space.
- **Assume Formation** asks companions to return to their assigned positions in the current formation.

**Proposed test.** Give each party member a delayed blast that also damages nearby allies. The player chooses when to separate and regroup. Companions choose paths and destinations under normal movement constraints. Check whether the player can keep performing their role while coordinating the party.

**Open.** Decide how long spacing orders last, how they interact with individual orders, and which hazards companions handle independently. These candidates leave the existing pause queue and persistent Party Tactics unchanged pending review.

## Pause Commands

Pause is a tactical tool for issuing immediate corrections. It is not a free-cast cheat and it does not bypass core combat legality.

[Tactical pause](Interface-Design.md#expedition-hud) opens the Command Menu automatically. **Confirmed.** Start pauses or resumes immediately from any Command Menu depth. B backs out one step while remaining paused. A confirms a selection and queues an order once all required choices are confirmed. Resuming discards only the unfinished order and preserves confirmed queues for every party member. This lets players respond quickly without retracing menu steps.

### Command Flow

1. Pause the game.
2. Command Menu appears.
3. Select the recipient of the order from a scroll list. Choosing a recipient only determines who receives the order. See the [controller and camera rules](Interface-Design.md#expedition-hud).
4. Select a command from a simple scroll list.
5. Choose target, point, item, or ability if required.
6. Confirm the completed command to queue it.
7. Continue issuing commands or press Start to resume.

**Test.** Confirm a heal on the tank. Begin a Move To order and press Start while choosing a destination. Verify the heal stays queued for normal execution and the unfinished move is discarded. Repeat using B to revise the destination while paused.

### Available Commands

- **Move To:** Move to a point, ally, or enemy position.
- **Attack Target:** Attack the selected target. This enables Auto-Attack against that target and covers immediate focus needs during pause. Issuing this command while Stealthed breaks Stealth unless the command or ability is explicitly tagged `stealth_safe`.
- **Cast Ability:** Use a specific ability on self, target, or point as appropriate.
- **Use Item:** Use a consumable or usable item. Items are drawn from the shared party inventory (see [Classless Characters](Classless-Characters.md)).
- **Hold Position:** Do not move. Other behavior may continue according to Directives unless further ordered.
- **Retreat:** Automatically move a tunable long distance away from enemies using valid navigation.
- **Stop / Cancel Order:** Clear queued pause commands and return the unit to normal [Tactical Directives](Tactical-Directives.md) behavior.

### Command Rules

- **Confirmed.** A manual command at the front of the queue interrupts a cancellable autonomous action as soon as the order can begin, including immediately on resume. This lets the player move a healer out of danger even near the end of a cast. Discard the unfinished cast without delivering its pending effect. Previously delivered effects stand. Editing the queue while paused does not advance combat or interrupt anything.
- Respect [uncancellable actions](#cast-bars--casting-states). The manual order takes precedence over further autonomous choices.
- **Confirmed.** Accept orders on cooldown and orders with insufficient resources after a [resource warning](Interface-Design.md#tactical-pause-queue). Reject orders missing required equipment. While the first order waits, allow an ongoing autonomous action to continue. Start no new autonomous action. If the current action finishes first, wait for the order to become executable.
- **Confirmed.** Reposition to reach an out-of-range target. Movement into range counts as beginning the order. Cancel an order whose target becomes invalid, including a dead target unless the ability permits it. Evaluate the next queued order before returning to Directives.
- Resolve stalled orders using [command expiration](#command-expiration).
- **Test.** Queue a stronger heal with two seconds of cooldown left. With one second remaining on the current heal, let it finish and wait one second. With three seconds remaining, interrupt it when the stronger heal becomes usable. Hold other requirements constant.
- **Test.** Pause with 0.1 seconds left on an autonomous heal. Confirm a valid Move To and resume. Expect immediate movement and no heal. Repeat after removing the order before resuming. The heal should continue.
- Commands still obey GCD, cast locks, resources, range, status locks, cooldowns, and ability availability.
- Each unit can queue a maximum of **3 pause commands** for now.
- A queue limit of **1 per unit** should be prototyped later to compare feel.
- When the queue empties through completion, cancellation or expiry, the character resumes their active Directive set. Full-game direct control remains deferred.
- Focus-like targeting during pause is handled by **Attack Target**.
- Persistent focus logic belongs in Tactical Directives.
- Mark-type effects, including source-specific bonus damage against a marked target, are specified in [Ability List](Ability-List.md) and [Status Catalog](Status-Catalog.md).

### Command Expiration

**Confirmed.** Use the reason an order is waiting to determine when it expires. This keeps a stalled order from indefinitely blocking the character’s next decision.

| Waiting reason | Behavior |
| --- | --- |
| Cooldown | Wait until ready. |
| Insufficient resources | Expire after a tunable wait, provisionally five seconds of simulation time. |
| Out of range | Continue while making progress toward a valid position. |
| Unreachable destination | Cancel when pathfinding fails. |
| Invalid target | Cancel immediately. |
| Temporary incapacitation | Wait for recovery. |

Record the reason in the [combat log](Combat-Feedback.md#default-log-worthy-events). Handle the optional [auto-pause](#auto-pause) once per expiration. Advance to the next queued order or resume Tactical Directives when the queue is empty.

**Test.** Queue a heal with insufficient Mana followed by a valid movement order. Verify pause time never consumes the wait. At expiration, check the logged reason and the movement order. Repeat with auto-pause enabled and verify that play pauses once.

## Enemy Abilities, Telegraphs, and Positioning

- Enemies use the same ability framework, cast bars, and telegraph rules as players.
- Enemy casts are interruptible for their full duration unless explicitly authored uninterruptible.
- **No global positional bonuses for enemies.** Symmetric with the player rule: no automatic flank/rear/height bonuses. Positional damage exists only as an explicitly authored enemy ability (e.g., an assassin's backstab), telegraphed like any other.
