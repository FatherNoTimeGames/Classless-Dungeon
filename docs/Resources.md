[Home](Home.md) > [Resources](Resources.md)

# Resources

This page details the dual-resource system used to fuel abilities in **Classless Dungeon**. Core combat simulation rules for resource checks live in [Combat Overview](Combat-Overview.md).

## Dual Resource System

The resource framework is extensible. Stamina and Mana are the initial types; additional types can be supported later. Hybrid abilities may later use both resources, with costs authored per ability.

### Resource Checks

- Ordinary movement costs no Stamina.
- Abilities declare each required resource type and cost.
- Insufficient spendable resources block the action; Resources reserved by a pending modifier or a timed spell are unavailable to other abilities.
- Communicate insufficiency through UI, audio, and the combat log.

### Downing and Resurrection

- Downing retains the character's remaining Mana and Stamina rather than emptying either pool, subject to applicable capacity limits such as injury-reduced maximum Mana.
- Normal Mana and Stamina regeneration pauses while downed and resumes after resurrection.
- Ordinary resurrection restores Health only; it does not automatically refill or add Mana or Stamina. The retained resources remain available when the character returns to action.
- Particular resurrection abilities may explicitly provide resource restoration as an authored benefit. Exact Health restoration, additional resource amounts, and resurrection costs remain ability data to be designed.

The resurrector still pays the ability's authored costs. Retaining the recipient's resources avoids an additional resource outage for a revived character, especially a healer. See [Recovery & Injuries](Recovery-&-Injuries.md) for downing and Hub treatment, and [Healing & Undead](Healing-&-Undead.md) for school/undead interactions.

### Pending Modifier Reservations

Ready an attack modifier by **reserving Stamina**, then spend the reserved amount when the eligible modified attack executes. Each character has only one pending modifier under [Combat Timing & Actions](Combat-Timing-&-Actions.md). Readying it does not immediately reduce total Stamina, but does reduce the amount available for other spending.

```text
available_stamina = current_stamina - reserved_stamina
```

- **Ready:** Check available Stamina and reserve the required cost once. Strong Strike reserves 10 Stamina.
- **Execute:** Deduct the reservation from current Stamina and clear the reservation as the modifier is consumed. Do not charge the ability a second time.
- **Explicit cancellation before execution:** Release the reservation. No refund is added to current Stamina because nothing was spent.
- **Stun:** Keep the modifier and reservation while attacking is prevented; release nothing solely because the character is Stunned.
- **Regeneration:** Restore actual missing Stamina up to capacity. Reservation is not missing Stamina and does not create extra regeneration room or become spendable while held.
- **UI/log:** Show current, reserved, and available Stamina clearly. Identify reservation, consumption, and release separately from spending/refunds.

**Example:** At 100 Stamina, readying Strong Strike leaves 100 current, 10 reserved, and 90 available. Executing the modified attack leaves 90 current, 0 reserved, and 90 available. Cancelling before execution instead leaves 100 current, 0 reserved, and 100 available, assuming no other spending/regeneration occurred.

Cost/cap changes or external drains while a reservation exists require further rules; do not silently allow overspending or negative availability. See the separate timed-spell reservation below for Mana.

### Timed Spell Reservations

**Confirmed.** Timed spells reserve their Mana cost when casting starts. Successful execution spends that reservation exactly once. Interruption or cancellation before execution releases it without spending Mana or awarding skill XP. Use the same available-resource accounting as for pending attack modifiers, with Mana held separately from Stamina. A reservation does not create extra regeneration capacity.

For example, a Mending Light cast costs 15 Mana. Starting at 60 Mana leaves 60 current and 45 available while casting. A completed cast leaves 45 current and available; an interrupted cast instead leaves 60 current and available, ignoring regeneration and other effects. The GCD and cast locks follow [Combat Timing & Actions](Combat-Timing-&-Actions.md#cast-bars--casting-states). Ordinary effect resolution and meaningful-use XP rules still apply after execution; a completed cast's costs are not refunded simply because its effect is ineffective.

**Open.** Author the cost boundaries of channelled and multi-delivery spells, resource drains and capacity changes during reservations. Do not permit negative spendable balances.

## Stamina Authoring Rules

- **Base capacity:** 100; intentionally flat and rarely increased by stats or gear.
- **Regeneration:** Fast, after a short delay; faster than Mana. No core stat governs the baseline capacity or regeneration.
- **Costs:** Physical/martial abilities consume Stamina only when they declare a cost.
- **Free baseline actions:** Auto-attacks, dodge, parry, and block cost 0 unless an ability explicitly says otherwise.
- **Modifiers:** Explicit gear, skills, and statuses can modify capacity, costs, regeneration, and penalties. Equipment can impose extra costs or regeneration penalties.

## Mana Authoring Rules

- **Maximum Mana:** Governed primarily by INT. Larger reserves support burst spells, expensive AoEs, and deep magical expenditure.
- **Regeneration:** Governed primarily by WIS and slower than Stamina. Supports sustained healing, buffs, debuffs, and casting uptime.
- **Costs:** Spells, magical buffs/debuffs, healing magic, and other actions explicitly authored to spend Mana.
- **Modifiers:** Gear, skills, and statuses may change maximum Mana and regeneration.
- **Restoration:** Items, skills, and statuses can explicitly restore Mana.
- **Formulas:** See [Derived Stats](Derived-Stats.md).

## Hybrid Resource Ideas

To support emergent hybrid builds without creating a messy third resource pool, hybrid abilities may eventually use cross-resource scaling.

One possible future pattern is **Stamina-to-Mana Drain**:

- An ability costs Stamina to execute.
- Its damage or efficacy scales from the character's Maximum Mana pool.
- It temporarily drains a portion of that Max Mana when used.

This could enable martial-magical hybrid builds, such as Spellblades or Paladins, to leverage both resource architectures simultaneously.

**Status: Deferred / not V1.** This is a future design candidate, likely closer to alpha or beta than any prototype version. If implemented later, it must be explicit, inspectable, and clearly shown in tooltips and the combat log.
