[Home](Home.md) > [Affixes & Modularity](Affixes-&-Modularity.md)

# Affixes & Modularity

**Status: STRUCTURE LOCKED.** Numeric block values, tier point costs, set sizes, and example effects are tuning candidates under the [Tuning & Validation](Tuning-&-Validation.md) → Tuning Protocol. The **signature layer** — signature blocks, signature sets, and bespoke items — is locked in structure but **deferred from the V1 generator and prototype**. It remains a manually authored layer outside the generator pool.

Items are assembled from reusable **affix blocks** and an authored shell. Drops randomly select legal components; their values are fixed, without an extra random strength roll. Crafting deterministically produces the selected components/composition. Flat values, percentages, and mechanical effects are all supported. Blocks scope abilities and damage sources by category so synergies emerge across skill lines (see [Skills & Proficiencies](Skills-&-Proficiencies.md) → Cross-Category Synergies). No drop-rate chase is intended.

## Affix Authoring Constraints

The following constraints apply to affix authoring.

- **Blocks scope by tag/category by default.** A block normally reads “your `[Fire Magic]` abilities…”, not “your Fireball…”. Specific-ability targeting exists only as a hand-placed **signature** effect.
- **Borrowed abilities retain their authored skill-scope identity.** A block boosting Axe abilities still affects an Axe ability performed with a Sword when that ability is legally cross-compatible. Its qualifying weapon XP goes to the equipped Sword configuration, not Axe. Equipment requirements, discovery metadata, affix scope, and XP routing are separate roles; see [Abilities & Spells](Abilities-&-Spells.md).
- **Tags are engine-facing, not tooltip-facing.** Tooltips use natural language with bubble-highlighted terms where appropriate.
- **Gear stat bonuses live on blocks, not on item shells.** Armor pieces do not inherently carry stats (see [Armor Data Model](Armor-Data-Model.md)). Weapon shells carry base damage, damage type split, scaling profile, and auto-attack speed, not stat bonuses. The provisional +1…+5 reference values from the Relative Delta Rule are delivered through stat blocks; they are not a permanent magnitude ceiling across progression brackets. See [Tuning & Validation](Tuning-&-Validation.md).
- **Specific elemental resistances live on blocks, passives, or statuses, never inherently on armor shells** (see [Combat Resolution](Combat-Resolution.md) → Defensive Rolls). The engine clamps each element’s total resistance at 75% regardless of stacking.
- **Anti-Crit is inherently an Armor Skill benefit.** It may also appear as a block, but it is not an inherent armor-shell property.
- **Auto-attacks never apply status effects** (see [Weapon Data Model](Weapon-Data-Model.md) → Auto-Attack Rules). Any block granting status application scopes to abilities unless it is a named signature override.
- **Damage classification is separate from damage type.**
  - Physical damage includes Slash, Pierce, and Blunt, and is normally mitigated by Armor.
  - Magical damage includes Fire, Frost, Lightning, Holy, Nature, Dark, and generic magic, and is normally mitigated by Magic Resistance.
  - Magic damage does not interact with Armor unless an effect explicitly changes the damage classification or authors a rare exception.
  - A damage source may have both physical and magical pockets through Split Calculation or authored hybrid damage.
  - Generic magic damage with no specific element is mitigated by blanket Magic Resistance only, capped at 75%. WIS contributes up to 40 percentage points; bonuses such as Warding add to the same blanket pool.
  - Elemental magic damage is mitigated by blanket Magic Resistance plus any specific resistance to that element, subject to the 75% total-element cap.
- **Luck is not currently a damage classification.** LCK affects Critical Strike Chance. A weapon or ability that scales with LCK still deals its authored physical or magical damage unless a future design explicitly changes that.
- **Block effects are structured data, not opaque Callables.** This follows the same rule as [Status Effects Schema](Status-Effects-Schema.md): use enumerated types, registered behaviors, explicit conditions, and structured payloads.
- **Authoring is Inspector-driven.** Blocks and items are `Resource` assets edited in the Godot Inspector, consistent with the artist-first / `TuningConfig` ethos (see [Coding Principles](Coding-Principles.md) and [Tuning & Validation](Tuning-&-Validation.md) → Tuning Protocol). No block logic is hardcoded in gameplay scripts.

## Block Anatomy

A block is a reusable `AffixBlock` Resource. Proposed Inspector field order:

- `id` (StringName): Unique engine identifier.
- `display_name` (String): Player-facing label, for example “Emberbrand.” Plain stat modifiers use their effect text, such as “+4 Strength,” rather than requiring a decorative name. Internal IDs still distinguish authored variants.
- `description` (String): Player-facing tooltip text. This uses natural language. Bracket notation in wiki examples is only documentation shorthand for UI bubbles.
- `tooltip_terms` (Array[TooltipTerm Resource], optional): Maps visible words or phrases to engine tags.
  Example:
  - displayed term: “Bleed” → engine tag: `bleed`
  - displayed term: “Burn” → engine tag: `burn`
  - displayed term: “physical damage” → engine classification: `physical`
  - displayed term: “magic damage” → engine classification: `magical`
  - displayed term: “Sword abilities” → engine skill tag: `sword`

  The UI uses this mapping to decide which words receive the tooltip bubble/highlight. The player does not see raw tag names.
- `icon_reference` (Resource): Small UI glyph for controller-first tooltip scanning.
- `tier` (Enum: Minor / Major / Signature): Power-budget class.
- `scope_tags` (Array[StringName]): What the block applies to. Empty means global.
- `effect_type` (Enum): The category of thing it does. See Effect Library.
- `effect_payload` (Resource): Structured data interpreting `effect_type`. Never a raw Callable.
- `slot_restrictions` (Array[Enum: Any / Weapon / Off-Hand / Head / Chest / Legs / Hands / Boots / Jewelry]): Which item slots may carry this block. Jewelry covers both interchangeable slots, each accepting a Ring or Amulet and drawing from the full affix pool. The former Amulet/Ring labels describe item forms, not separate slot positions. This is an authored guardrail and is not a scope axis.

**Magnitude is fixed per block, not scaled per item.** “+2 DEX” and “+5 DEX” are two distinct authored blocks. This keeps authoring WYSIWYG in the Inspector at the cost of a larger library. Mitigate by authoring only the magnitudes actually needed.

## Stat Variant Progression

Separate progression magnitude from block cost and equipment quality. A stronger stat variant appropriate to a later progression bracket can retain its Minor/Major cost. Quality determines composition budget; magnitude is tuned against expected stats at that progression. An unusually strong effect relative to its contemporaries still needs an appropriate power-budget class.

When party progression advances a stat modifier from +2 to +4, the stronger variant replaces the weaker one in future eligible drops. Discovering the stronger recipe replaces the weaker recipe's crafting output. Existing equipment and already-crafted loose blocks keep their original values; neither discovery nor the drop transition upgrades owned items automatically. Exact thresholds and pool mappings remain to be authored. The example values are illustrative, not a selected stat progression curve.

Recipe progression changes the output reference to a distinct authored variant. Do not implement that unlock by overwriting the older block definition's magnitude and thereby upgrading existing items that reference it.

Straightforward stat recipe upgrades retain ingredient types; quantities remain tunable. Obsolete loose blocks can be recycled toward the new recipe through [Salvaging](Salvaging.md) with generous partial material recovery. Direct block upgrades are not adopted here.

## Per-Item Power Budget

Blocks carry a point cost:

- **Minor = 1 pt**
- **Major = 2 pt**
- **Signature = outside the generator pool**

Each item’s Quality Tier sets a point budget. The generator composes Minor/Major blocks within that budget. Signature blocks are manually authored, attachable to any tier, and consume no budget points. A T1 item may carry a hand-placed signature if intentionally authored.

| Tier | Points | Generator-legal compositions |
|---|---:|---|
| T1 – Starter | 1 | 1 Minor |
| T2 – Standard | 2 | 1 Major · 2 Minor |
| T3 – Refined | 3 | 1 Major + 1 Minor · 3 Minor |
| T4 – Notable | 4 | 2 Major · 1 Major + 2 Minor · 4 Minor |
| T5 – Relic | 5 | 2 Major + 1 Minor · 1 Major + 3 Minor · 5 Minor |

T5’s generator ceiling is 2 Major + 1 Minor. Anything beyond that is a manual signature.

The engine clamps derived values at resolution after applying any explicit ordinary-cap modifiers, while separately declared absolute caps remain firm. Item composition does not bypass those rules. [Derived Stats](Derived-Stats.md) owns the accepted cap precedence; Band Discipline is enforced by the combat engine, not trusted to the authoring tool.

## Effect Library

The `effect_type` enumeration is the taxonomy the block library is built against. `[V1]` marks blocks in the prototype seed.

- **stat_add** — flat Effective-stat bonus.
  *[V1] Keen Edge.*

- **resource_mod** — cost, regeneration, or pool changes, optionally scoped.
  *Deep Well — later.*

- **damage_mod** — flat or percentage damage change, optionally conditional on a status tag or damage classification.
  *[V1] Emberbrand.*

- **mitigation_mod** — armor, resistance, dodge, block, or anti-crit nudges, expressed in player-facing derived % where appropriate.
  *[V1] Warden’s Focus.*

- **status_apply** — grants an ability the power to apply a status on hit. Auto-attack application is a named signature override only.
  *Cinderheart — signature, deferred.*

- **status_interact** — extends, modifies, consumes, or reacts to an existing status. Consume effects must name their payoff.
  *Pyromaniac — later.*

- **trigger** — reactive effect on a combat event such as parry, crit, kill, or low health.
  *Riposte Trainer — signature, deferred.*

- **utility_mod** — movement speed, cast time, specific ability cooldown, or range. Cooldown modifiers target specific ability cooldowns, not the GCD.
  *Swiftfoot — later.*

- **threat_mod** — threat generation, reduction, or scaling, scoped by tag.
  *Cold Commander — later.*

- **info_mod** — Perception/information affordances.
  *Later.*

- **damage_convert** — changes a damage source’s classification or element.
  *Deferred conceptual effect. Not V1 generator content. If implemented later, it must explicitly define scope, resulting classification, resulting element if any, scaling behavior, mitigation behavior, and any balancing reduction.*

## V1 Prototype Seed

The V1 prototype uses generator blocks only. The signature layer is deferred entirely from V1.

| Block | Tier | Source | Axes | Effect | Text |
|---|---|---|---|---|---|
| **Keen Edge** | Minor | generator | — global | stat_add | “+2 DEX.” Slot-restricted to weapons. |
| **Emberbrand** | Major | generator | skill: fire_magic | damage_mod | “Your `[Fire Magic]` abilities deal +12% damage.” |
| **Warden’s Focus** | Major | generator | — global | mitigation_mod | “Increases Magic Resistance by 8 percentage points.” Slot-restricted to armor and jewelry. |

Warden's Focus uses `magic_resistance`, operation `add`, value +8 percentage points. It adds to the same blanket pool as WIS and Warding, protecting against elemental and generic magic. WIS contributes up to 40 percentage points; generic resistance and each element's combined blanket + specific resistance cap at 75%. The Major class, generator source, global scope, and armor/jewelry restrictions are unchanged. E25 in [Open Questions](Open-Questions.md) records the resolution.

Keen Edge remains the V1 authoring identifier; ordinary player-facing stat text is “+2 Dexterity.” It does not require a decorative stat-modifier name.

These three exercise:

- stat_add
- damage_mod
- mitigation_mod
- Minor and Major tiers
- slot restrictions
- skill scoping
- global scoping
- derived-% mitigation language

V1 does **not** include:

- signature blocks
- signature sets
- damage conversion
- auto-attack status overrides
- attack-speed blocks
- GCD modifiers

## Bespoke and Signature Layer

Bespoke items and signature sets are the same philosophy at different granularities:

- **Bespoke item:** a hand-authored single item that may fall outside normal block composition.
- **Signature block:** a hand-authored single block outside the generator pool.
- **Signature set:** a hand-authored multi-item set effect outside normal armor-family bonuses. Possible special armor sets, weapon pairs, and jewelry sets are later content considerations; their membership rules and effects remain undesigned.

The generator produces composed items and family sets. The manual layer produces signatures, bespoke items, and signature sets.

This layer is locked in structure but deferred in practice. It is reserved for later bespoke-content development.

## Balance Guardrails

- Every block declares its tier. The point budget is the primary balance lever.
- Caps are enforced at resolution, so no block combination can breach Band Discipline.
- Conditional blocks are budgeted as Major or Signature because conditionality is where authored power hides.
- The Relative Delta Rule governs magnitude at the block's intended progression bracket. Existing targets are roughly 2–5 percentage points of a derived stat or 5–15% of a pool. Review magnitude and cost against contemporary alternatives if an effect is negligible or excessive; a later standard variant does not require a higher cost solely because its number is larger.
- Broad damage conversion is not V1 generator content. If implemented later, it should probably be Signature-only and must include explicit balancing constraints, such as restricted scaling, reduced total damage, authored element behavior, or clear mitigation rules.
- Cooldown modifiers target specific ability cooldowns. Nothing modifies the GCD.
- Attack-speed modifiers are Signature-only.
- Auto-attack status application is Signature-only and manually authored.
- Specific-ability blocks are Signature-only and manually authored.

## Confirmed Decisions

- **Budget:** numeric point budget. Minor = 1 pt, Major = 2 pt. Signature is outside the generator pool.
- **Tags:** merged single `skill` axis. School, weapon, support, and armor all scope the same way.
- **Multi-axis composition:** a block may touch several scope axes. The engine ANDs them.
- **Specific-ability blocks:** Signature-only.
- **Auto-attack status override:** allowed only as a named Signature exception, manually placed.
- **Quality names:** Starter, Standard, Refined, Notable, Relic.
- **Attack speed:** Signature-only.
- **Cooldown modifiers:** specific ability cooldowns only. No GCD modifiers.
- **V1 seed:** three generator blocks only. Signature layer deferred.
- **Damage classification:** physical and magical are broad engine categories. Magic damage does not interact with Armor. Generic magic uses blanket Magic Resistance, capped at 75%; WIS contributes up to 40 percentage points, with blanket bonuses added to the same pool. Elemental magic adds its specific elemental resistance to that pool before applying the 75% total-element cap.
- **Tooltip bubbles:** engine tags map to highlighted natural-language terms in tooltips. The word “tag” is not shown in normal tooltips.
- **Normal family sets:** required family membership on every armor shell, including T0; armor-only bonuses at 2/3/4 pieces; no further bonus for a fifth piece; total bonus worth less than one Major block swap. Weapons and jewelry do not participate in this system. Special armor sets, weapon pairs, and jewelry sets may be considered later within the deferred manual Signature layer.

## Related Pages

[Ability Tags & Authoring](Ability-Tags-&-Authoring.md), [Gear Slots & Silhouette](Gear-Slots-&-Silhouette.md), [Loot Generation](Loot-Generation.md)
