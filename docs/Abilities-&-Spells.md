[Home](Home.md) > [Abilities & Spells](Abilities-&-Spells.md)

# Abilities & Spells

This page defines executable actions and spells. Unlike [Skills & Proficiencies](Skills-&-Proficiencies.md) (which represent broad training), Abilities are specific moves (e.g., *Strong Strike, Fireball, Mending Light*). Their power scales with the character's Stats, Gear, and the level of the associated Skill. The authored catalog, including V1 prototype test data, lives in [Ability List](Ability-List.md).

## Known, Not Equipped

Revealed choices remain discoverable. Purchased abilities stay known until [refunded](#skill-point-refunds). There is no equipping of abilities: the 10-slot hotbar is purely a quick-access convenience for real-time play, and every known ability remains usable at any time through the Pause Menu Command Menu (see [Classless Characters](Classless-Characters.md)). Learning, hotbar placement, and combat legality are separate concerns.

Paired choices determine purchase order. Buying one leaves the other available for a later purchase.

## Discovery & Default Spells

- **Level 1 starting function:** Skills should provide an already-known starting ability or appropriate basic function that enables use and Skill XP gain. Each character skill needs a way to earn its first level through use before any purchase. The way a skill earns [XP](Skill-XP.md) determines whether it needs a dedicated action. Player and Hub crafting skills follow this purpose through their own operations or meta passives, without inventing character combat casts.
- **Armor and equipment-based support skills:** Qualifying combat actions with the relevant gear or stance provide the starting function for armor, Dual Wield, Two-Handed, Shield and Fencer. Move their dedicated active abilities into the ten purchase options. Wearing equipment while idle grants no combat XP. [V1 test access](Ability-List.md) remains separate. Focus needs a decision on qualifying casts and weapon actions.
- **Utility skills — provisional:** Give each a free introductory action where necessary. A basic field interaction may suffice if it reliably earns skill XP. Review each individually.
- **Martial/Utility Discovery:** Reaching specific milestones in a Skill *reveals* new Abilities in the character's sheet, making them available to learn. The character has proven they understand the physical concepts required to execute the skill.
- **Universal Martial Baseline:** Every weapon skill (melee and ranged) grants **Strong Strike** at Skill Level 1: a guaranteed-hit, 1.2× damage modifier applied to the next auto-attack. It works for both melee and ranged weapons. It uses the single pending-modifier/reservation lifecycle in [Combat Timing & Actions](Combat-Timing-&-Actions.md) and earns the common GCD ability award on consumption through normal [Skill XP](Skill-XP.md) hand shares, alongside normal auto-attack XP. Thematic per-weapon upgrades arrive at later thresholds (see [Ability List](Ability-List.md)).
- **Universal Starting Spells:** Every recruit begins knowing the Level 1 default spell of every magic skill, so a recruit can practice any school immediately. Keep a distinct starter per school so the spell identifies the intended school without splitting credit or requiring an early specialization choice. Detailed XP routing remains open.
- **Magic Defaults & Cantrip Guideline:** Each school provides at least one such free default spell. This default spell should be designed as a low-mana-cost filler.
  - For *damage-themed* magic schools (e.g., Fire, Frost), this default spell is a damaging cantrip.
  - For *healing-themed* magic schools (e.g., Light, Nature), this default spell is a low-capacity, low-mana-cost heal or Heal-over-Time (HoT).
  - This gives staff (melee magic weapon) users a reason and a means to cast from range, and gives all casters a cheap filler between high-cost casts.

## Threshold Choice Structure

**Confirmed character skill structure.** Each character skill has a free level 1 starting ability or basic function, then **ten purchasable options in five pairs**. The first pair appears at skill level 2 and the fifth at [mastery](Skills-&-Proficiencies.md#skill-caps-and-thresholds). This keeps the same breadth of choices across disciplines and lets characters practice before spending points. Later threshold values remain open.

Count the [starting function](#discovery--default-spells) separately. Strong Strike is one shared action across weapon skills. A new weapon does not grant another copy. Each school’s default spell is already known to recruits. Neither starter access nor automatic proficiency bonuses consume purchase slots. A later purchasable upgrade counts as one option. This is a full-game target. The [prototype catalog](Ability-List.md) remains limited. Whether player-owned and Hub crafting skills use the same count is open.

The XP-proportional point draft below describes ordinary progression. [Diminishing mastery](Skills-&-Proficiencies.md#skill-caps-and-thresholds) requires a separate post-cap adjustment whose formula is open.

- Skill thresholds reveal abilities **in pairs**, offering a choice of what to purchase first. Apply this structure to every skill where practical, including player-owned skills and Hub crafting skills.
- Character skills begin purchased choices at **Skill Level 2** after their level 1 starting ability or function. Numeric thresholds for player and Hub skills remain to be authored. Introduce meaningful choices at the first purchased threshold rather than several automatic progression unlocks first.
- A pair can offer an **Active ability**, a **Passive ability**, or — at thresholds beyond Level 2 — an **upgrade or modified version of a starting function**, as appropriate to that skill. Player skill abilities remain meta progression passives.
- Choices determine learning order, not permanent exclusion. **Every ability must remain learnable**, subject to its availability requirements and Skill Point cost. Buying one member of a pair does not lock the other.
- At Skill Level 2 specifically, **Strong Strike upgrades are excluded** from the choice pool.

**Cap-increase progression:** Abilities whose only benefit is raising a stat cap belong later in progression, when approaching that cap is relevant. Raising a cap does not raise the underlying stat. An ability that also directly increases the affected stat can be appropriate earlier because it has immediate value; placement and magnitude still require tuning. Existing early cap components in Parry Mastery and Evasion Mastery need review under this rule. A counter-attack or movement bonus is a separate useful effect, not a direct increase to Parry or Dodge chance. No replacement threshold or new chance bonus is selected here.

**Confirmed character purchase rule.** The associated skill level is the only unlock requirement. Once revealed, either option can be bought for its listed price, even as the first purchase in that tree. No earlier purchase, minimum tree spend or other skill is required. Training continues without purchases. Equipment and combat conditions still govern use. Design upgrades around free functions or make them independently usable so a refund cannot strand a later purchase.

## Skill Points

**Confirmed direction.** A dedicated specialist should eventually be able to purchase all ten options in a skill tree. The character’s total Skill Point budget covers both spent and unspent points. The ten hotbar slots provide shortcuts. The paused Command Menu keeps learned actions accessible beyond those slots, subject to normal use requirements.

**Provisional balance target.** Test a maximum budget that pays for roughly 30 purchases across three fully revealed trees, including actives and passives. Free starting functions are excluded. Prices vary by tier, so the number of purchases can vary. Characters may spread points across more trees. Tune the maximum and the time to reach it separately from [endgame entry](Skills-&-Proficiencies.md#skill-caps-and-thresholds).

Abilities are acquired through discovery and deliberate purchases. Skill Points are the currency previously called Ability Points; they are not a second currency.

- Skill Points are **general-use per owner**: an owner can spend their pool across their own skills rather than maintaining a currency for each skill.
- Each character has a separate pool. One character cannot spend another character's points. Player-owned skills use the player's pool; Hub crafting skill purchases use the relevant NPC owner's pool. Points are not shared across these owners.
- Character Skill Point rewards use the draft skill-level-up scale below. Eligibility for starting, bought, and idle-trained levels remains open; player and Hub point sources need their own specification. No additional general-character-level point award is selected here.
- Learning an available ability or purchasing an upgrade costs Skill Points, except for explicitly granted starting abilities. Purchases encourage reading tooltips and weighing options.
- The rate of point income relative to ability availability is **not determined**. Discovery determines eligibility. The point budget limits which eligible options a character can buy.

### Draft Skill Point Reward Scale — Requires Testing

**Status: DRAFT FOR TESTING.** Scale the point credit for a qualifying skill level-up in proportion to that level's XP cost. A flat one-point-per-level reward favors cheaper early levels for equal completed-level XP investment; it is retained as design history, not a competing baseline that must be vindicated or retested before changing it.

```text
point_credit = completed_level_xp_cost / xp_per_skill_point
available_credit = owner_point_remainder + point_credit
skill_points_awarded = floor(available_credit)
owner_point_remainder = available_credit - skill_points_awarded
```

- `completed_level_xp_cost` is the incremental XP requirement for the transition just completed, not cumulative lifetime XP and not the character's general level. Use the skill XP actually allocated after hand/armor sharing; do not credit every recipient with the original unsplit action budget. If one award crosses multiple levels, account for each completed transition once and retain overflow XP in the skill.
- `xp_per_skill_point` is a shared tuning constant for character skills, initially equal to the common XP cost of Skill Level 1 → 2. This makes that first qualifying transition worth **1 point**. Do not use a separate divisor per skill or introduce separate weapon XP-cost curves.
- `owner_point_remainder` starts at 0 and retains fractional credit in the same owner's general-use pool across their skills. Only whole points are spendable. Never round each level independently, discard fractions when switching skills, or share credit between characters/player/Hub owners.
- Point rewards occur on qualifying **skill level-ups**, not every XP-bearing action. Partial progress toward unfinished levels has not yet awarded points. Starting/free levels do not automatically qualify under this draft; eligibility for those, bought levels, and idle training remains explicitly unresolved.
- [Ability prices](#ability-pricing) and availability thresholds govern purchases. Skill XP and levels advance independently of purchases.
- This draft scales **spendable Skill Points only**. Permanent growth separately uses the agreed XP-cost-weighted contribution rule in [Core Stats & Progression](Core-Stats-&-Progression.md), with its own strength coefficient. Point rounding, purchases, and point conversion rates do not determine training contributions.

**Illustration only:** If the first transition costs 100 XP, use 100 XP per point. Four completed transitions costing 100 XP each award 4 points in total; one completed transition costing 400 XP awards 4 points. A 150-XP transition grants 1.5 point credit; carrying the fraction across two such transitions awards 3 whole points in total, not 2. These are demonstration values, not an authored XP curve.

**Mathematical scope:** Starting from zero credit, total points equal `floor(sum(completed qualifying level costs) / xp_per_skill_point)`. This removes the flat-reward advantage for equal XP represented by completed levels. It does not guarantee equal point availability at every moment for equal total action XP: a specialist may have more XP tied up in an unfinished expensive level. It also does not balance unresolved melee/magic XP generation or ability prices by itself. See [Tuning & Validation](Tuning-&-Validation.md) for planned checks.

### Ability pricing

**Confirmed direction.** Prices rise across tiers and should reflect how much an ability contributes in play. Consider how often it helps, what it accomplishes and what it costs to use. Include prevention, control and support when comparing choices. Early abilities should remain useful after mastery.

**Confirmed.** Both abilities revealed in a pair cost the same so players can choose based on build fit. If one consistently offers greater value, adjust its effect or move it to a more suitable tier while designing the pair.

**Provisional.** Start both options in each successive pair at 1, 2, 3, 4 and 5 points per ability. This lets the first point buy either level 2 choice. At these prices a complete tree costs 30 points and three cost 90. Use 90 as a test cap and revisit it if prices change.

## Skill Point refunds

**Confirmed.** At the Hub, select one character and refund an individual purchase or choose **Reset All Skill Points** to refund every paid ability and upgrade across that character’s trees. Both options are free. Return exactly the points spent to that character’s available balance. Preserve unspent points, fractional credit, the total earned budget, free starting functions, discoveries, skill levels, XP, training history and permanent attribute growth. Other characters and separate player and Hub pools are unaffected.

Refunded actions become unavailable and refunded passive effects end. Hotbar shortcuts and companion Directives cannot use refunded actions. The choices remain visible for repurchase. This lets players experiment between expeditions while keeping purchases binding for the rest of a run.

**Provisional interface.** Preview the character, points returned and affected shortcuts or Directives before confirming a full reset.

## Mid-Run Leveling

Characters may level up and spend unspent Skill Points at any time, including during an active dungeon expedition, via a sub-menu in the Character Sheet. Refunds and resets require returning to the Hub. This allows players to adapt to dungeon threats on the fly by mastering newly discovered abilities mid-run. It does not override Salvaging's out-of-combat operation restriction or make Hub crafting available in a dungeon.

## Passives

Passive abilities are acquired the same way as active abilities, through discovery and Skill Points. There is no artificial limit to how many passives a character can have; spending their own Skill Points limits acquisition.

## Stack-Consuming Abilities

When authored, these abilities normally consume matching DoT stacks from any source to support cross-compatible builds. Damage depends on the consumed count and the user's applicable stats, not the DoT's damage or its original source's stats. Each ability must specify the affected DoT/category, all-versus-limited consumption, and any source restriction; limited consumption also needs a selection rule across source groups. No specific consumer or damage coefficient is authored yet. See [Status Stacking & Control](Status-Stacking-&-Control.md).

## Related Pages

[Ability List](Ability-List.md), [Ability Tags & Authoring](Ability-Tags-&-Authoring.md), [Skill XP](Skill-XP.md), [Status Stacking & Control](Status-Stacking-&-Control.md)
