[Home](Home.md) > [Tactical Directives](Tactical-Directives.md)

# Tactical Directives

Tactical Directives are player-programmed behavior rules for party members. This is the system previously referred to as AI Directives. Its purpose is to execute the player's strategy predictably and explainably.

## Default behavior and orders

**Confirmed.** Companions act on their own even with no player-authored rules. An explicit order temporarily overrides routine behavior. Once the order finishes or expires, the companion resumes autonomous behavior. See [party control](Classless-Characters.md) and [pause commands](Combat-Timing-&-Actions.md).

**Open.** Decide which actions defaults cover, how equipped abilities influence those choices, and how player-authored rules interact with defaults. Test whether the party can handle an ordinary pull while the player concentrates on their own role.

## Established Rules

- Each character has **10 active directive slots**.
- The slot limit creates choices about which situations to automate and which to handle through pause commands.
- The 10-slot hotbar is a separate quick-access interface. Every known ability remains available through the pause Command Menu.
- Pause commands temporarily override Directives, obey normal combat legality, and return the unit to normal Directive behavior after completion or expiry.
- Characters' roles emerge from equipment, skills, abilities, and programmed behavior rather than class labels.
- Legal, correctly authored rules must execute reliably. Combat logs explain which rule matched and why an action succeeded or failed.

See [Classless Characters](Classless-Characters.md), [Combat Overview](Combat-Overview.md), and [Combat Feedback](Combat-Feedback.md).

## Authoring and Modularity

Directive presets and conditions/actions are data-driven content authored through Godot Resources and an eventual lightweight visual editor. Behaviors use documented interfaces and registered structured handlers, consistent with [Coding Principles](Coding-Principles.md).

## Prototype Scope

See [Prototypes](Prototypes.md) for the distinction between basic autonomy and programmable rules.

## Related Pages

[Combat Timing & Actions](Combat-Timing-&-Actions.md), [Combat Feedback](Combat-Feedback.md), [Open Questions](Open-Questions.md)
