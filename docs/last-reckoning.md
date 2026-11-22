AI-use disclosure: Codex authored the final-life combat profile and nine-memory escalation, and documented their limits from Nicoh's direction.

# The last reckoning

The final visitor is a true final encounter. This revision changes its enemy profile and innate-power choreography; the restored classic player moves, controls and damage tables remain intact. The challenger remains mortal. Victory, Normal and Do Nothing endings remain game outcomes rather than a scripted forced defeat.

## A stronger opponent, not a longer copy

| Final-life property | Previous | New |
|---|---:|---:|
| Health | 614 | 1020 |
| Base damage | 40.5 | 54 |
| Poise | 108 | 150 |
| Approach speed | 259 | 285 |
| Ordinary melee tell | 0.56 seconds | 0.48 seconds |
| Melee recovery | 0.58 seconds | 0.46 seconds |
| Mobility cooldown | 1.35 seconds | 1.00 second |

The ordinary attack chain has three strikes. Rules.FINAL_PROFILE supplies a four-strike chain, speed 315 and recovery 0.40 seconds for the more aggressive second-phase AI. Root gameplay owns applying those AI values; the power director owns the phase flag and hazard sequence. No invulnerability or damage-type immunity is added.

At 55 percent health, the director sets enemy.final_phase to 2 once. There is no health refill or reset. An attack already committed keeps its existing marks; the next committed power uses the new pattern. Breaking poise or parrying still interrupts the source and clears its pending summons and hazards.

## Different memory patterns

The first phase uses a three-part sequence: a knight's low hold, a sailor's moving low sweep and a committed physical heart lunge. The second phase uses four distinct duties: a child's low warmth wave, a high silence crack that threatens the hovering form, a falling body's locked landing and the final physical lunge.

These are actual body sprites and separate colliders with their own timing. Targets lock when the sequence is cast. They do not chase the player's later inputs. Individual tell windows are at least 0.80 seconds. Low hazards may be jumped or dashed through; high marks can be avoided by position; the committed lunge can be evaded or parried. A poise break creates a further route rather than requiring one specific answer.

Ordinary power recovery is 1.30 seconds in phase one and 1.10 seconds in phase two. Both remain punishable. The ordinary power cooldown data is 1.00 second; the root ability scheduler adds its existing extra second, apart from the committed sequence's own duration and recovery.

## Nine bodies in the ultimate

The final life can invoke its ultimate at three health thresholds: 75, 45 and 20 percent. It can spend each threshold once, for a maximum of three invocations. At least eight seconds must separate their starting times. An interrupted invocation still consumes its threshold; it cannot immediately restart after a successful parry.

Each invocation stages all nine remembered bodies in order, using the existing original cat atlases and each life's effect motif:

1. A child's low warmth wave.
2. The hidden child's locked pressure pocket.
3. The drowned carrier's burden landing.
4. The falling worker's descending memory.
5. The grave-caller's marked slam.
6. The gatekeeper's low hold.
7. The erased runner's crossing sweep.
8. The voiceless memory's high crack.
9. The remaining body's committed heart lunge.

Contacts are staggered, rather than all appearing at once. Marks are local lanes; leaving the committed lanes remains a valid answer. The sequence lasts about 5.3 seconds through the last moving contact and then exposes the source for 1.25 seconds. No new source image is required: the director reuses actual past-cat bodies, original innate sprites and their recorded animations.

Repeated casts have a cost: 1.2 percent of maximum health for an ordinary sequence and 2.5 percent for an ultimate. This cost cannot reduce the challenger below one health, so waiting alone does not kill it. Cost is paid after contact; interrupting the source before that point can end the threat without turning the interruption into automatic self-damage.

## Visible bodies and collision

Hazards call the shared game._boss_overlaps_hazard(item) API. The item describes center x, logical upward bottom y, width, height and whether it is low. Root gameplay converts this into a screen-space rectangle and intersects the king's actual combat body.

The high-only silence marks now start 180 pixels above the floor. This clears the grounded body's head, while intersecting the hovering form's visible torso. Low waves retain their floor-level geometry. Tall slams still intersect the airborne body's hanging legs. The previous fixed 85-pixel player-body estimate is removed from the director.

## Evidence boundary

The player MOVES and CROWN_MOVES dictionaries are unchanged. The matched mechanics-only comparison starts at life one and uses ordinary inputs through all nine visitors, without health changes, resource cheats or debug encounter skips. The mixed-action policy wins the old final fight with an observed minimum635.2/700 player health, and the revised final fight with34.14/700. The chase-and-held-basic policy wins the baseline but loses the revised final fight with279.5 opponent health remaining. Two scripted seeds reproduce the mixed result; they are not independent statistical variation.

Both successful revised runs exercise the real second phase and all three threshold-earned ultimates. The measured increase establishes a substantially harder but mortal final challenger for these policies, not universal difficulty or optimal play. Final asset, native, browser and public-release results are recorded separately in [sovereign-v12-qa.md](sovereign-v12-qa.md).
