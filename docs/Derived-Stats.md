[Home](Home.md) > [Derived Stats](Derived-Stats.md)

# Derived Stats

**Status: PROVISIONAL TUNING BASELINE.** Every number on this page is a starting value for prototype validation, not a locked rule. Changes require playtest evidence or explicit co-designer agreement.

Derived combat and resource values use Effective Stats and relevant proficiencies. Numeric conversions and caps are provisional tuning baselines; exceptions and conflicts remain explicit.

Automatic armor proficiency benefits use the same coverage weights as XP: Chest/Legs 2 each, Head/Hands/Boots 1 each. With all five slots equipped, multiply each type's reference skill-level benefit by its coverage shares / 7. The Light Dodge and armor Anti-Crit entries below are those reference baselines, not full bonuses from one piece. Sum the coverage-scaled Anti-Crit contributions of the equipped types. Numerical coefficients and partial-suit handling remain open to tuning/definition. See [Armor Data Model](Armor-Data-Model.md) and [Open Questions](Open-Questions.md).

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
| Accuracy | Equal to the relevant Skill Level, plus flat modifiers from gear/statuses. Trades 1:1 against Dodge. Ordinary rolled hit chance is clamped 5–95%; explicit hit-roll bypasses follow [Combat Resolution](Combat-Resolution.md). |
| Anti-Crit | 0.25% per armor skill level (all armor types), plus explicit gear and passives. |
| Block Chance | Base Block Chance from the equipped Shield, plus modifiers from abilities, gear, or passives. Cap: 30% total. |
| Block Mitigation | Base 30%, plus Shield Support Skill at +1% per skill level (max +20% at skill level 20), plus gear/passive/ability modifiers. Permanent sources soft cap at 60%. Absolute hard cap is 75%. Temporary long-cooldown abilities may exceed the 60% soft cap up to the 75% hard cap. |

## Related Pages

[Core Stats & Progression](Core-Stats-&-Progression.md), [Combat Resolution](Combat-Resolution.md), [Tuning & Validation](Tuning-&-Validation.md)
