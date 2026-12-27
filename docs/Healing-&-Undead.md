[Home](Home.md) > [Combat Overview](Combat-Overview.md) > [Healing & Undead](Healing-&-Undead.md)

# Healing & Undead

## Healing and Critical Resolution

Resolve the effect's outcome before its critical roll:

| Outcome | Target Anti-Crit |
| --- | --- |
| Healing an ally, including self | Ignored. Use the healer's critical chance. |
| Actual healing of a non-ally, when permitted by the ability | Applies against the healer's critical chance. |
| Damage, including any Light healing effect damaging undead | Applies as normal for damage, regardless of allegiance; friendly undead remain eligible for critical damage. |

Resolve one critical roll for the resulting effect. The existing baseline critical multiplier remains 2.0×; explicit damage-only modifiers retain their authored scope. Direct healing and HoTs follow the same relationship rule. [Derived Stats](Derived-Stats.md) and [Combat Resolution](Combat-Resolution.md) own the underlying calculations.

## Undead and Magic Schools

The `undead` actor trait applies regardless of allegiance, including friendly undead and necromantic minions.

- **All Light Magic healing:** Every Light healing ability, including direct heals, HoTs, and future healing spells, deals **Holy damage** to undead instead of restoring Health. Damage uses Light Magic's **70% WIS / 30% INT** school split, just as the school directly determines its other spell damage scaling. The weighted stat input is `0.70 × WIS + 0.30 × INT`; spell magnitude and coefficients remain authored separately.
- **Damage resolution:** Every Light heal damaging undead uses normal Holy/Magic Resistance mitigation, target Anti-Crit, and damage threat. Friendly undead can receive critical damage from allied Light healing spells; their Anti-Crit reduces the critical chance as it does for other incoming damage. Resolve one critical roll, with no healing/healing-threat credit for that damage outcome. Ability costs remain as authored.
- **Dark Magic:** Its healing is exclusive to undead, supporting necromantic minions and undead allies. Individual healing abilities and their values still need authoring.
- **Other schools:** Their undead interactions require their own authored rules. The Light and Dark rules do not automatically change Nature or Blood healing.

Abilities still need explicit legal-target rules. A non-ally is not automatically converted into a damage target because of allegiance. Exact hit/avoidance rules for converted restorative casts, healing-versus-damage bonus matching, coefficients, and V1 test coverage remain to be reviewed before Godot implementation.

## Resurrection and Reagents

Ordinary Light **resurrection** is intended to require a somewhat rare, expensive reagent. This reagent direction does not apply to routine healing; Mending Light retains its current Mana-only cost. The resurrection spell, reagent, quantity, prices, and exact availability are not yet authored.

Across ordinary resurrection abilities, restore Health without automatically restoring Mana or Stamina. Downing retains those resources, pauses their normal regeneration, and resumes regeneration after resurrection. Extra resource restoration requires explicit ability authoring; restored Health amounts and ability costs still need design. See [Resources](Resources.md) and [Recovery & Injuries](Recovery-&-Injuries.md).

[Recovery & Injuries](Recovery-&-Injuries.md) owns the agreed 0-HP downing, in-dungeon resurrection access, Hub recovery, one-new-minor-injury-per-run cap, and initial treatment baselines. Resurrection abilities and curse-specific treatment values remain open. Late-game necromantic resurrection, undead transformation, repeat-resurrection costs, thematic weaknesses/resistances, and major-injury consequences remain under discussion in [Open Questions](Open-Questions.md) → Hub and Persistence Open Work.
