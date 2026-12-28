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
