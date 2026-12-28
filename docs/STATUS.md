# Classless Dungeon status

[Design index](Home.md) · [Prototype plan](Prototypes.md) · [Open questions](Open-Questions.md)

## V1 — preproduction

The [Recruitment Lab](../tools/recruitment-lab/README.md) is available for comparing growth, training and role assignment. Its sample values remain provisional. The first playable is awaiting scope approval. No Godot implementation yet.

- **Confirmed.** [Combat direction](Design-Principles.md) follows the experience of playing one role in a dungeon party. [Direct control](Classless-Characters.md) stays with the character chosen in the Hub. [Companions](Tactical-Directives.md) run Directive presets from [recruitment](Classless-Characters.md), with matching basic gear. The same rules become editable in V2.
- **Equipment.** [Caster variants](Weapon-Data-Model.md) give support builds a ranged Wand option and place Scepters in the melee mace family. Exact item values and recruit availability remain open.
- **Confirmed.** [Support skills](Skill-List.md#support-skills) now use Two-Handed for 2H weapons. 1H is equipment only. Review [three unassigned abilities](Ability-List.md#3-unassigned-ability-candidates) and test VIT, AGI and stamina changes before assigning replacements.
- **Confirmed.** [Fencer requires a free off-hand](Skill-List.md#fencer-and-focus). A magical Focus supports melee casters. [Fencer balancing](Tuning-&-Validation.md#off-hand-comparison) is deferred.
- **Confirmed.** The [Focus support skill](Skill-List.md#support-skills) uses a fixed growth split across all Focus items. [INT-oriented Staves](Weapon-Data-Model.md#caster-equipment-variants) are confirmed. Monk variants are deferred.
- **Confirmed.** The [default healer](Tactical-Directives.md#default-healer) contributes damage while protecting healing Mana. Thresholds remain open.
- **Confirmed.** [Recruitment](Classless-Characters.md#recruitment-and-starting-roles) starts with attributes. Secondary roles can add variety when several candidates favor the same job.
- **Confirmed.** [Innate combat traits](Classless-Characters.md#innate-combat-traits) give each adventurer one situational benefit. The candidate list is provisional.
- **Deferred.** [Multi-group raids](Dungeon-&-Mission-Design.md#multi-group-raids) remain an idea for later review.
- **Working direction.** Share [character XP](Core-Stats-&-Progression.md#character-xp) across the deployed party to allow catch-up. Combat [Skill XP](Skill-XP.md) stays individual and use-based.
- **Confirmed.** Character level gains award [Ability Points](Abilities-&-Spells.md#ability-points). Skill levels reveal purchases or grant automatic passive benefits. [Passive-only skills](Core-Stats-&-Progression.md#permanent-training-contribution--agreed-rule) normally grant no permanent attribute growth.
- **Confirmed direction.** [Diminishing mastery](Skills-&-Proficiencies.md#skill-caps-and-thresholds) continues past the final ability reveal. The [50/50 weapon and support split](Skill-XP.md#hand-share-xp) is confirmed. Support thresholds come first for the middle three pairs. Use [equal prices within each pair and escalating prices across tiers](Abilities-&-Spells.md#ability-pricing). Only the associated skill level gates [purchase eligibility](Abilities-&-Spells.md#threshold-choice-structure). A [Leadership concept](Skill-List.md#possible-additional-skills) is deferred for discussion. Next [test the provisional character award schedule](Tuning-&-Validation.md#ability-point-validation) against reveal timing and the provisional entry target. [Additional skills](Skill-List.md#possible-additional-skills) remain open. [Ability Point refunds](Abilities-&-Spells.md#ability-point-refunds) are free at the Hub, individually or for all purchases on one character. Level 20 is a provisional V1 candidate for both soft caps. Each purchase tree has a [free starting function and five purchase pairs](Abilities-&-Spells.md#threshold-choice-structure). See [starting functions by skill type](Abilities-&-Spells.md#discovery--default-spells). Verify fresh tank threat before purchased abilities, Focus XP and introductory utility actions. Exact intermediate levels remain provisional.
- **Recruitment.** [Hires](Classless-Characters.md#recruit-experience) share one character level at the same progression benchmark. Choose equipment before generating equal-budget training histories with varied timing. Unspent points remain provisional. The [tutorial](Classless-Characters.md#opening-party-progression) recommends an optional [Shield Taunt](Threat-&-Targeting.md#early-threat-access). The [first Shield pair](Ability-List.md#4-shield-support) is confirmed. Shield Charge moves to a later tier.
- **Recruitment decisions.** Define [recruit quality](Open-Questions.md#equipment-access-and-recruitment--direction-established) and the starting stat budget. Review role fit and loadouts. Then settle the [first encounter](Prototypes.md) and review [ability specifications](Ability-Tag-Assignments.md) before building.
- **Provisional.** The [global cooldown](Combat-Timing-&-Actions.md) remains 1.2 seconds pending discussion. Compare pacing while playing a single character.
- **Known gaps.** [Enemy fixtures](Enemy-Catalog.md) lack full numbers. [Threat](Threat-&-Targeting.md) grace refresh and interrupt delivery are open. The [seed affixes](Affixes-&-Modularity.md) provide no eligible Minor for T1 armor or jewelry under the [loot budget](Loot-Generation.md).
- **Deferred goal.** Revisit a web theorycrafting tool inspired by GrimTools once classless build rules stabilize. A possible first test is comparing one build’s derived stats in the game and browser using the same versioned data. Scope, hosting and implementation remain open.

## Documentation and verification

Use this repository’s docs as the source of truth. Record each agreed decision and its reason on one owner page. Link related pages and distinguish confirmed, provisional, open and deferred work. Review changed pages, links and dependencies with every commit. Audit the full set at major milestones and every 20 commits, counting from the last audited revision using Git history.

Migration source and last wiki revision reviewed: `afd3b990ce81d574d636a856da8e15b470f42d09`. All 63 source pages were carried over with relative links. The prior wiki audit history is retained in [Open Questions](Open-Questions.md).

Last audited repository commit: `dd9f64358041f2e0632c835600acd7ae21d713d9`. Run `git rev-list --count dd9f643..HEAD` for the current interval.

The 20-commit audit from `b7ccb57` through `dd9f643` checked all 64 docs pages, 1,060 local links across the docs and READMEs, and the 20 changed pages against their related rules. Nine legacy navigation stubs and the wiki sidebar remain for compatibility. E21 now reflects the Recruitment Lab. Reference, population and mock rendering tests passed. Shield Taunt placement and equipment requirements were open at that checkpoint.
