[Home](Home.md) > [Core Stats & Progression](Core-Stats-&-Progression.md)

# Core Stats & Progression

> **Working baseline:** Base aptitude and permanent skill-training contributions share the diminishing-return denominator. Retain the former additive-outside formula for comparison testing. Contribution coefficients remain untuned. The zero-training table below is verified; the original unverified estimates are preserved separately as history. See [Open Questions](Open-Questions.md).

This page owns the seven core attributes, inherent/effective stat distinction, and permanent character growth. Damage resolution and armor proficiency have separate owners.

## The Core Stat Array

Recruits and generated enemies share seven core stats and derived-stat calculations. Recruits receive constrained random starting attributes; enemy presets supply authored starting profiles. The recruit growth history and hiring rules below remain character-progression rules; [Enemy Generation](Enemy-Generation.md) owns how enemy presets are evaluated at mission progression.

| Stat | Name | Function and related rules |
| --- | --- | --- |
| STR | Strength | Governs Physical Power and inherent [Block Mitigation](Derived-Stats.md#block). Damage scaling is determined by the equipped weapon item's authored 70/30 profile (see [Weapon Data Model](Weapon-Data-Model.md)). The Sword skill's default profile is 70 STR / 30 DEX; individual items may deviate. STR also feeds the Sword skill's Growth Split for `accumulated_skill_bonus`. |
| DEX | Dexterity | Governs Precision and contributes to [Parry Chance](Derived-Stats.md#parry). Damage scaling is determined by the equipped weapon item's authored 70/30 profile. The Dagger skill's default profile is 70 DEX / 30 AGI; individual items may deviate. DEX also feeds the Dagger skill's Growth Split for `accumulated_skill_bonus`. |
| VIT | Vitality | Governs Maximum Health. |
| AGI | Agility | Governs Dodge Chance (Avoidance). Protects against both Physical Attacks and Projectile Magic. *(Note: Base movement speed is static for all characters to preserve RTwP tactical positioning; AGI does not increase movement speed).* |
| INT | Intellect | Governs Maximum Mana capacity. Contributes spell/DoT damage according to the magic school's stat split. |
| WIS | Wisdom | Governs Mana Regeneration rate, Healing Amount (including HoTs), and **Magic Resistance** (mitigation against elemental and generic magic damage). |
| LCK | Luck | Governs **Critical Strike Chance** universally. Applies to physical attacks, magical spells, DoTs, and HoTs. LCK does not create a separate damage classification; an LCK-scaling source still deals its authored physical or magical damage. |

**Growth and damage profiles:** Weapon skills' canonical 70/30 splits govern growth and describe their type's most common item profile; actual weapon damage uses the equipped item's authored profile. Magic schools' 70/30 splits directly determine both growth contributions and spell damage scaling. Magnitudes and coefficients remain ability data. Every Light healing ability deals Holy damage to undead using Light Magic's 70 WIS / 30 INT split. Scaling stats and damage classification remain separate; see [Skill List](Skill-List.md), [Weapon Data Model](Weapon-Data-Model.md), and [Healing & Undead](Healing-&-Undead.md).

## Inherent vs. Effective Stats

**Confirmed direction.** Armor training should leave modest differences in inherent attributes after gear is removed. A veteran of Heavy Armor should retain some Strength from carrying it. Armor choices should primarily shape survival. Review the existing splits and mastery benefits together, starting with Heavy Armor. The amount of STR gained, its damage scaling and its interaction with Block training remain open.

**Deferred visual idea.** Explore gradual physique changes driven by inherent attributes. Test one Strength blend shape and its fit with modular armor before committing to production.

To protect the leveling curve from being distorted by loot, stats are split into two categories:
- **Inherent Stats:** The character's "flesh and blood" baseline. This is the sum of their `stat_base` and all accumulated `stat_growth`.
- **Effective Stats:** The character's Inherent Stats PLUS all bonuses from gear, buffs, and passives. Effective Stats are used for all combat calculations (damage, mitigation, etc.), but **only Inherent Stats** are used in the leveling growth formula.

## Character XP

Character level gains award [Ability Points](Abilities-&-Spells.md#ability-points). Skill levels determine available choices and eligible training contributions.

**Working direction.** Award general character XP for enemy defeats and mission completion. Give members of the active expedition party equal credit even if one contributed no actions. Carrying a recruit is a valid catch-up strategy. [Skill XP](Skill-XP.md) still comes from each character’s own qualifying actions in combat. Benched recruits have separate [Training Grounds](Hub-&-Persistence.md) rules.

**Open.** Decide award sizes, whether party size changes each award, defeat and downed eligibility, the XP curve and the order of simultaneous skill and character level-ups. Test whether a carried recruit closes the level gap while retaining a meaningful proficiency gap. Check the effect on [mission scaling](Enemy-Generation.md) and future growth because training bonuses do not apply retroactively.

## Growth Principles

Character progression is designed to create meaningful choices regarding party composition and long-term investment.

### Base Stats and Diminishing Returns
Every recruit possesses a set of Base Stats upon hiring. These base stats dictate the character's **Growth Rate** per level. A recruit with a high starting STR will gain significantly more STR per level than a recruit with a low starting STR.
- **No Hard Cap:** Stats do not have a hard maximum limit. However, growth is subject to **diminishing returns** as stats get higher, preventing early-game "God-mode" characters while rewarding extreme long-term investment. Endgame enemy and equipment scaling will accommodate massive stat pools.

### Skill-Driven Stat Growth
Stat growth is directly influenced by a character's active skill investments. Equipping and using specific [Skills & Proficiencies](Skills-&-Proficiencies.md) grants minor, targeted stat growth bonuses per level.
- *Example:* Using the *Sword* skill (Growth Split: 70 STR / 30 DEX) permanently increases the character's inherent STR and DEX growth every time they level up, regardless of whether the specific sword item they're holding deviates from the default damage profile.

## Growth Formula

- `stat_growth = (stat_base + accumulated_skill_bonus) ÷ (stat_current + 5)`
- **`stat_base`:** The innate foundation of the character in that stat, established at hire/creation. This never changes. (Min: 3, Max: 10).
- **`stat_current`:** The character's **Inherent Stat** value right now, before the level-up. (Gear bonuses are strictly excluded).
- **`stat_growth`:** The exact amount added to `stat_current` upon leveling up.
- **`accumulated_skill_bonus`:** The permanent, non-decaying training contribution from historical **combat-earned** skill investments linked to this stat, split by the **skill's canonical Growth Split** (not the item's damage profile). It increases growth potential inside the numerator, not a fixed amount of stat gain outside the division. It is not spendable Ability Points. Contribution coefficients require recalibration for this formula. See [Skill List](Skill-List.md) for each skill's split.

**Formula comparison:** The earlier rule was `stat_growth = (stat_base × 1.0 ÷ (stat_current + 5)) + accumulated_skill_bonus`. It remains available for prototype comparison rather than being discarded. Under that rule, only base-driven growth diminishes; the skill term remains a fixed addition per character level-up. Under the working baseline, both contributions diminish as the inherent stat increases. Do not carry the old numerical skill coefficients into the new formula without retuning. With zero skill contribution, both formulas give the same result.

### Permanent Training Contribution — Agreed Rule

**Confirmed default.** A passive-only skill grants its own automatic bonus and contributes zero to permanent attribute growth unless an exception is explicitly designed. This keeps parallel practice from multiplying growth as the skill catalog expands. A skill with a purchase tree remains eligible under its usual rules even if it offers passive abilities.

Through the [skill soft cap](Skills-&-Proficiencies.md#skill-caps-and-thresholds), an eligible combat-earned skill level grants permanent growth potential **proportional to its incremental XP cost**, distributed through the skill's canonical Growth Split:

```text
training_contribution = growth_scale × completed_level_xp_cost / reference_xp_cost
contribution_to_stat = training_contribution × skill_growth_split_for_stat
accumulated_skill_bonus_for_stat += contribution_to_stat
```

- `completed_level_xp_cost` is the XP requirement of the transition just completed, not cumulative lifetime XP or general character level. Use qualifying skill progression after the action's XP has been allocated; count each eligible completed transition once.
- `reference_xp_cost` is a shared normalization value, initially the common Skill Level 1 → 2 XP cost. `growth_scale` is the shared training contribution for that reference investment. Its numerical value requires tuning; it is independent of Ability Point awards.
- Use the skill's canonical stat fractions, such as Sword 0.70 STR / 0.30 DEX. Retain fractional training contributions directly; do not derive them from rounded Ability Points or require an ability purchase.
- Contributions persist after changing equipment or skills and enter future general-level growth calculations. They do not immediately add the same amount to current attributes or retroactively recalculate earlier general level-ups.
- **No Two-Handed growth multiplier.** The former 1.5x bonus is removed. All eligible character skills use the shared growth scale; hand shares already determine how weapon/support XP is distributed. Do not multiply earned training contributions by equipment shares or armor mastery coverage a second time.
- Equal XP represented by eligible completed levels produces equal total training contribution, with different skill spreads determining its distribution. Unfinished-level timing and the timing of general level-ups can still affect when growth is realized; test these alongside specialists and hybrids. Hub-bought levels remain excluded; idle-training growth treatment remains a separate open decision.

### Skill Permanence & The Veteran Advantage
Skill levels earned in combat are permanent. The `accumulated_skill_bonus` granted by an earned skill is permanently added to the character's growth pool, **even if they unequip the weapon or switch to a different skill** (including Unarmed/Fists).
- **Weighted Split:** Sword's training contribution is split 70 STR / 30 DEX; other skills use their canonical splits. Its numerical strength remains open. **Earlier-formula reference only:** Sword Level 10 formerly granted a permanent +0.035 STR and +0.015 DEX per character level-up under the additive-outside formula. Those are not calibrated numerator contributions for the working baseline.
- **Earned vs. Bought:** To prevent meta-gaming (e.g., buying throwaway skills just to boost growth rates), **Hub Catch-Up Training does NOT grant the permanent `accumulated_skill_bonus`.** Bought levels grant proficiency benefits and reveal threshold abilities; ability purchases still use Ability Points unless explicitly granted. They do not alter the character's innate, long-term biological growth curve. Permanent growth bonuses come from combat-earned skill levels.
- **Permanent training.** [Ability Point refunds](Abilities-&-Spells.md#ability-point-refunds) leave earned and bought skill levels intact. Rebuying an ability cannot grant a second growth contribution.

### New Hire Minimums

[Starting role assignment](Classless-Characters.md#recruitment-and-starting-roles) uses these attributes after generation.

**Recruit-generation direction:** Constrain total starting stats through a fixed budget or narrow total range, favoring different strengths over universally superior rolls. Exact totals and distribution are not selected. An ideal distribution for a particular build may still exist, but its advantage should not make late-game recruit hunting the expected progression path. Veterans retain their earned progression.

The original numeric baseline below is retained pending reconciliation with the constrained-total rule; its minimum alone is not a complete generation specification and does not approve an all-maximum recruit.

- **Stat Floor:** No `stat_base` can be generated lower than **3**.
- **Stat Ceiling:** No `stat_base` can be generated higher than **10**.
- **Total Pool Minimum:** The sum of all 7 `stat_base` values must be at least **28**.

## Verified Zero-Training Reference

Level 1 starts at the base stats in the headings. Apply the per-level recurrence `level - 1` times to reach the listed character level, with `accumulated_skill_bonus = 0`. Keep fractional values internally and round only the display. Both retained growth formulas coincide for this zero-training case; a played character's result additionally depends on earned skill history and the training coefficient.

| Level | STR(8) | DEX(6) | VIT(7) | AGI(9) | INT(3) | WIS(4) | LCK(5) |
|---|---|---|---|---|---|---|---|
| 1 | 8.00 | 6.00 | 7.00 | 9.00 | 3.00 | 4.00 | 5.00 |
| 10 | 12.76 | 10.20 | 11.50 | 13.99 | 5.91 | 7.42 | 8.84 |
| 20 | 16.85 | 13.77 | 15.34 | 18.29 | 8.40 | 10.34 | 12.11 |
| 30 | 20.27 | 16.75 | 18.55 | 21.91 | 10.49 | 12.77 | 14.84 |
| 40 | 23.27 | 19.37 | 21.37 | 25.08 | 12.33 | 14.91 | 17.23 |
| 50 | 25.98 | 21.73 | 23.92 | 27.95 | 13.99 | 16.83 | 19.38 |

A base-10 stat reaches approximately **29.84** at level 50 with no training contribution. This is not a stat cap. Numerical growth coefficients remain provisional for balance; the table verifies the current arithmetic rather than proving its pacing.

## Historical Reference — Unverified Estimates

The following source approximation is retained for comparison, not as an exact implementation: `stat(t) = sqrt(2 × stat_base × t + (stat_base + 5)^2) - 5`, with `t = level - 1` for level-ups since creation. It approximates zero-training growth and does not include training history. The original table below does not consistently follow either the approximation or the discrete recurrence; use the verified table above for the current zero-training calculation.

| Level | STR(8) | DEX(6) | VIT(7) | AGI(9) | INT(3) | WIS(4) | LCK(5) |
|---|---|---|---|---|---|---|---|
| 1 | 8.0 | 6.0 | 7.0 | 9.0 | 3.0 | 4.0 | 5.0 |
| 10 | 13.1 | 10.8 | 12.0 | 14.3 | 7.2 | 8.5 | 9.9 |
| 20 | 17.1 | 14.8 | 16.2 | 18.7 | 10.2 | 11.9 | 13.7 |
| 30 | 20.5 | 18.1 | 19.7 | 22.4 | 12.8 | 14.9 | 17.0 |
| 40 | 23.4 | 21.0 | 22.8 | 25.6 | 15.1 | 17.4 | 19.9 |
| 50 | 26.1 | 23.6 | 25.6 | 28.5 | 17.2 | 19.7 | 22.6 |
*Original unverified estimate: a base 10 stat reaches ~30.0 at level 50. This is not a stat cap or a validated reference value.*

## Related Pages

[Derived Stats](Derived-Stats.md), [Skill List](Skill-List.md), [Tuning & Validation](Tuning-&-Validation.md), [Combat Resolution](Combat-Resolution.md)
