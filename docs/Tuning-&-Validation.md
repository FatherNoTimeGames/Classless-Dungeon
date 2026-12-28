[Home](Home.md) > [Tuning & Validation](Tuning-&-Validation.md)

# Tuning & Validation

This page owns reference builds, pacing targets, upgrade feel, headroom audits, and the tuning-change protocol. Numerical targets remain provisional unless explicitly agreed.

## Upgrade Feel Principles

- **Relative Delta Rule:** Tune gear bonuses relative to the character stats expected at each progression bracket. Around a reference stat value of 20, a +2 upgrade is a 10% increase. The older 25–30 reference band and +1 to +4/+5 gear examples are provisional examples, not permanent caps; [Core Stats & Progression](Core-Stats-&-Progression.md) explicitly has no hard stat cap. Later variants and any larger bonuses require tuning, not a silent ceiling change.
- **Band Discipline:** Caps sit above what typical stat-plus-gear totals reach. A character should only approach a cap with a dedicated endgame build.
- **Cap-benefit progression:** Place cap-only increases later, when players can reasonably approach the affected stat cap. A combined direct stat/cap increase may provide an earlier meaningful choice. Check the uncapped stat before and after purchase separately from the cap; counter-attacks and movement bonuses do not themselves raise Parry or Dodge Chance. Parry Mastery and Evasion Mastery's current early cap components require review; exact redesigns remain unselected.
- **Enemy Progression and Difficulty:** Generate enemy presets through the shared stat framework using average active-party character level at mission launch as the initial reference. Calibrate Normal first; Easy/Hard adjust challenge and rewards. Preserve the chosen baseline throughout the mission. Gear, passive effects, temporary modifiers, and player meta rewards do not enter the initial level-based reference. Test permanent-growth divergence and mixed-level parties before adding rating inputs. See [Enemy Generation](Enemy-Generation.md).
- **Headroom Audit:** If any derived stat sits within 10% of its cap for a typical build, revisit the conversion or the cap before adding content that pushes it further.

## Feel Targets

- **Pacing:** Trash enemy time-to-kill is ~30 seconds under party focus. Boss fights run up to 3 minutes.
- **Dodge Tank Survivability:** Enemies successfully hit a dodge-focused tank only 40–60% of the time.
- **Crit Frequency:** A dedicated LCK build reaches ~60–75% crit frequency in the late game, making the sacrifice of flat damage mathematically and visually worthwhile.
- **Resource Flow (Sustain vs. Burst):** A WIS-focused support sustains its casting rotation ~90% of a fight due to high mana regeneration. An INT-focused burst caster sustains its rotation ~40% of the time.

### Off-hand comparison

**Deferred.** Compare [Fencer and Focus](Skill-List.md#fencer-and-focus) with Shield and Dual Wield at early and late gear tiers. Keep the main weapon, encounter and training budget comparable. Include a melee caster that regularly spends Mana and a duelist that relies on mobility and parries. Track survival, damage, spell uptime and whether the empty hand stays competitive as equipped alternatives gain affixes. Flag bonuses that become worthless at Dodge or Crit caps. No tuning values selected.

## Growth and recruitment experiments

Use the [Recruitment Lab](../tools/recruitment-lab/README.md) to compare starting budgets, training histories and secondary role assignment. Test whether the relative advantage of high innate stats fades under equal training and whether experienced veterans remain competitive. Distinguish absolute from relative gaps. Compare several seeds and record role coverage and fit losses before recommending recruitment settings.

### Mastery pacing

Start Sword and Shield together and check that equal practice produces comparable mastery timing. Verify the [support-first schedule](Skills-&-Proficiencies.md#skill-caps-and-thresholds) at equal skill levels. Then swap shields for a second sword and confirm Dual Wield reveals use its own level. Record points available at each reveal and whether players change their purchases or simply wait for the next pair.

Compare two Swords, a two-handed Sword and Sword plus Axe. First hold total weapon practice equal to isolate [allocation](Skill-XP.md#hand-share-xp). Then replay individual qualifying actions over equal combat time to test attack frequency and off-hand events. Track Sword and support mastery times separately. Compare auto-attacks alone, then add matched activated weapon actions, then vary rotations. Count each consumed modifier once alongside its attack. Test haste and off-hand strikes for duplicate awards. For recruit histories, derive practice from the individual’s qualifying actions in sequence, preserving the order of skill and character level gains. At [endgame entry](Skills-&-Proficiencies.md#skill-caps-and-thresholds), measure total earned points and affordable revealed choices. Include armor alongside weapon and support, then compare histories with utility practice. Report completed-level credit per skill, unfinished XP and when the cap is reached. Compare additional concurrent skills with and without separate credit before changing the conversion rate. Keep player-owned Cartography separate.

Test a first purchase directly at mastery with enough points and no earlier purchases. Refund a lower-tier choice and verify the mastery action still works when its use conditions are met.

Test [Skill Point refunds](Abilities-&-Spells.md#skill-point-refunds) with 12 points spent and 3 available. Refund a 4-point purchase, then reset all. Expect 7 available and then 15. A second reset returns zero. Check passive removal, command availability, unrelated characters and unchanged training. During an expedition, verify new purchases still work and refunds are blocked.

Verify that a character with exactly the price of a pair’s individual options can afford either one. Compare which option different builds favor and flag pairs where one consistently dominates.

Test [ability pricing](Abilities-&-Spells.md#ability-pricing) by comparing one mastery purchase with a bundle of cheaper options costing the same total. Include routine fights and emergencies. Check whether a passive used constantly crowds out situational abilities.

At the [Skill Point cap](Abilities-&-Spells.md#skill-points), price every option in Sword, Shield and Heavy Armor together. Compare that total with a character buying early options across many trees. Count paid actives and passives separately and check passive stacking. Verify that an eleventh learned active can be issued from the paused Command Menu without changing hotbar assignments.

Check when the first and last [ability pairs](Abilities-&-Spells.md#threshold-choice-structure) become affordable, especially for skills sharing one action award. Compare those points with endgame entry. Test [diminishing mastery](Skills-&-Proficiencies.md#skill-caps-and-thresholds) separately from the equal-XP checks for ordinary levels below. Increasing XP costs alone delays proportional awards without reducing rewards per XP. Measure total rewards for equal XP spent below and above the threshold. Check that new skill training remains attractive without making constant skill switching essential.

## Tuning Protocol

### Skill Point Reward Draft — Planned Validation

The proportional completed-level reward formula in [Abilities & Spells](Abilities-&-Spells.md) is a **draft requiring testing**, not a validated progression curve. A flat reward per level structurally favors cheap levels; no test is needed to establish that arithmetic. Validate the replacement against these goals:

- **Equal completed-level XP:** Specialist and hybrid distributions with equal qualifying XP represented by completed levels should award equal total point credit. Fractional carry must preserve this across skill switches, level boundaries, save/load, and multi-level XP awards; retain overflow XP without duplicating level rewards.
- **Reward timing:** Also compare equal total allocated XP including unfinished levels. Measure how much point access is delayed by expensive specialist levels, and whether mission pacing leaves acceptable gaps between purchases. The formula guarantees completed-cost proportionality, not identical availability at every moment.
- **Meaningful purchases:** Test the first Level 2 pair at 1 point per ability, increasing later prices, specialists reaching advanced thresholds, and hybrids revealing broader options. Check point income against total ability costs and the requirement that all abilities remain learnable. Do not gate further skill XP behind purchases.
- **XP sources and eligibility:** Compare normalized auto-attack/activated-action rates and hand/armor allocations; magic routing still needs definition. Verify there is no duplicated original action budget. Starting, bought, and idle-trained levels need explicit point eligibility before their rewards can be tested. Player and Hub owners require separate progression calibration.
- **Growth separation:** Permanent training contributions use the agreed XP-cost-weighted rule in [Core Stats & Progression](Core-Stats-&-Progression.md), with a separate strength coefficient requiring tuning. Compare total contribution for equal eligible completed-level XP and its distribution through canonical skill spreads. Also compare unfinished-level delays and contribution timing relative to general level-ups. Include 2H versus dual-1H configurations with no extra Two-Handed multiplier; shares must not be applied twice. Proportional spendable points do not by themselves validate permanent-growth pacing.

### General Tuning Protocol

- All constants on this page live in an exported, hot-reloadable `TuningConfig` resource per [Coding Principles](Coding-Principles.md). No hardcoded values in gameplay scripts.
- Calibration scenarios: trash pack, miniboss, and boss encounters, run against level 10 / 30 / 50 reference parties/builds (dodge tank, INT burst caster, WIS sustain support). Establish Normal with expected equipment/skill development, then compare Easy/Hard challenge and rewards. Test differing permanent growth, equipment strengths, party level spreads, and newly recruited members.
- The verified zero-training stat table in [Core Stats & Progression](Core-Stats-&-Progression.md) is a mathematical baseline, not an expected played build. Specify earned-skill histories and the training-strength coefficient when constructing real reference parties; do not silently substitute the historical unverified estimates.
- Any change to this page requires either playtest evidence from those scenarios or explicit co-designer agreement.
