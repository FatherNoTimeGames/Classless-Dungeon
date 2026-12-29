[Home](Home.md) > [Ability Tags & Authoring](Ability-Tags-&-Authoring.md)

# Ability Tags & Authoring

This page owns tag roles, category matching, tooltip vocabulary, and the separation of discovery, legality, affix matching, and XP routing. Exact implementation field names remain open.

## Unlock Skill, Equipment Legality, and XP Routing

These are separate authored properties. An ability's discovery skill determines how it becomes available; equipment requirements determine whether the character may perform it; XP routing determines what that action trains.

**Confirmed weapon XP rule:** When a qualifying weapon ability is cross-compatible, it trains the equipped weapon skills rather than its discovery skill. An ability learned through Axe but performed with a Sword trains the Sword configuration. [Hand Share XP](Skill-XP.md#hand-share-xp) determines weapon/support allocation.

**Agreed authoring approach:** Use tags with explicit roles, exposed through labeled Godot Inspector fields and dropdowns. Tags can be generated or selected through those fields; routine authoring should not require memorizing tag syntax. Numeric requirements such as a skill-level threshold also have an explicit value field.

| Authored property | Example | Purpose |
| --- | --- | --- |
| Unlock skill and threshold | Axe, level threshold | How the ability is discovered. |
| Equipment requirements | Melee weapon | Which equipment can legally perform it. |
| XP category / routing | Weapon / equipped hands | Which skills the qualifying action trains. |
| Effect categories | Physical, Slash, Damage | Mitigation, effect queries, and matching. |
| Target traits and conditional outcomes | Undead: every Light heal deals Holy damage using 70 WIS / 30 INT | How an actor trait changes the resolved effect. Scaling and damage classification remain separate; see [Healing & Undead](Healing-&-Undead.md). |
| Ability skill-scope identity | Axe | Which skill-scoped ability affixes match. |
| Resolution policy | Guaranteed hit / Unavoidable / Unblockable | Which defensive checks the executed attack bypasses. |
| Action kind, delivery, and target shape | Passive; next-attack modifier; projectile; ground area | How the ability operates; these are separate from skill identity and damage classification. |
| Timing and trigger rules | GCD policy, personal cooldown, on-Parry trigger | When the action or child effect executes; no timing exception follows from its skill tag alone. |

**Timed-spell authoring:** Default to the [confirmed cast locks](Combat-Timing-&-Actions.md#cast-bars--casting-states) and [Mana reservation](Resources.md#timed-spell-reservations). Explicitly declare movement or auto-attack exceptions. Future channelled effects require their own delivery and cost boundaries.

**Next-attack modifier authoring:** Mark the ability as a pending attack modifier and author the eligible consuming attack, reserved resource cost, GCD-on-readiness behavior, and any personal cooldown that begins on consumption. One character has one pending modifier, not stacked modifiers or a future-modifier FIFO. Stun pauses it; explicit cancellation releases its reservation. [Combat Timing & Actions](Combat-Timing-&-Actions.md) and [Resources](Resources.md) own this lifecycle. Strong Strike's two XP budgets are paid on consumption per [Skill XP](Skill-XP.md), not copied from its discovery identity or paid when merely readied.

**Agreed borrowed-ability affix rule:** An item that boosts Axe abilities affects an Axe ability performed with a Sword. The ability retains its authored Axe identity for that affix match, while the weapon action trains the equipped Sword configuration. Merely wielding a Sword does not rewrite the ability's skill-scope tags. Discovery, legality, affix matching, and XP routing must remain independently interpretable.

Exact Resource-field names, completion of the tag registry, requirement-combination syntax, and validation messages remain implementation work. The resolution vocabulary below is defined for documentation and future authoring. Do not use one origin-skill tag to silently impose a weapon restriction or redirect XP. Magic and utility XP routing remain separate design work.

## Attack Resolution Vocabulary

These are engine-facing resolution tags/policies, separate from affix scope tags. Their meanings are defined by [Combat Resolution](Combat-Resolution.md); capitalization in older notes does not create a second tag.

| Internal name | Bypassed checks | Required player wording |
| --- | --- | --- |
| `guaranteed_hit` | Accuracy/Dodge hit roll, Parry, Block | "Guaranteed hit. Cannot miss, be dodged, parried, or blocked." |
| `unavoidable` | Accuracy/Dodge hit roll only | "Cannot miss or be dodged. Can still be parried or blocked." |
| `unblockable` | Block only | "Cannot be blocked." |

The ordinary 5–95% hit clamp applies only when the ordinary hit roll is used. A generic tooltip label such as "Unavoidable" is insufficient: each ability must spell out its defensive bypasses. No hit guarantee implies guaranteed damage amount, critical outcome, status application, or freedom from execution requirements. Damage mitigation and status immunities remain separate rules.

**Existing-content migration:** Strong Strike uses `guaranteed_hit`. Magma Fissure was explicitly authored to bypass Dodge/Parry/Block; its metadata changes from the old `Unavoidable` label to `guaranteed_hit` to preserve that behavior. Its tooltip states all three bypasses. Do not silently weaken it when narrowing the meaning of `unavoidable`.

## Existing Ability Coverage and Authoring Checks

[Ability Tag Assignments](Ability-Tag-Assignments.md) maps every current catalog entry, its documented effect categories, resolution policy, and unresolved fields. The map is documentation, not a claim that Resource assets or runtime code exist. Unknown fields remain explicitly unassigned rather than guessed from names or discovery skills.

For an authored ability, review these separately:

1. Discovery threshold, purchase cost, and skill-scoped affix identity.
2. Equipment legality, target/range requirements, action kind, delivery, and area shape.
3. Resource costs, GCD/personal cooldown rules, cast/channel duration, and trigger conditions.
4. Each direct or child effect's function, damage classification/type, applied/required statuses, and defensive resolution policy.
5. XP category, recipient routing, and the action boundary for multi-hit, next-attack, periodic, and triggered effects.
6. Tooltip wording, with every bypass stated explicitly and no unsupported promise of guaranteed damage or status success.

Effect-level metadata matters: Severing Arc's direct Slash/Pierce damage is separate from Bleed's Armor-ignoring periodic damage. A passive's counter-attack needs its own effect/resolution/timing/XP definition. An applied Burn tag does not turn every part of the parent ability into periodic damage. A beneficial aura with magic-themed status tags is not itself magic damage.

The canonical **damage classification** values are `physical` and `magical`. In damage-classification fields, the legacy `magic` spelling must normalize to `magical`; the player-facing word remains "magic." Status/dispel category tags are a separate role and do not acquire damage semantics merely by using that word.

Planned authoring validation should reject unknown classification or resolution names, contradictory bypass wording, invalid status references, and missing required damage metadata. It should flag unresolved equipment/XP/timing requirements and unreviewed GCD exceptions before an ability is considered ready. It must not invent missing values or treat a catalog placeholder as complete content.

## Tooltip Bubbles and Engine Tags

Tags are internal metadata. Player-facing text uses natural language.

- The engine may use tags such as `physical`, `magical`, `bleed`, `burn`, `dot`, `sword`, or `fire_magic`.
- Player-facing tooltips use natural language.
- When a word in a tooltip corresponds to an engine tag, the UI highlights that word with a bubble or similar visual marker, similar to how Last Epoch marks interacting terms.
- In this page, square brackets around a word, such as `[Burn]` or `[physical]`, mean “this word would receive the tooltip bubble/highlight in-game.” The brackets are documentation shorthand only.
- Tooltips should not display raw tag syntax, should not show literal brackets, and should not use the word “tag” unless the UI is explicitly in a glossary/tutorial context.

Examples of intended tooltip wording:

- “Consumes `[Bleed]` stacks to deal bonus damage.”
- “Your `[Burn]` effects last longer.”
- “All `[physical]` damage you deal converts to `[magic]` damage.”
- “Your `[Sword]` abilities deal +10% damage.”
- “`[Magic]` damage you deal ignores 10% of the target’s Magic Resistance.”

The engine matches tags; the UI displays their natural-language terms.

## Tag Taxonomy

A block’s `scope_tags` draw from orthogonal axes. A block lists every scope axis it touches. The engine matches an ability, weapon, spell, or periodic effect against all of them using AND logic.

The “Axes Touched” column below is scope only. What a block changes is its effect type, described in the block text and handled by the Effect Library.

### Part A — Axis Reference

| Axis | Scope values | How to read the tooltip wording |
|---|---|---|
| **skill** | character-skill entries in [Skill List](Skill-List.md): sword, axe, club, dagger, polearm, whip, unarmed, staff, bow, crossbow, throwing, wand, shield, focus, fencer, dual_wield, two_handed, heavy_armor, medium_armor, light_armor, fire_magic, frost_magic, lightning_magic, light_magic, nature_magic, shadow_magic, blood_magic, dark_magic, perception, first_aid, beast_taming, stealth | “Your `[Sword]` abilities…” / “Your `[Fire Magic]` abilities…” / “Your `[Heavy Armor]` abilities…” — scoped to one skill line only. Does not touch auto-attacks unless the block explicitly includes them. |
| **damage classification** | physical, magical | “`[Physical]` damage you deal…” / “`[Magic]` damage you deal…” — broad category covering all sources of that classification, including auto-attacks and periodic damage unless explicitly excluded. Conversion effects may change a source’s classification. |
| **damage type** | slash, pierce, blunt, fire, frost, lightning, holy, nature, dark | “`[Slash]` damage you deal…” / “`[Fire]` damage you deal…” — specific damage type. Includes auto-attacks of that type. This axis deliberately crosses the auto-attack boundary for damage bonuses, but never grants status application to auto-attacks unless a signature override exists. |
| **status** | ids/categories from [Status Effects Schema](Status-Effects-Schema.md), for example burn, bleed, poison, stun, marked | As a condition: “Against targets with `[Burn]`…” As an object of apply/consume: “Consumes `[Bleed]` stacks…” / “Your abilities apply `[Poison]` on hit.” Tooltips use natural status names, not raw ids. |
| **function** | damage, heal, buff, debuff, cc, dot, hot, shield, mobility, summon, info, threat, resource, interrupt | “Your heal abilities…” / “Your mobility abilities…” — scoped by what an ability does, across skill lines. Interrupt identifies cast interruption separately from damage or a Stun. Passive stat improvements may use buff function metadata without creating a runtime status. |
| **resource** | stamina, mana, health | “Spells that cost Mana…” / “Abilities that spend Health…” — used as a filter or as the resource being modified. |
| **— global** | no scope tag | Plain statement applying to the character everywhere, such as flat stats, global mitigation, or trigger blocks. Slot restrictions are separate and do not appear here. |

### Part B — Block Catalog

Examples are sorted by tier. Bracketed words indicate tooltip bubble/highlight targets, not literal text.

| Tier | Axes Touched | Example Block |
|---|---|---|
| Minor | skill | “Your `[Shield]` abilities generate +25% Threat.” |
| Minor | skill | “Stamina costs of your `[Sword]` abilities −10%.” |
| Minor | damage type | “`[Slash]` damage you deal +5%.” |
| Minor | damage classification | “`[Physical]` damage you deal +5%.” |
| Minor | status | “Your `[Burn]` effects last +2s.” |
| Minor | function | “Your mobility abilities have 10% less cooldown.” |
| Minor | — global | “+2 DEX.” |
| Minor | — global | “`[Physical]` damage taken −5%.” |
| Major | skill | “Your `[Sword]` abilities deal +10% damage.” |
| Major | skill | “Your `[Fire Magic]` abilities cost 15% less Mana.” |
| Major | skill | “Your `[Heavy Armor]` abilities grant +5% physical damage reduction.” |
| Major | skill, function | “Your `[Light Magic]` heals restore +10% amount.” |
| Major | damage type | “`[Fire]` damage you deal +12%.” |
| Major | damage classification | “`[Magic]` damage you deal +10%.” |
| Major | status | “Against targets with `[Burn]`, damage +15%.” |
| Major | function | “Your heal abilities restore +10% amount.” |
| Major | resource | “Spells that cost Mana have their cooldown reduced 10%.” |
| Major | — global | “Increases Magic Resistance by 8 percentage points.” |
| Signature | skill | “Spend Health instead of Mana for your `[Fire Magic]` abilities.” |
| Signature | damage type | “`[Pierce]` damage you deal ignores 10% of the target’s Armor.” |
| Signature | damage classification | “`[Magic]` damage you deal ignores 10% of the target’s Magic Resistance.” |
| Signature | function | “Your CC abilities +1s duration.” |
| Signature | — global | “On crit, consume all `[Burn]` stacks to deal +200% weapon damage.” |
| Signature | — global | “Your abilities apply `[Poison]` on hit.” |
| Signature | damage classification | “All `[physical]` damage you deal converts to `[magic]` damage.” *(Deferred conceptual example. Not V1 generator content. Requires explicit balancing rules before implementation.)* |

The global resistance example is Warden's Focus: add 8 percentage points to the WIS/Warding blanket Magic Resistance pool. It protects against generic and elemental magic under the shared 75% total caps; the WIS contribution alone caps at 40%. E25 in [Open Questions](Open-Questions.md) records the resolution.

The Burn-consuming Signature is a conceptual scope example. Its retained +200% weapon-damage value needs reconciliation with the consumed-stack-count and user-stat scaling rules in [Status Stacking & Control](Status-Stacking-&-Control.md) before authoring a complete effect. No stack-consuming Signature is added to V1.

## Tooltip Grammar Contract

- “Your `[Skill]` abilities…” → one skill line’s abilities only.
- “`[Type]` damage you deal…” → that specific damage type everywhere, auto-attacks included.
- “`[Physical]` damage you deal…” / “`[Magic]` damage you deal…” → that broad damage classification everywhere, auto-attacks and periodic damage included unless the block explicitly excludes them.
- “Your heal abilities…” / “Your mobility abilities…” → scoped by ability function.
- “Against targets with `[Status]`…” → condition gate.
- “Consumes `[Status]` stacks to [payoff].” → consume effects always state the payoff. A dangling “consume X” is invalid authoring.
- Mitigation blocks read in derived % by default, for example “`[Physical]` damage taken −5%.” The raw input, such as Total Armor Rating, is not placed on the block.
- Derived-stat transparency follows the hover rule in [Derived Stats](Derived-Stats.md): the Character Sheet shows raw inputs such as Total Armor Rating, Dodge %, Magic Resist %, Crit %, Block %, and Block Mitigation. Hover/inspect or controller Details opens the breakdown, formula output, block-added flat %, running total, and cap.
- Tags are internal metadata. Tooltips should not expose raw tag names such as `physical`, `magical`, `bleed`, or `dot`. They should use natural player language: “`[physical]` damage,” “`[Bleed]` stacks,” “`[Burn]` effects,” etc. The engine maps those displayed terms to tags internally.

Multi-axis scope uses AND matching. `[Fire Magic]` skill scope and `[fire]` damage-type scope are distinct and can match different sources. Tooltips express the combined scope in one sentence.
