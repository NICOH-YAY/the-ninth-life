AI-use disclosure: Codex implemented and documented this revision from Nicoh's direction; Higgsfield generated the attributed original sprite sources.

# The winter tyrant

The November 22 revision keeps the restored sword kit and changes the king's physical identity, animation, collision and final opponent. The player still uses the same controls, cooldowns, damage and classic base/floating-area skills. No Pressure reserve or dialogue stat bargain returns.

## One feline identity

Three Higgsfield concepts explored ivory armor, bone regalia and a winter tyrant. The selected winter tyrant uses a pale cat face, red eyes, silver armor, a dark high collar, crimson mantle and a long physical sword. Pale face, limbs and blade separate the body from the dark teal hall. The rejected concepts remain with their prompts and provenance, rather than silently replacing their history.

The king's intended drawn body is 148 logical pixels, with a 172-pixel transformed body. Visitors retain their own 69–85-pixel bodies, about 47–57 percent of the standing king's height. Crowns, trailing capes and weapon reaches do not count as core body height. Rendering uses native integer scaling, nearest sampling, finite palettes and hard transparency. This avoids the former requested 143-pixel size silently becoming 107 through integer rounding.

Production art covers travel, idle, preparation, strikes, recovery, resting, transformation, coronation and the held-heart defeat. The resting expression remains bored and sorrowful. Its measured pelvis is 40 pixels above the paw anchor: throne foot position(885,388) places the hips on the actual cushion at(885,348), with paws on the top step. Opening and defeat composites must preserve the new identity and grounded feet, rather than cutting back to an unrelated black king.

The transformed body opens its armor around a bright chest, fractures the crown and spreads a torn mantle. It hangs above the floor with visible legs. Its six attack sequences are separate 12-pose drawings: three different sword arcs, a raised sword commanding falling physical blades, an inward mantle sweep and an expanding crown release. Each has its own five preparation poses, three contact poses and four recovery poses. The base retains six physical preparation sequences and its own contact/recovery art. These presentation changes do not retime the classic gameplay.

## Bodies and contact

`godot/combat_geometry.gd` supplies the shared combat body for melee, projectiles, hazards, spacing and QA. Relative to the king's foot, the base core is 52×138 at(-26,-142), and the airborne core is 56×154 at(-28,-166). The core excludes sword, crown and decorative mantle. Every attack checks the same persistent core across animation poses; a weapon or cape cannot unpredictably become a damageable limb.

Enemy melee has a drawn forward range and height. Projectiles use circle-to-rectangle contact, including corners. Spells use their actual rectangular lanes. Low means unguardable after contact has been established, not automatic immunity whenever the king's feet are more than 34 pixels high. A short floor sweep can pass below the hovering legs while a tall slam can hit them. High silence marks start 180 pixels above the floor, clearing the standing head while threatening the flying torso.

The player's sword contact also uses per-combo volumes. The airborne sword has a lower reach for a physical downward cut against ground-level foes. Kneel, Procession, Undertow and Dominion use their own existing lane patterns against the same visitor core. Neither art size nor a sword trail substitutes for collision data.

## Final encounter

See [last-reckoning.md](last-reckoning.md) for exact values, threshold gates and the nine-memory choreography. The final visitor gains 1020 health, 150 poise, stronger attacks, faster approaches and a 55-percent-health second phase. Its four-strike second-phase chain and high/low/locked-lane sequence require more defensive decisions. Three health-earned ultimates stage all nine memories, separated by at least eight seconds. A brief frontal brace protects the beginning of an ultimate while leaving flanking and poise interruption available. No health refill, permanent invulnerability or forced defeat is introduced.

## Verification and history

[sovereign-v12-qa.md](sovereign-v12-qa.md) distinguishes preliminary mechanics checks from completed sprite and browser evidence. The full historical audit remains [agent-sessions/FULL-CHAT-CHANGE-AUDIT.md](agent-sessions/FULL-CHAT-CHANGE-AUDIT.md), with exact code differences, line numbers and asset inventory. Generation manifests retain full prompts, job IDs, iterations and hashes. The private course context and raw chat are excluded from the public audit.
