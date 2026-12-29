[Home](Home.md) > [Design Principles](Design-Principles.md)

# Design Principles

**Prototype scope.** The [management prototype](Prototypes.md#playable-format) runs the entire party through Directives. Direct-control rules apply to the later player-controlled experience.

**Working direction.** Design a party-based CRPG around building, leading and coordinating a classless dungeon group. The management prototype already gives every character an autonomous routine and supports paused orders. Treat all members equally in the [expedition HUD](Interface-Design.md#expedition-hud) so the player can follow and manage the whole group. Use World of Warcraft as a reference for individual mechanics such as threat and cooldowns where useful. Dragon Age: Origins and Final Fantasy XII inform companion behavior.

**Open for review.** Revisit the [earlier one-adventurer control model](Classless-Characters.md#direct-control--the-party) before implementing direct control. The change in interface direction leaves the combat mechanics intact.

**Confirmed full-game direction.** Even a well-equipped party with carefully written Directives should need player judgment during some endgame encounters. Let the player read the situation and coordinate a response while companions carry out routine actions. [Quick party orders](Combat-Timing-&-Actions.md#quick-party-orders) are one possible way to do this. The limit on fully autonomous completion in the management version remains open.

These principles govern design and content decisions. Departures require explicit justification and team agreement.

- **Systems Mastery Over Narrative:** Prioritize understanding, optimizing, and executing interacting systems. Lore provides context rather than the main motivation.
- **Transparency Over Mystery:** Make mechanics, probabilities, Tactical Directives, and enemy patterns inspectable and predictable. Avoid hidden RNG and opaque formulas.
- **Engineering Satisfaction Over Power Fantasy:** Reward preparation and tactical execution rather than stat inflation or gear-score gates.
- **Deliberate Pacing:** Reward reading telegraphs, managing cooldowns, and positioning. RTwP supports considered decisions rather than twitch-dependent combat.
- **Meaningful Failure:** Failure can cost loot and resources but should rarely erase progress. Preserve valuable builds; avoid permadeath-driven anxiety. Recovery remains possible and costly. See [Hub & Persistence](Hub-&-Persistence.md).
- **Manageable Frustration & Fair Balance:** Make difficulty a fair, understandable systems problem. Balance rigorously because losses have consequences. Explain failures so players can revise strategy and Directives.
- **Build Expression Through Constraints:** Derive roles from equipment, skills, and Directives. Resource pools, the GCD and Ability Point budgets create meaningful trade-offs.
- **Party AI as an Extension of Player Intent:** Execute valid player-authored logic reliably. Strategic failures should reveal problems in the plan rather than unreliable AI execution.
- **Visual clarity:** Evaluate the release format through play and sustainable production. Keep silhouettes, telegraphs, and UI high-contrast and readable. See [Art & Audio Direction](Art-&-Audio-Direction.md).
- **Readability Trumps Realism:** Every visual/audio cue must communicate actionable information. Prioritize AoE indicators, cast bars, status icons, and logs over scenery and particles.
- **Invariant Telegraphs:** No skill or other mechanic modifies telegraphs. Their readability and communicated attack information are never progression rewards or penalties. Intel and Encyclopedia knowledge provide context without changing the live telegraph.
- **Silence & Atmosphere Over Exposition:** Use blank-slate recruits and minimal dialogue. Convey tone through environments, ambient sound, and mechanical feedback rather than voice lines or cutscenes.
