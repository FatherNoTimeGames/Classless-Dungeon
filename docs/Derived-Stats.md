[Home](Home.md) > [Derived Stats](Derived-Stats.md)

# Derived Stats

**Status: PROVISIONAL TUNING BASELINE.** Every number on this page is a starting value for prototype validation, not a locked rule. Changes require playtest evidence or explicit co-designer agreement.

Derived combat and resource values use Effective Stats and relevant proficiencies. Numeric conversions and caps are provisional tuning baselines; exceptions and conflicts remain explicit.

Automatic armor proficiency benefits use the same coverage weights as XP: Chest/Legs 2 each, Head/Hands/Boots 1 each. With all five slots equipped, multiply each type's reference skill-level benefit by its coverage shares / 7. The Light Dodge and armor Anti-Crit entries below are those reference baselines, not full bonuses from one piece. Sum the coverage-scaled Anti-Crit contributions of the equipped types. Numerical coefficients and partial-suit handling remain open to tuning/definition. See [Armor Data Model](Armor-Data-Model.md) and [Open Questions](Open-Questions.md).

**Under review.** See [defensive masteries](Abilities-&-Spells.md#defensive-masteries) for purchase rules and cap comparisons. The figures below remain provisional.

**Cap precedence:** Explicit ability cap increases modify ordinary caps in percentage points. Parry Mastery's +5 points changes the normal 25% Parry cap to 30%; Evasion Mastery's +5 points changes the normal 75% Dodge cap to 80% when learned/applicable. Their early placement remains under review. Increasing a cap adds nothing to the underlying uncapped chance; it only improves effective chance when that value exceeds the old cap. Separately declared absolute caps, such as Block Mitigation's 75%, remain firm; an ordinary cap modifier does not override them. Multiple cap-increase stacking and upper bounds beyond these authored exceptions still need definition. See [Abilities & Spells](Abilities-&-Spells.md) and E11 in [Open Questions](Open-Questions.md).

## Derived Stat Conversions

| Derived value | Formula, cap, and exceptions |
| --- | --- |
| Dodge Chance | AGI × 1.5, plus Light Armor proficiency at 0.5% per skill level. Normal cap: 75%; explicit authored cap increases apply as described above. |
| Critical Strike Chance | LCK × 3. Cap: 75%. Damage crits are reduced by target Anti-Crit. Direct healing/HoTs ignore an allied recipient's Anti-Crit; actual healing of a non-ally uses it. Converted Light restoration is Holy damage and uses damage rules. See [Healing & Undead](Healing-&-Undead.md). |
| Critical Multiplier | Baseline 2.0× across physical attacks, spells, DoTs, and HoTs. Explicit damage modifiers still apply to their authored scope: Ignite specifies 2.5× critical damage against Burning targets, not a change to every critical heal. |
| Maximum Health | Baseline 50 + VIT × 10 + Level × 5, plus applicable explicit bonuses. Medium Armor mastery adds a coverage-weighted Health bonus; its reference coefficient remains unauthored in [Armor Data Model](Armor-Data-Model.md). |
| Maximum Mana | 50 + INT × 10. |
| Mana Regeneration | 1 + WIS × 0.4 per second. |
| Magic Resistance | WIS × 1.5 percentage points, with the WIS contribution capped at 40%. Add blanket Magic Resistance bonuses, such as Warding's +5 percentage points, to the same pool. Generic magic uses this pool, capped at 75%. For elemental magic, add the matching specific elemental resistance before applying the 75% total cap. |
| Accuracy | Equal to the relevant Skill Level, plus flat modifiers from gear/statuses. Use [reduced Accuracy influence](#accuracy-influence) against Dodge and Parry. Block is independent of Accuracy. Ordinary rolled hit chance is clamped 5–95%; explicit hit-roll bypasses follow [Combat Resolution](Combat-Resolution.md). |
| Anti-Crit | 0.25% per armor skill level (all armor types), plus explicit gear and passives. |
| Parry Chance | [Parry](#parry) proficiency and DEX. |
| Block Chance | [Block](#block) proficiency plus shield and other modifiers. |
| Block Mitigation | STR plus shield and other modifiers. Permanent soft cap 60%, absolute cap 75%. |

## Accuracy influence

**Confirmed direction.** Reduce the impact of each Accuracy point on both Dodge and Parry so training a secondary defense remains useful. Block remains independent.

**Provisional.** Use 0.5 percentage points per Accuracy instead of 1. Apply the relevant chance cap first. For Dodge, use the [ordinary hit roll](Combat-Resolution.md#hit-resolution). For eligible Parry rolls subtract the same adjustment from capped Parry, flooring at zero for this test. The rate, Parry floor and cap sources remain open. See the [defense study](Armor-Training-Study.md#defense-sources-and-caps).

## Parry

**Confirmed direction.** Parry Chance depends on independent Parry proficiency and effective DEX. A success prevents all damage, so DEX affects how often the character parries. This replaces the weapon-level formula and lets defensive practice carry across weapon changes.

**Confirmed direction.** Attacker Accuracy reduces the defender’s chance to parry an eligible attack. A more skilled attacker is harder to evade and deflect. Block chance and mitigation remain independent of Accuracy, preserving their value against accurate enemies.

**Open.** Compare a flat DEX contribution with one that increases as Parry improves. Test whether gear and training make the normal cap and mastery increase relevant. Coefficients and equipment eligibility remain open.

## Block

**Confirmed direction.** All characters can partially block eligible attacks. Block proficiency determines inherent chance. STR determines inherent mitigation. A shield adds substantially to chance and modestly to mitigation. Shield mastery improves the equipped shield’s benefits. This lets a strong character brace without requiring a shield while preserving shield specialists’ reliability.

**Provisional.** Target a soft cap near 40% for Block Chance on attacks reaching the Block roll. This leaves room for shield upgrades above the 30% training example. How gains above the soft cap work and whether chance needs a hard cap remain open. Block Mitigation has separate limits.

**Open.** Test [STR scaling with Block training](Armor-Training-Study.md#strength-and-block-training). The old flat Shield mastery bonus of one percentage point per level up to 20 is superseded. Replacement values and chance cap tuning remain open.

## Related Pages

[Core Stats & Progression](Core-Stats-&-Progression.md), [Combat Resolution](Combat-Resolution.md), [Tuning & Validation](Tuning-&-Validation.md)
