[Home](Home.md) > [Status Catalog](Status-Catalog.md)

# Status Catalog

Authored V1 status examples. The field schema is defined in [Status Effects Schema](Status-Effects-Schema.md). Numeric values are provisional tuning baselines.

## Buff and Debuff Categories

Buffs are beneficial effects applied to allies or self.

## V1 Prototype Buffs

These are the buff statuses used for the V1 prototype. Values are provisional tuning baselines.

### `buff_fortify`

| Field | Value |
| --- | --- |
| `id` | `buff_fortify` |
| `display_name` | Fortify |
| `description` | Increases Armor Rating temporarily. |
| `category` | Buff |
| `tags` | `defense`, `armor` |
| `duration_type` | Timed |
| `duration` | 5.0 |
| `stack_mode` | Refresh |
| `modifiers` | `armor_rating`: +40 |
| `dispellable` | true |
| `visibility` | Visible |
| `source_ability` | Heavy Armor / Fortify |

### `buff_aura_of_warding`

| Field | Value |
| --- | --- |
| `id` | `buff_aura_of_warding` |
| `display_name` | Aura of Warding |
| `description` | Increases Magic Resistance by 5 percentage points. |
| `category` | Buff |
| `tags` | `defense`, `magic`, `aura` |
| `duration_type` | Until Removed |
| `stack_mode` | Refresh |
| `modifiers` | `magic_resistance`: `add`, +5 percentage points |
| `dispellable` | true |
| `visibility` | Visible |
| `source_ability` | Light Magic / Aura of Warding |

**Notes**

- Design target is self and nearby allies.
- V1 may implement self-only if party aura support is not ready.
- Adds to the same blanket Magic Resistance pool as WIS, protecting against generic and elemental magic. The WIS contribution alone caps at 40%; Warding can raise the pool beyond that. Generic magic resistance and each element's combined blanket + specific resistance cap at 75%. See [Derived Stats](Derived-Stats.md).

### `buff_stealthed`

| Field | Value |
| --- | --- |
| `id` | `buff_stealthed` |
| `display_name` | Stealthed |
| `description` | Hides the unit and disables Auto-Attack until Stealth breaks. |
| `category` | Buff |
| `tags` | `stealth`, `evasion` |
| `duration_type` | Until Removed |
| `stack_mode` | None |
| `targeting_state` | Stealthed |
| `dispellable` | true |
| `visibility` | Visible |
| `source_ability` | Light Armor / Feint |

**Notes**

- Stealth breaking is governed by the global Stealth rules in [Combat Overview](Combat-Overview.md).
- Gaining this buff disables Auto-Attack.
- Removing this buff does not automatically re-enable Auto-Attack.

## Future Buffs

Additional buffs will be authored during the full ability, equipment, and enemy passes. Passive abilities that only modify stats permanently do not need to appear here unless they create a runtime status.

## Neutral Category Scope

Debuffs are harmful effects applied to enemies. Enemy-focused Neutral effects, including Marked, are listed separately.

## V1 Prototype Debuffs

These are the debuff statuses used for the V1 prototype. Values are provisional tuning baselines.

### `debuff_bleed`

| Field | Value |
| --- | --- |
| `id` | `debuff_bleed` |
| `display_name` | Bleed |
| `description` | Physical damage over time that ignores Armor. |
| `category` | Debuff |
| `tags` | `dot`, `physical`, `bleed` |
| `duration_type` | Timed |
| `duration` | 6.0 |
| `instance_scope` | Source |
| `stack_mode` | Stack |
| `max_stacks` | Shared DoT baseline; value pending |
| `refresh_duration_on_stack` | true |
| `features` | Periodic |
| `periodic_interval` | 1.0 |
| `periodic_action` | Damage |
| `periodic_amount` | 0.10 |
| `periodic_scaling` | weapon_damage |
| `periodic_mitigation_class` | Physical |
| `periodic_damage_tags` | `bleed`, `physical` |
| `ignores_armor` | true |
| `allow_crit` | true |
| `dispellable` | true |
| `visibility` | Visible |
| `source_ability` | Sword / Severing Arc |

**Notes**

- Bleed represents an internal wound. It bypasses Armor, but it can still be reduced by flat absorbs or shields.
- Bleed damage ticks generate threat normally: 1 damage = 1 threat.
- Uses source-owned stacks and duration refresh without restarting ticks, following [Status Stacking & Control](Status-Stacking-&-Control.md). Source scaling updates dynamically each tick. This supersedes the former V1 refresh-only/stacking-deferred simplification. The common stack cap and exact damage-per-stack behavior still need authoring; the existing duration, interval, and scaling coefficient above are retained.

### `debuff_burn`

| Field | Value |
| --- | --- |
| `id` | `debuff_burn` |
| `display_name` | Burn |
| `description` | Fire damage over time. |
| `category` | Debuff |
| `tags` | `dot`, `magical`, `fire`, `burn` |
| `duration_type` | Timed |
| `duration` | 4.0 |
| `instance_scope` | Source |
| `stack_mode` | Stack |
| `max_stacks` | Shared DoT baseline; value pending |
| `refresh_duration_on_stack` | true |
| `features` | Periodic |
| `periodic_interval` | 1.0 |
| `periodic_action` | Damage |
| `periodic_amount` | 0.50 |
| `periodic_scaling` | Fire Magic school split: 70 INT / 30 WIS |
| `periodic_mitigation_class` | Elemental |
| `periodic_element` | fire |
| `periodic_damage_tags` | `burn`, `fire`, `magical` |
| `ignores_magic_resistance` | false |
| `allow_crit` | true |
| `dispellable` | true |
| `visibility` | Visible |
| `source_ability` | Fire Magic / Fireball |

**Notes**

- Burn is mitigated by Fire Resistance and the target's blanket Magic Resistance, subject to the total element cap.
- Burn damage ticks generate threat normally: 1 damage = 1 threat.
- The former INT-only scaling entry is superseded by Fire Magic's school split, which directly determines magic damage scaling and growth. The existing 0.50 coefficient is retained as a tuning baseline; its final magnitude and per-stack behavior require the V1 ability review.
- Uses source-owned stacks and duration refresh without restarting ticks, following [Status Stacking & Control](Status-Stacking-&-Control.md). Source scaling updates dynamically each tick. This supersedes the former refresh-only behavior. The common stack cap and exact damage-per-stack behavior still need authoring; existing duration, interval, and scaling coefficient are retained.
- Damage-classification metadata uses canonical `magical`; the former `magic` spelling is normalized without changing the status id or its behavior. Magic-themed status/dispel categories are a separate tag role; they do not classify a beneficial aura as damage.

### `debuff_slow`

| Field | Value |
| --- | --- |
| `id` | `debuff_slow` |
| `display_name` | Slow |
| `description` | Reduces movement speed. |
| `category` | Debuff |
| `tags` | `control`, `movement` |
| `duration_type` | Timed |
| `duration` | 3.0 |
| `stack_mode` | Refresh |
| `modifiers` | `movement_speed`: multiply 0.80 |
| `dispellable` | true |
| `visibility` | Visible |
| `source_ability` | Heavy Armor / Bellow |

### `debuff_stun`

| Field | Value |
| --- | --- |
| `id` | `debuff_stun` |
| `display_name` | Stun |
| `description` | Prevents actions temporarily. |
| `category` | Debuff |
| `tags` | `control`, `stun` |
| `duration_type` | Timed |
| `duration` | 2.0 |
| `instance_scope` | Target |
| `stack_mode` | Replace If Longer |
| `behavior_override` | Stun |
| `on_remove_behavior` | Resume Directives |
| `dispellable` | true |
| `visibility` | Visible |
| `source_ability` | Shield / Shield Charge |

**Notes**

- Stun is subject to CC thresholds and immunities where authored by enemies or bosses.
- An incoming Stun replaces the current Stun only if its effective duration exceeds the current remaining duration; otherwise it has no effect. A replacement starts its own full effective duration rather than adding durations. This supersedes the former ignore-all-reapplications setting. Cross-type overrides follow [Status Stacking & Control](Status-Stacking-&-Control.md).

## Neutral Status Placeholders

### `neutral_marked`

| Field | Value |
| --- | --- |
| `id` | `neutral_marked` |
| `display_name` | Marked |
| `description` | Marked by a scout. Takes increased damage from the caster. |
| `category` | Neutral |
| `tags` | `marked` |
| `duration_type` | Timed |
| `duration` | 10.0 |
| `instance_scope` | Source |
| `stack_mode` | Refresh |
| `modifiers` | `damage_taken_from_source`: +10% |
| `dispellable` | true |
| `visibility` | Visible |
| `source_ability` | Perception / Mark Target |

**Notes**

- This is a source-specific modifier. The engine must track `source_unit` at runtime.
- This is the personal base benefit. Each source's mark retains its own duration. The party-wide upgrade preserves access to the personal version, with each character supplying one chosen mark type. One personal and one party bonus add together (10% + 10% = 20% at current values); multiple copies of the same type do not add further bonuses. See [Status Stacking & Control](Status-Stacking-&-Control.md).
- Early prototype access is retained for testing. Final-game placement is mid progression for the personal ability and late progression for the party upgrade, within its eventual owning skill. Exact skill, thresholds, costs, and version-switching details remain open.

## Future Debuffs

Additional debuffs will be authored during the full ability, equipment, and enemy passes.

## Related Pages

[Status Effects Schema](Status-Effects-Schema.md), [Ability List](Ability-List.md), [Combat Resolution](Combat-Resolution.md)
