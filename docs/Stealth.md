[Home](Home.md) > [Stealth](Stealth.md)

# Stealth

This page owns regular stealth, combat stealth, threat preservation, auto-attack suppression, break conditions, and forced-stealth limits.

## Forced Stealth Scope

The revised combat source gives explicit forced-stealth effects a maximum 3-second untargetable window and an earlier provisional 3–5 minute cooldown estimate, now under review against the newer roughly one-minute mission-pacing guideline. This does not replace the authored `Until Removed` duration of `buff_stealthed`. State composition and break interactions remain open in [Combat Overview](Combat-Overview.md) and [Status Effects Schema](Status-Effects-Schema.md); no new forced-stealth status or ability is invented here.

## Stealth

Stealth is a targeting state, not simply a visual effect. It is governed by the `Stealthed` value in `targeting_state` on [Status Effects Schema](Status-Effects-Schema.md).

- **Stealth Sources:**
  - **Non-combat regular stealth:** Every character has, or will have, a baseline regular stealth ability for out-of-combat use. It is disabled once combat begins and does not grant combat Stealthed. The exact ability entry is deferred to the ability design pass.
  - **Combat stealth:** Granted only by explicit abilities, effects, or equipment. Combat stealth applies the `Stealthed` targeting state for its authored duration.
- **Stealthed State:** A Stealthed unit is hidden from enemy AI and normal player reticles unless detected, and is not a valid target for normal combat targeting while Stealthed.
- **Threat Preservation:** Combat stealth does not clear threat. The Stealthed unit remains in enemy threat tables, but cannot be selected as a valid target while Stealthed. When Stealth ends, or if an explicit effect detects or reveals the unit, normal threat targeting resumes.
- **Auto-Attack Suppression:** Gaining Stealthed disables Auto-Attack. Auto-Attack cannot fire while Stealthed.
- **Damage-over-Time Attribution:** Periodic damage already applied by the unit before it became Stealthed does not break Stealth when it ticks. Those ticks still count as damage dealt by the original source for threat generation and any damage tracking. Damage tracking systems may exist later, but the engine must preserve source attribution.
- **Breaking Stealth:** Stealthed is removed when the Stealthed unit:
  - Takes damage from any source, including periodic damage ticks.
  - Performs an attack that deals damage, including an auto-attack, counter-attack, or ability attack.
  - Uses an ability or item that is not explicitly tagged `stealth_safe`.
  - Performs any other action designated as hostile or stealth-breaking.
- **Stealth-Safe Actions:** Abilities, items, or commands may carry the `stealth_safe` tag. A `stealth_safe` action does not break Stealth by itself unless it also deals damage or is otherwise designated as stealth-breaking.
- **Movement:** Ordinary movement does not break Stealth by default. This is a provisional prototype rule and may be tuned later. Movement abilities or forced-motion effects may break Stealth if explicitly authored.
- **Re-Enablement:** Removing Stealthed does not automatically re-enable Auto-Attack. The player must re-engage the target or toggle Auto-Attack back on.

### Forced Stealth Limits

Explicit forced-stealth effects use the following limits:

- **Untargetable window:** A maximum of **3 seconds**.
- **Cooldown:** Earlier **3–5 minute** estimate remains provisional and is **under review** against the newer mission-pacing preference for cooldowns generally no longer than roughly 1 minute. No replacement value is chosen; do not treat the multi-minute estimate as a finalized exception.
- **Purpose:** Repositioning or enabling follow-up abilities.
- **Threat:** Stealth retains existing threat; forced stealth does not create a threat reset.

These limits describe the forced-stealth effect, rather than making every regular Stealthed status a 3-second effect. The current `buff_stealthed` status remains governed by its authored duration and the ordinary global break rules.

**Open interaction:** Specify how the forced effect combines the schema's separate `Stealthed` and `Untargetable` targeting states, whether damage and hostile actions end its untargetable window, and how detection/reveal affects it. Untargetability is not itself a definition of damage immunity. Do not infer that forced stealth prevents existing periodic damage or extends ordinary stealth indefinitely. See [Status Effects Schema](Status-Effects-Schema.md) and [Status Catalog](Status-Catalog.md).

## Forced Stealth Authoring

The revised source limits forced-stealth effects to a maximum 3-second untargetable window and an earlier provisional 3–5 minute cooldown estimate, now under review against the newer roughly one-minute mission-pacing guideline. Ordinary Stealthed statuses continue to use their authored duration and global stealth rules.

The schema currently separates `Stealthed` and `Untargetable`. How a forced-stealth effect combines those states and handles damage, hostile actions, and detection is still an open design question in [Combat Overview](Combat-Overview.md). Do not silently redefine either enum value or treat untargetability as damage immunity.
