[Home](Home.md) > [Abilities & Spells](Abilities-&-Spells.md)

# Abilities & Spells

This page defines executable actions and spells. Unlike [Skills & Proficiencies](Skills-&-Proficiencies.md) (which represent broad training), Abilities are specific moves (e.g., *Strong Strike, Fireball, Mending Light*). Their power scales with the character's Stats, Gear, and the level of the associated Skill. The authored catalog, including V1 prototype test data, lives in [Ability List](Ability-List.md).

## Known, Not Equipped

Revealed choices remain discoverable. Purchased abilities stay known until [refunded](#ability-point-refunds). There is no equipping of abilities: the 10-slot hotbar is purely a quick-access convenience for real-time play, and every known ability remains usable at any time through the Pause Menu Command Menu (see [Classless Characters](Classless-Characters.md)). Learning, hotbar placement, and combat legality are separate concerns.

Paired choices determine purchase order. Buying one leaves the other available for a later purchase.

## Discovery & Default Spells

- **Level 1 starting function:** Skills should provide an already-known starting ability or appropriate basic function that enables use and Skill XP gain. Each character skill needs a way to earn its first level through use before any purchase. The way a skill earns [XP](Skill-XP.md) determines whether it needs a dedicated action. Player and Hub crafting skills follow this purpose through their own operations or meta passives, without inventing character combat casts.
- **Armor and equipment-based support skills:** Qualifying combat actions with the relevant gear or stance provide the starting function for armor, Dual Wield, Two-Handed, Shield and Fencer. Move their dedicated active abilities into the ten purchase options. Wearing equipment while idle grants no combat XP. [V1 test access](Ability-List.md) remains separate. Test [casting with a Focus](Skill-XP.md#casting-with-a-focus) from the first spell.
- **Utility skills — provisional:** Give each a free introductory action where necessary. A basic field interaction may suffice if it reliably earns skill XP. Review each individually.
- **Martial/Utility Discovery.** Skill milestones unlock purchase eligibility. The [Character Sheet](Interface-Design.md#skills--abilities) shows authored options from level one. References to reveals in progression rules mean purchase unlocks.
- **Universal Weapon Baseline:** Every weapon skill (melee and ranged, including magical weapons) grants **Strong Strike** at Skill Level 1: a guaranteed-hit, 1.2× damage modifier applied to the next auto-attack. Its [weapon compatibility](Ability-List.md#strong-strike) includes Wand attacks; ordinary spell casts are separate. It uses the single pending-modifier/reservation lifecycle in [Combat Timing & Actions](Combat-Timing-&-Actions.md) and earns the common GCD ability award on consumption through normal [Skill XP](Skill-XP.md) hand shares, alongside normal auto-attack XP. Thematic per-weapon upgrades arrive at later thresholds (see [Ability List](Ability-List.md)).
- **Universal Starting Spells:** Every recruit begins knowing the Level 1 default spell of every magic skill, so a recruit can practice any school immediately. Keep a distinct starter per school so the spell identifies the intended school without splitting credit or requiring an early specialization choice. Detailed XP routing remains open.
- **Magic Defaults & Cantrip Guideline:** Each school provides at least one such free default spell. This default spell should be designed as a low-mana-cost filler.
  - For *damage-themed* magic schools (e.g., Fire, Frost), this default spell is a damaging cantrip.
  - For *healing-themed* magic schools (e.g., Light, Nature), this default spell is a low-capacity, low-mana-cost heal or Heal-over-Time (HoT).
  - This gives staff (melee magic weapon) users a reason and a means to cast from range, and gives all casters a cheap filler between high-cost casts.

## Threshold Choice Structure

**Confirmed character skill structure.** Each character skill with a purchase tree has a free level 1 starting ability or basic function, then **ten purchasable options in five pairs**. The first pair appears at skill level 2 and the fifth at [mastery](Skills-&-Proficiencies.md#skill-caps-and-thresholds). This keeps purchase trees consistent and lets characters practice before spending points. Later threshold values remain open.

Count the [starting function](#discovery--default-spells) separately. Strong Strike is one shared action across weapon skills. A new weapon does not grant another copy. Each school’s default spell is already known to recruits. Neither starter access nor automatic proficiency bonuses consume purchase slots. A later purchasable upgrade counts as one option. This is a full-game target. The [prototype catalog](Ability-List.md) remains limited. Whether player-owned and Hub crafting skills use the same count is open.

**Automatic passive skills.** A character skill can grant a bonus directly through practice without a purchase tree. Its qualifying activity supplies the starting function. It needs no ability pairs, hotbar slots or point purchases. This keeps the skill catalog expandable without adding ten purchases per new discipline. See [possible additional skills](Skill-List.md#possible-additional-skills).

- Skill thresholds reveal abilities **in pairs**, offering a choice of what to purchase first. Apply this structure to skills with purchases where practical, including player-owned skills and Hub crafting skills.
- Character purchase trees begin their choices at **Skill Level 2** after their level 1 starting ability or function. Numeric thresholds for player and Hub skills remain to be authored. Introduce meaningful choices at the first purchased threshold rather than several automatic progression unlocks first.
- A pair can offer an **Active ability**, a **Passive ability**, or — at thresholds beyond Level 2 — an **upgrade or modified version of a starting function**, as appropriate to that skill. Player skill abilities remain meta progression passives.
- Choices determine learning order, not permanent exclusion. **Every ability must remain learnable**, subject to its availability requirements and Ability Point cost. Buying one member of a pair does not lock the other.
- At Skill Level 2 specifically, **Strong Strike upgrades are excluded** from the choice pool.

### Defensive masteries

**Confirmed.** A character may buy and benefit from all three defensive mastery passives for Dodge, Parry and Block. Each requires its own skill qualification and Ability Point purchase. A dodge tank can invest in backup defenses without losing access to Dodge mastery. These purchases are separate from automatic skill proficiency benefits.

**Confirmed gearing target.** A specialist who buys a cap increase should be able to reach that raised soft cap with a focused build. Some specializations may need targeted endgame drops. Avoid assuming either immediate attainment at endgame entry or a perfect set of gear. Check [threat management](Threat-&-Targeting.md#tank-priorities) when investing in all three.

**Open.** Review the two existing cap increases and the proposed Block mastery together. Test whether a dedicated dodge tank can exceed 50% effective Dodge against representative endgame attackers. Compare closer soft caps against the [current tuning baseline](Derived-Stats.md). Account for Accuracy, attack eligibility, partial Block mitigation and the cost of reaching all three caps. Exact caps, costs and skill requirements remain open.

**Cap-increase progression:** Abilities whose only benefit is raising a stat cap belong later in progression, when approaching that cap is relevant. Raising a cap does not raise the underlying stat. An ability that also directly increases the affected stat can be appropriate earlier because it has immediate value; placement and magnitude still require tuning. Existing early cap components in Parry Mastery and Evasion Mastery need review under this rule. A counter-attack or movement bonus is a separate useful effect, not a direct increase to Parry or Dodge chance. No replacement threshold or new chance bonus is selected here.

**Confirmed character purchase rule.** The associated skill level is the only unlock requirement. Once revealed, either option can be bought for its listed price, even as the first purchase in that tree. No earlier purchase, minimum tree spend or other skill is required. Training continues without purchases. Equipment and combat conditions still govern use. Design upgrades around free functions or make them independently usable so a refund cannot strand a later purchase.

## Ability Points

**Confirmed direction.** A dedicated specialist should eventually be able to purchase all ten options in a skill tree. The character’s total Ability Point budget covers both spent and unspent points. The ten hotbar slots provide shortcuts. The paused Command Menu keeps learned actions accessible beyond those slots, subject to normal use requirements.

**Provisional balance target.** Test a maximum budget that pays for roughly 30 purchases across three fully revealed trees, including actives and passives. Free starting functions are excluded. Prices vary by tier, so the number of purchases can vary. Characters may spread points across more trees. Tune the maximum and the time to reach it separately from [endgame entry](Skills-&-Proficiencies.md#skill-caps-and-thresholds).

**Confirmed income.** Each character level gained awards that character Ability Points up to the budget cap. Characters can bank them across levels. Skill levels unlock their own purchase options or improve automatic bonuses. No skill level grants currency, whether earned in combat, in the field, through idle training or bought at the Hub. Training several skills in one action therefore cannot multiply purchasing power.

- Ability Points are **general-use per owner**: an owner can spend their pool across their own skills rather than maintaining a currency for each skill.
- Each character has a separate pool. One character cannot spend another character's points. Player-owned skills use the player's pool; Hub crafting skill purchases use the relevant NPC owner's pool. Points are not shared across these owners.
- **Provisional character schedule.** Start with 3 Ability Points at level 1 and add 3 per subsequent character level. Total earned, including spent points, is `min(3 × character_level, 90)`. This gives 60 at level 20 and reaches the cap at level 30. The simple schedule approximates the endgame target without tying income to the skill catalog.
- **Open tuning.** Review recruit initialization and the pace from endgame entry to the cap. Character level awards apply only to character pools. Player-owned and Hub skills retain separate income rules to be designed.
- Learning an available ability or purchasing an upgrade costs Ability Points, except for explicitly granted starting abilities. Purchases encourage reading tooltips and weighing options.
- Test the award schedule against actual reveal timing. Discovery determines eligibility. The point budget limits which eligible options a character can buy.

See [character XP and growth](Core-Stats-&-Progression.md#character-xp) for leveling and permanent training contributions. Award points once for each character level crossed, including when a single award grants several levels. Refunds return existing points without increasing the earned budget.

### Ability pricing

**Confirmed direction.** Prices rise across tiers and should reflect how much an ability contributes in play. Consider how often it helps, what it accomplishes and what it costs to use. Include prevention, control and support when comparing choices. Early abilities should remain useful after mastery.

**Confirmed.** Both abilities revealed in a pair cost the same so players can choose based on build fit. If one consistently offers greater value, adjust its effect or move it to a more suitable tier while designing the pair.

**Provisional.** Start both options in each successive pair at 1, 2, 3, 4 and 5 points per ability. This lets the first point buy either level 2 choice. At these prices a complete tree costs 30 points and three cost 90. Use 90 as a test cap and revisit it if prices change.

## Ability Point refunds

**Confirmed.** At the Hub, select one character and refund an individual purchase or choose **Reset All Ability Points** to refund every paid ability and upgrade across that character’s trees. Both options are free. Return exactly the points spent to that character’s available balance. Preserve unspent points, automatic skill bonuses, the total earned budget, free starting functions, discoveries, skill levels, XP, training history and permanent attribute growth. Other characters and separate player and Hub pools are unaffected.

Refunded actions become unavailable and refunded passive effects end. Hotbar shortcuts and companion Directives cannot use refunded actions. The choices remain visible for repurchase. This lets players experiment between expeditions while keeping purchases binding for the rest of a run.

**Provisional interface.** Preview the character, points returned and affected shortcuts or Directives before confirming a full reset.

## Mid-Run Leveling

Characters may level up and spend unspent Ability Points at any time, including during an active dungeon expedition, via a sub-menu in the Character Sheet. Refunds and resets require returning to the Hub. This allows players to adapt to dungeon threats on the fly by mastering newly discovered abilities mid-run. It does not override Salvaging's out-of-combat operation restriction or make Hub crafting available in a dungeon.

## Passives

Purchasable passive abilities are acquired the same way as active abilities, through discovery and Ability Points. There is no artificial limit to how many passives a character can have; spending their own Ability Points limits acquisition.

## Stack-Consuming Abilities

When authored, these abilities normally consume matching DoT stacks from any source to support cross-compatible builds. Damage depends on the consumed count and the user's applicable stats, not the DoT's damage or its original source's stats. Each ability must specify the affected DoT/category, all-versus-limited consumption, and any source restriction; limited consumption also needs a selection rule across source groups. No specific consumer or damage coefficient is authored yet. See [Status Stacking & Control](Status-Stacking-&-Control.md).

## Related Pages

[Ability List](Ability-List.md), [Ability Tags & Authoring](Ability-Tags-&-Authoring.md), [Skill XP](Skill-XP.md), [Status Stacking & Control](Status-Stacking-&-Control.md)
