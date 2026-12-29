# Armor training and Strength

[Validation plan](Tuning-&-Validation.md#mastery-pacing) · [Reproducible study](../tools/recruitment-lab/armor-study.cjs)

**Exploratory.** The current rules remain in force. Run `node tools/recruitment-lab/armor-study.cjs` from the repository root. This isolates permanent growth and expected defensive outcomes. Encounter timing and live combat remain untested.

## Damage from training history

Use the lab's Reference character (8 STR, 6 DEX), the [current growth formula](Core-Stats-&-Progression.md#growth-formula) and the [weapon formula](Weapon-Data-Model.md). Credit one Sword, support and armor level just before each character level gain through 20. Test incremental XP costs from 1 to 2.8 reference units in steps of 0.1 with the lab's 0.1 growth scale. These are assumed histories because the XP curve is open. Compare the same unmodified weapon after switching armor. Report mean raw damage before mitigation, crits, abilities and common style multipliers.

| Heavy vs Light history | Greatsword (22 base) | Sword with Shield (12.5 base) |
| --- | ---: | ---: |
| Current growth weights | +3.62% | +3.78% |
| Half armor contribution | +1.83% | +1.91% |
| Quarter armor contribution | +0.92% | +0.96% |
| Heavy uses 30 STR / 70 VIT | +1.57% | +1.64% |
| Half STR damage slope anchored at STR 10 | +2.20% | +2.27% |

Each alternative changes one variable. Full armor growth produces 19.65 versus 18.75 STR and 39.68 versus 38.29 raw greatsword damage. Halving the STR slope reduces both hits to 32.24 and 31.55. Halving armor growth instead leaves the Light hit unchanged. The latter also reduces Medium’s health advantage over Light from 10.22 to 5.17 before mastery and Light’s AGI-derived Dodge advantage over Heavy from 1.37 to 0.69 percentage points.

Across all 64 combinations of starting STR and DEX from 3 through 10, the greatsword premium ranges from 2.71% to 8.48% at full weight and 1.36% to 4.32% at half weight. This grid tests sensitivity, not recruit frequency. Separately, changing the reference growth scale from 0.05 to 0.2 moves the full-weight premium from 1.98% to 6.19%. Test half armor growth first. Avoid changing skill XP, mastery timing or weapon scaling simultaneously.

## Block without a shield

**Earlier comparison.** Test partial Block for everyone on blockable hits. At a matched proficiency, try 10% chance and 30% mitigation plus 0.5 percentage points per STR. A shield adds 15 percentage points of chance and 5 of mitigation. These are illustrative replacements for the baseline including Shield mastery. Avoid stacking the old bonus on top. Retain existing caps and bypass rules. At STR 20, expected damage reduction among attacks reaching Block is 4% without a shield and 11.25% with one. At 25% chance the previous Shield 20 baseline would prevent 12.5%. Test gear, buffs and Shield skill identity before changing the rules.

**Independent progression.** Compare passive Dodge, Parry and Block against existing sources before adding bonuses. Under the [defense order](Combat-Resolution.md#defensive-rolls), raising effective Dodge from 10% to 40% with 10% Parry and 10% Block reduces expected Blocks from 81 to 54 per 1,000 eligible attacks. Success-only XP would penalize later defenses. Test individual practice and observation. Check front-line versus back-line progression and farming incentives. Keep displacement and interruptions at encounter-appropriate rates.

### Strength and Block training

**Illustrative only.** Test [Block](Derived-Stats.md#block) levels 1–20. In percentage points, chance is `5 + 0.5 × Block` and mitigation is `25 + STR × (0.5 + 0.025 × Block)`. Hold the combined shield and mastery contribution at +15 chance and +5 mitigation. Apply the existing caps. Raising Block from 10 to 20 adds five points of chance and 2.5, 5 or 7.5 points of mitigation at STR 10, 20 or 30 respectively.

At STR 20 and Block 20, expected reduction on attacks reaching Block rises from 6.75% to 15% with the shield. The shield brings chance to 30%, ten points below the [provisional soft cap](Derived-Stats.md#block). Test further upgrades around that threshold and permanent passives near 60% mitigation. Compare with STR alone determining inherent mitigation before adopting a formula.

## Defensive practice

**Exploratory arithmetic.** For a 100 damage attack before armor, use 20% effective Dodge, 10% Parry and 50% mitigation on a Block. If the first success ends resolution, increasing Block chance from 19% to 21% moves it ahead of Dodge under highest-chance-first ordering. Expected damage rises from 65.92 to 67.38. With full avoidance first it falls from 65.16 to 64.44. Consider using the strongest eligible defense for learning without changing damage resolution.

The [practice comparison](Skill-XP.md#defensive-practice) keeps the original strongest-only check as a control. In the split alternative, take nine attacks on the tank and one party-wide attack. At 100 units per direct action the tank earns 1,000 and a companion earns 325 at 25% observation or 550 at 50%. Each area target receives exactly one direct award. This fixture assumes all three defenses are eligible. Actual area attacks can bypass Dodge.

With fixed effective chances of 10% Dodge, 15% Parry and 25% Block, the proposed split gives the tank expected shares of 24%, 25.4% and 50.6% respectively. Full failures favor Block. These are XP shares, not level or survivability ratios. Test longer histories for self-reinforcing leads and compare survival under actual area attack rules before fixing rates.

**High-chance stress test.** With 30% effective Dodge after Accuracy, 40% conditional Parry and 60% conditional Block, sequential outcomes are 30% Dodge, 28% Parry, 25.2% partial Block and 16.8% full hits before armor. The provisional split gives 32%, 31.2% and 36.8% of defender practice respectively. These inputs deliberately exceed the current [Parry and Block caps](Derived-Stats.md). They test the math without changing caps.

## Defense sources and caps

**Exploratory.** Run the study linked above. Use the Reference Sword and Shield history with full armor growth, Light for Dodge and Heavy for Parry. Assume defensive skill levels match character level to isolate the curves. No item stats, temporary buffs or purchased chance bonuses. Shielded Block includes the illustrative combined 15 points from shield and training throughout. These are separate measurements across loadouts. Actual XP pace, item availability and simultaneous attainment remain untested.

Compare uncapped chance before Accuracy. The initial case uses the Dodge conversion, experimental Parry = skill × (0.25 + 0.0125 × DEX), and the earlier Block study. The trial uses AGI + half Light Armor level + half Dodge level, Parry skill × (1 + 0.05 × DEX), and 5 + Block level plus shield benefits. These curves test whether practice can bring each defense near 40% before specialized gear.

| Defense | Initial level 20 | Trial level 1 | Trial level 10 | Trial level 20 | Trial extra points to 70 |
| --- | ---: | ---: | ---: | ---: | ---: |
| Dodge | 38.81 | 10 | 24.21 | 39.21 | 30.79 |
| Parry | 8.56 | 1.30 | 15.16 | 34.26 | 35.74 |
| Shielded Block | 30 | 21 | 30 | 40 | 30 |

With [half Accuracy influence](Derived-Stats.md#accuracy-influence) against 20 Accuracy, initial Parry still falls to zero. Trial level 20 chances with a 40% limit are 29.21%, 24.26% and 40% when each roll is reached. Check early Parry viability separately.

**Open cap comparison.** Model each soft cap as a limit for ordinary permanent sources in this test. Compare a 40% starting limit plus a 30-point passive against 40% plus 15 from proficiency and 15 from the passive. At 65 earned Dodge against 20 Accuracy, the first gives 30% without the passive and 55% with it. The second gives 45% and 55% at full proficiency. Neither passive grants actual chance. Neither changes the trial level 20 results without extra bonuses. A specialist needs over 60 earned Dodge and a cap above 60 to dodge more than half these attacks. Check real affix budgets and threat costs before choosing limits. No new caps or gear bonuses are adopted.

## Base chance and leveling gear

**Definition.** Base chance is the level-one starting chance and how it changes with inherent attributes alone. Exclude proficiency bonuses, armor, equipment, purchased passives, buffs, caps and opposing Accuracy. Show those contributions separately. The earlier level-one trial includes other sources.

**Exploratory.** Try one percentage point of Dodge per AGI and one of Parry per DEX. Try 5% innate Block. STR affects the amount blocked. At the Reference recruit’s 9 AGI and 6 DEX this gives 9%, 6% and 5%. Each starting attribute ranges from 3 to 10. This candidate replaces the earlier scaling only within this test.

**Provisional direction.** Let proficiency raise the ordinary soft cap. Include gear acquired throughout leveling when judging when a [mastery purchase](Abilities-&-Spells.md#defensive-masteries) helps. The split and gear system remain open.

Use the same separate careers above. Add one point per defensive skill level after the first, another half point per Light Armor level after the first for Dodge, and 15 points for the shield package only on Block. This tests a stronger Dodge practice bonus than the previous trial. Model the ordinary threshold rising linearly from 40% to 55% over skill levels 1–20. Compare the first level reaching it with three hypothetical net equipment bonuses to one defense at a time. Each column adds the indicated points times levels gained. These are sensitivity tests, not assumed drops.

| Defense | No extra gear | +1 per level | +2 per level |
| --- | ---: | ---: | ---: |
| Dodge | Beyond test | 15 | 11 |
| Parry | Beyond test | Beyond test | 14 |
| Shielded Block | Beyond test | 18 | 11 |

No mastery purchase was assumed. At level 20 the middle scenario earns 66.71%, 52.26% and 58% respectively before limits and Accuracy. Raising a cap to 70% alone would leave all three below 70%. Revisit with real affixes and variable practice histories before assigning purchase levels or bonuses.
