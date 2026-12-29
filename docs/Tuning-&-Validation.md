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

### Expedition XP rates

**Confirmed for prototype testing.** Provide independently adjustable character and skill XP multipliers so the short dungeon can exercise several level-ups. Keep a 1× reference for both. Default test values remain open. Apply each multiplier once to eligible XP. Preserve equal party credit for character XP and individual use-based practice. The settings affect awards, not thresholds or permanent stat formulas.

**Validation.** Repeat a fixed action history with both rates at 1×, then raise one at a time. Check eligibility, award totals, level transitions and [expedition results](Combat-Feedback.md#expedition-results). Compare growth separately because changing skill timing can change the bonuses present at character level-up.

### Mastery pacing

For the [armor growth review](Core-Stats-&-Progression.md#inherent-vs-effective-stats), compare matched Heavy and Light training histories for sword-and-shield and greatsword users. Compare inherent stats after removing gear, then damage and defense with identical gear within each pair. Isolate armor growth changes before testing STR scaling or block mitigation changes.
See the [initial damage and defense comparisons](Armor-Training-Study.md) for assumptions and results.

Compare full Heavy Armor, Light gloves with Heavy gear, an empty glove slot with Heavy gear and all armor slots empty. Hold actions constant and verify equal armor XP totals. Track [Unarmored](Skill-List.md#armor-skills) level completions, growth contributions and their timing. Check that removing gear cannot multiply training credit.

Test [support practice](Skill-XP.md#support-practice) with ordinary and magical shields. Match awards across a Sword move, a compatible Axe move and a useful heal. Verify identical Shield XP, zero Axe XP and no Sword XP from healing. Repeat with an ineffective heal and expect no award. Check all seven Fireball examples. Verify that a bare-handed cast trains Unarmed/Fists and the spell school with no Dual Wield credit, regardless of armor worn. Verify that a Staff cast gives no Two-Handed XP while a melee Staff attack still trains Two-Handed.

Test [combined practice](Skill-XP.md#combined-casting-and-weapon-practice) with identical starting stats and character XP. Compare casting alone, attacks alone and both together over equal combat time. Replay the same qualifying events by source to verify that combined XP equals the two subtotals before caps. Record mastery timing, permanent training contributions and resulting attributes at matched character levels. Check that Ability Point totals remain equal.

Compare [Staff casting](Skill-XP.md#casting-with-a-staff) alone with casting plus melee strikes. Check that only the strikes train Two-Handed. Measure Staff practice from both sources alongside Focus practice from casts and Wand attacks.

Compare [Fire Magic and Focus](Skill-XP.md#casting-with-a-focus) from equal starting levels with auto-attacks disabled. Check first reveals and mastery times. Verify that casting alone grants zero Wand XP and firing the Wand alone grants zero Fire Magic XP. Repeat with both actions and measure the effect on Focus mastery timing. Compare with a martial specialist over the same combat time.

Start Sword, Shield and [full Heavy Armor](Skill-XP.md#armor-skill-xp) together and check that equal practice produces comparable mastery timing. Compare mixed coverage, healing and attack rotations over equal combat time. Measure permanent growth separately and check that a consumed modifier does not double-count armor practice. Verify the [support-first schedule](Skills-&-Proficiencies.md#skill-caps-and-thresholds) at equal skill levels. Then swap shields for a second sword and confirm Dual Wield reveals use its own level. Record points available at each reveal and whether players change their purchases or simply wait for the next pair.

Compare two Swords, a two-handed Sword and Sword plus Axe. First hold total weapon practice equal to isolate [allocation](Skill-XP.md#hand-share-xp). Then replay individual qualifying actions over equal combat time to test attack frequency and off-hand events. Track Sword and support mastery times separately. Compare auto-attacks alone, then add matched activated weapon actions, then vary rotations. Count each consumed modifier once alongside its attack. Test haste and off-hand strikes for duplicate awards. For recruit histories, derive practice from the individual’s qualifying actions in sequence, preserving the order of skill and character level gains. At [endgame entry](Skills-&-Proficiencies.md#skill-caps-and-thresholds), measure total earned points and affordable revealed choices. Include armor alongside weapon and support, then compare histories with utility practice. Track character level awards, individual skill reveals and the time to reach the point cap. Keep player-owned Cartography separate.

Test a first purchase directly at mastery with enough points and no earlier purchases. Refund a lower-tier choice and verify the mastery action still works when its use conditions are met.

Test [Ability Point refunds](Abilities-&-Spells.md#ability-point-refunds) with 12 points spent and 3 available. Refund a 4-point purchase, then reset all. Expect 7 available and then 15. A second reset returns zero. Check passive removal, command availability, unrelated characters and unchanged training. During an expedition, verify new purchases still work and refunds are blocked.

Verify that a character with exactly the price of a pair’s individual options can afford either one. Compare which option different builds favor and flag pairs where one consistently dominates.

Test [ability pricing](Abilities-&-Spells.md#ability-pricing) by comparing one mastery purchase with a bundle of cheaper options costing the same total. Include routine fights and emergencies. Check whether a passive used constantly crowds out situational abilities.

At the [Ability Point cap](Abilities-&-Spells.md#ability-points), price every option in Sword, Shield and Heavy Armor together. Compare that total with a character buying early options across many trees. Count paid actives and passives separately and check passive stacking. Verify that an eleventh learned active can be issued from the paused Command Menu without changing hotbar assignments.

Check when the first and last [ability pairs](Abilities-&-Spells.md#threshold-choice-structure) become affordable, especially for skills sharing one action award. Compare those points with endgame entry. Test [diminishing mastery](Skills-&-Proficiencies.md#skill-caps-and-thresholds) separately from the equal-XP checks for ordinary levels below. Increasing XP costs alone delays proportional awards without reducing rewards per XP. Measure total rewards for equal XP spent below and above the threshold. Check that new skill training remains attractive without making constant skill switching essential.

### Tank attention

Test [tank priorities](Threat-&-Targeting.md#tank-priorities) under direct control and with a companion preset. Have an enemy break toward the healer before a heavy strike. Check whether the tank can recover threat and save an emergency defense for the strike. Flag wasted Taunts, premature interrupts or constant defensive refreshes. Try a build with several defensive trees to check for continuous emergency coverage.

## Tuning Protocol

### Ability Point validation

- Check earned totals at levels 1, 20, 29, 30 and 31 against 3, 60, 87, 90 and 90. Include a jump across the cap with points already spent.

- Compare two characters with the same starting budget and character level gains. Let one train additional skills in parallel. Their total [Ability Points](Abilities-&-Spells.md#ability-points) must match even when available abilities differ.
- Advance several skills without a character level. Check that choices appear and automatic bonuses improve without awarding points. Test a character level with no skill advances, multiple character levels at once, the cap and save/load.
- Check whether the first Shield pair is affordable when revealed, especially if Shield reaches level 2 before the character does. Check recruits at equivalent levels. Test the provisional entry and final budgets separately.
- Check an automatic skill without any purchase entries. Its bonus must survive a full refund and require no hotbar slot. Compare identical training histories with and without a concurrent passive-only skill. Its own bonus should improve while permanent attribute growth and Ability Point totals remain identical.
- **Growth separation:** Permanent training contributions use the agreed XP-cost-weighted rule in [Core Stats & Progression](Core-Stats-&-Progression.md), with a separate strength coefficient requiring tuning. Compare total contribution for equal eligible completed-level XP and its distribution through canonical skill spreads. Also compare unfinished-level delays and contribution timing relative to general level-ups. Include 2H versus dual-1H configurations with no extra Two-Handed multiplier; shares must not be applied twice.

### General Tuning Protocol

- All constants on this page live in an exported, hot-reloadable `TuningConfig` resource per [Coding Principles](Coding-Principles.md). No hardcoded values in gameplay scripts.
- Calibration scenarios: trash pack, miniboss, and boss encounters, run against level 10 / 30 / 50 reference parties/builds (dodge tank, INT burst caster, WIS sustain support). Establish Normal with expected equipment/skill development, then compare Easy/Hard challenge and rewards. Test differing permanent growth, equipment strengths, party level spreads, and newly recruited members.
- The verified zero-training stat table in [Core Stats & Progression](Core-Stats-&-Progression.md) is a mathematical baseline, not an expected played build. Specify earned-skill histories and the training-strength coefficient when constructing real reference parties; do not silently substitute the historical unverified estimates.
- Any change to this page requires either playtest evidence from those scenarios or explicit co-designer agreement.
