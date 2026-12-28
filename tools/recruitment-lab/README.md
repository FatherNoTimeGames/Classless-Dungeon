# Recruitment Lab

Open [dist/index.html](dist/index.html) in a browser after downloading the folder. No build, account, internet connection or dependencies are needed for the local copy. On Android use the private hosted copy where available.

## First comparison

1. Start with Veteran vs. prodigy and inspect level 50. The labels describe sample training histories. The first chart compares equal character levels.
2. Choose Equal training. In Veteran head start, give A a ten-level lead. The table compares A at level 11 with B at level 1 and advances both at the same rate.
3. Choose Zero training and compare A against the [verified growth table](../../docs/Core-Stats-&-Progression.md#verified-zero-training-reference). Try the historical formula with zero training to check that both agree.
4. In Recruit pools, change the allowable fit loss with the same seed. Check how often each role appears and how much suitability is sacrificed. Load any two recruits into Growth. Training settings stay in place.

## Model boundaries

[Recruitment and traits](../../docs/Classless-Characters.md) and the [growth rules](../../docs/Core-Stats-&-Progression.md) govern the project. The lab is a design experiment. It converts a budget of completed combat skill XP per general level into fractional normalized units before applying the selected skill split. It does not simulate individual actions, XP allocation between equipment slots, combat power, trait benefits or time to earn levels. See Model notes for distribution and assignment assumptions.

The half-influence curve, numeric training strength, pace, rarity bands, sample characters, role weights, reassignment threshold and equal trait odds are experimental. The historical formula requires separate tuning. No balance rules change on export.

## Verification

From this folder run `node verify.cjs` and `node verify-ui.cjs`. The second test uses mock fields and does not validate browser layout. Source snapshot 0.1 uses project rules through 2f7a09b. Keep dist and tests synchronized with hosted releases.

At strength 0.1 with Sword training, A starts at 6 STR and B at 9. At 3 versus 1 XP units per level A first leads at equal level 53. With one unit each and A ten levels ahead, B first catches A at B level 13. Seed 16 with tiered budgets, 1% prodigy chance and fit loss limit 6 produces 96 hires at 50+ out of 10,000. Mean role count per five rises from 3.367 to 3.6255. Repeat across seeds before judging tuning.
