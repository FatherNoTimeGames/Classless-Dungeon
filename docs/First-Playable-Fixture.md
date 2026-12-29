# Missing Wages — first playable fixture v0.1

[First playable review](First-Playable-Review.md) · [Status](STATUS.md) · [Bellworks](bellworks/README.md)

**Approved provisional starting baseline.** These are reproducible starting values for implementation and playtesting. They do not establish final-game balance. Use the approved combat behavior and existing formulas. Values that fill gaps below are provisional, editable in Resources or TuningConfig. See the [headless Brute results](Phase-1-Combat.md) for the first simulated encounter. Open implementation details and future systems remain subject to review.

## Starting party

All three begin at character level 1, skill level 1, no earned training bonuses, 3 unspent Ability Points and full resources. Attributes are fixed test distributions within the existing 3–10 range, each totaling 42. Do not infer a finalized recruit-generation budget from this fixture.

| Role | STR | DEX | VIT | AGI | INT | WIS | LCK | Starting weapon |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Tank | 9 | 6 | 9 | 5 | 3 | 5 | 5 | Sword + Shield |
| Healer | 3 | 5 | 5 | 6 | 9 | 9 | 5 | WIS-oriented Wand + Focus |
| Damage | 10 | 8 | 7 | 6 | 3 | 3 | 5 | Greatsword |

Use T0 equipment with no affix bonuses and full corresponding armor. Use authored family IDs without granting family bonuses in this fixture to isolate basic gear effects. All equipped armor shells still have family IDs. Trait effects remain unimplemented for this first test; keep the character data extensible rather than treating this as a change to the [trait direction](Classless-Characters.md#innate-combat-traits).

| Loadout | Weapon damage base | Interval | Range | Armor Rating by Head/Chest/Legs/Hands/Boots |
| --- | --- | ---: | ---: | --- |
| Tank | Sword 10–15 | 1.4 s | 2 m | Heavy 10/22/17/8/8 |
| Healer | Wand 6–10 | 1.0 s | 12 m | Light 3/9/7/3/3 |
| Damage | Greatsword 18–26 | 2.4 s | 2.5 m | Medium 6/15/12/5/5 |

Use existing [weapon damage profiles](Weapon-Data-Model.md), including 70 STR/30 DEX and 70% Slash/30% Pierce for both swords, and the proposed WIS-oriented Wand's 70 WIS/30 INT and 100% generic Magic. Apply a tunable initial +10% Two-Handed weapon damage benefit. Focus and Shield receive practice normally; prototype Focus has no additional numeric effect pending its mastery review.

## Combat reference

Reuse [Derived Stats](Derived-Stats.md) and [Armor Data Model](Armor-Data-Model.md). For unresolved sources only, use these provisional test coefficients to permit real progression.

| Field | Proposed value / rule |
| --- | --- |
| Parry | 1 percentage point per DEX + 0.5 per Parry level; existing 25% ordinary cap |
| Block chance | 9 + 1 percentage point per Block level, shield adds 15 points; use 40% normal cap in this early-level fixture |
| Block mitigation | 30 + 0.5 percentage points per STR; shield adds 5 points, increased by 0.25 points per Shield level. Existing permanent and absolute limits |
| Medium Armor | +2 max HP per skill level, coverage weighted |
| Movement | 3 m/s for party members, no Stamina cost |
| Stamina regeneration | 8 per second, beginning 2 seconds after spending; use available-resource accounting |
| Mana regeneration | Existing 1 + 0.4 × WIS per second; continues while alive, including during travel |
| Combat recovery | No automatic Health refill between encounters. Normal resources regenerate during traversal, heals remain available outside combat; no threat without engaged enemies. Useful out-of-combat heal practice requires a separate eligibility check |
| Hub recovery | Start subsequent runs at full Health and resources for available characters. Respect normal downed recovery and calendar rules |
| Action timing | GCD 1.2 s. Default timed-spell locks and resource reservations. A due auto-attack remains ready while cast-locked, no banked extra swings |

Check initial Health before traits and Medium bonus: 145/105/125 for tank/healer/damage; base Mana 80/140/80. The proposed Medium mastery adds 2 HP. Initial physical mitigation from armor and Heavy mastery is 33%/12.5%/21.5%. The tank's first-level Block chance is 25%, before any other explicit bonuses. These arithmetic checks do not establish encounter difficulty.

## Actions and initial presets

Use the existing [first-playable ability review](First-Playable-Review.md#ability-review-before-godot-work) and confirmed rules for Strong Strike, basic Taunt and grace. Keep ordinary auto-attacks and Strong Strike independent of weapon delivery type. Strong Strike consumes 10 Stamina, 1.2× damage, guaranteed hit. Mending Light costs 15 Mana, 1.5 s cast, 12 m range, living-ally healing, provisional amount `30 × effective WIS / 9` before critical healing. Taunt is an optional Shield 2 purchase, 10 Stamina, 8 s cooldown and 10 m range, with adjustable forced-target duration 0. Reinforced Bulwark is the other purchase, +10 percentage points Block mitigation. Both cost 1 AP for this test. No purchase is necessary for the first run. Treat the remaining heal scaling and exact initial values as draft, not final skill formulas.

Use editable starting presets as a controller authoring test. Below, list order is priority. Automatic basic attacks use the party engagement conditions. Start with Advance and the tank as Puller/Main Tank.

| Character | Priority rules (representative) |
| --- | --- |
| Tank | Taunt enemy targeting another member if learned; Strong Strike on engaged target; ordinary attack |
| Healer | Interrupt: lowest-Health living ally below 25%; Mending Light. Standard: Main Tank below 60%; Mending Light. Standard: lowest-Health living ally below 70%; Mending Light. Otherwise ready Strong Strike and attack safely from range |
| Damage | Strong Strike on party target once tank has aggro; ordinary attack |

A higher-priority legal Interrupt can replace a lower-priority cancellable cast. Use the confirmed target commitment and normal action eligibility. Include unlearned Taunt preset rule with unmet requirements, not active at level 1. Specific thresholds and priority order are editable examples. Give automated safety/engagement behavior the existing Party Tactics rules; test manual movement out of the telegraph separately. Do not force the healer to approach melee solely for a free attack.

## Fixed encounter proposals

Level 1 test enemies use flat authored values under [Enemy Catalog](Enemy-Catalog.md), separate from final scaling. Start at their room centres and engage through visible contact and pursuit. Ordinary attack accuracy 1, critical chance 5%, Anti-Crit 0, no additional elemental resistances. For this cut, enemy Parry and Block start at zero; test these independently in resolution fixtures.

| Enemy | Health | Physical mitigation | MR | Dodge | Ordinary attack |
| --- | ---: | ---: | ---: | ---: | --- |
| Ironclad Brute, Weigh House | 240 | 40% | 0% | 5% | 22–28 Blunt, 2.8 s, 2 m |
| Ember Caster, Ledger Office | 170 | 10% | 30% | 8% | 12–16 Fire, 2.0 s, 12 m |

Ember Caster also uses a marked Fire area (24 base damage, 3 m radius, 2 s tell, 8 s cooldown initially ready after 3 s). Choose its current valid target's ground position when marking, retain that position, then resolve valid hostile actors still within the area with the existing area hit rule. This gives 6 m of nominal movement time to escape a 3 m radius. Check actual collision clearance and interrupted casts. Do not introduce Burn, mandatory enemy-cast interrupts or additional boss mechanics in the opening test.

Proposed detection radius 8 m and pursuit distance 18 m from encounter spawn, with normal reset rules. Adjust after testing corridors and ranged behavior. Keep the first encounters forgiving enough that an imperfect tank pickup or an occasional telegraph hit is survivable. The intended first-run duration and damage margins must be measured, not assumed from the numbers.

## XP and rewards

Use independently adjustable skill and character multipliers, both initially 1× for this fixture. Make short-run progression demonstrable without assuming these are final leveling rates.

| Field | Draft value |
| --- | --- |
| Character XP per member | Brute 35, Caster 35, completion 40. First level-up costs 100; subsequent incremental costs 100 + 25 × (current level − 1) in this fixture |
| Skill XP threshold | First transition 100; subsequent increments 100 + 10 × (current skill level − 1) through 20 |
| Weapon practice | 10 XP/s × effective attack interval, split 50/50 |
| GCD-only ability practice | 12 XP. For this fixture, successful useful Taunt awards 18 XP via equipped-hand split; compare this provisional routing and bonus before generalizing |
| Armor practice | Half of either qualifying weapon or ability budget, each credited once on execution; for a modified swing test the combined amount as one armor award, not two full armor awards |
| Defensive practice | 5 XP direct / 2.5 XP observer per qualifying enemy action, 60/20/20 split per existing rules |
| Growth contribution | Reference skill transition 100 XP, growth scale 0.1 as in the armor study. Use provisional existing canonical splits and compare half armor contribution separately |

Apply practice/threshold updates before character XP from the same defeat for the test. Check first-level Sword/Shield practice and reward-armored character XP separately. Use adjustment multipliers if the first run ends before Shield level 2; log the multiplier and never grant a skill level solely for receiving the mission reward.

Missing Wages uses the existing route 06 → 07 → 02 → 03 with optional 02 → 01 detour. Place the office direction sign visibly at Weigh House. Interact with ledger and exit once the relevant position is safely reached. Proposed first completion reward is the T1 Sword with Keen Edge (+2 DEX), matching the initial sword base. Repeat completions award the same authored test reward if wanted for reproducibility; no gear grinding conclusion follows. The optional Archive box supplies a separate authored T0 test item, retained only on extraction. Its exact item data remains open. Use the existing calendar, withdrawal, abandonment and wipe rules. A failed run advances a day and retains earned XP. Test recovery by passing days, retaining the same party.

## Review and validation

- Check the values above against the confirmed mechanical owners. Author any remaining schema-specific constraints before implementing affected features. No procedural item generator, full recruitment generation, further mission content or production assets are required for this initial fixture.
- Run seeded headless encounter tests first. Inspect elapsed attack intervals, resolved outcomes, threat switches, resource transactions, practice and skill reveals. Permit survival without Taunt; no guaranteed victory is implied.
- Repeat on controller with the same roster. Use player-authored directives and explicit orders to vary spell timing and priorities. Compare baseline and changed choices in the same seeded snapshot, then exercise the continuous two-run progression loop.
- Open fixture-specific choices for review: automatic re-engagement after range loss; exact Taunt practice and useful-effect eligibility; which opening statuses need an explicitly authored bypass; final reward/chest item data; retention of performance history. [Hub autosaves](Hub-&-Persistence.md#hub-autosaves) are confirmed. See [Phase 3](Phase-3-Traversal.md#findings) for the two-encounter test.
