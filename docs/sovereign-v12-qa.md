AI-use disclosure: Codex authored the focused geometry, animation and difficulty checks and this QA record.

# Sovereign v12: collision, animation and final-fight QA

This revision keeps the classic J/K/L/F king controls, personal visitor gaits, anonymous dialogue, continuous entrances and absence of dialogue stat bargains. Its scope is the larger redesigned king, a correct airborne body, six independent stronger-form attack animations and a substantially harder final encounter.

## Bugs identified and fixed

Previous collision paths disagreed: enemy melee compared foot heights, power hazards used only foot+85, projectiles used a small circle at foot+42, and body spacing assumed another height. The old airborne body was 130 pixels high, so its visible upper torso could miss attacks crossing it. The requested 143-pixel display height also floored to scale 1 against a 107-pixel source: the king was actually 107 pixels high beside 69–85-pixel visitors.

Collision now uses persistent screen-space body cores, excluding swords, crowns and outer cape pixels. The standing core is 52×138 at (-26,-142) relative to its foot anchor; airborne is 56×154 at (-28,-166). At hover height 56, the airborne core occupies logical heights 68..222. Low lanes at 0..45 pass underneath; high beams at 180..218 cross its upper torso. Tall slams at 0..130 can still hit the hanging lower body. Cosmetic animation does not change the core.

The old second-stage immunity (`low` plus foot height above 34) discarded already validated body contact. It was removed: geometry determines avoidance and the low flag determines guard bypass. Native probes exercise both paths.

Actual royal-attack tests caught a GDScript runtime error from assigning an untyped ternary array to `Array[float]` in the new forward-volume helper. The fix was replayed through every phase/combo's actual collision, rather than checking only static rectangles.

The contact-probe fixture itself kept choosing an expired first hazard because its remaining tell was zero. It now follows an active hazard or a positive imminent tell; its binding assertion remains unchanged. This matters when the nine-body ultimate's binding occurs sixth rather than first.

The artist also corrected a misleading hurt-frame count: the source has three actual hurt poses, not six different drawings. The API and pixel expectation now both say three; duplicate frames were not accepted as new animation. All six stronger-form attacks still require twelve distinct frames each.

## Focused native evidence

Mechanics-only checks pass before final art freeze: visible-body/final-encounter 63, core game 42, classic kit 50, guard/power lifecycles 239 and entrance handoff 65. They cover real circle/body edges and corners, crown exclusion, high/low/distant projectiles, short and tall melee, forward/rear separation, all six royal slash collision paths, all nine innate powers, nonlethal costs/recoveries and fair entrance handoffs.

The final encounter has two ordinary patterns, a phase change and three earned ultimate thresholds. Native probes verify all three nine-body bursts, locked lanes, minimum spacing, interrupted-burst consumption, the added anti-hover duty and exhaustion of ultimate availability after the third threshold. These results do not certify unfinished sprite presentation.

## Matched difficulty comparison — preliminary mechanics export

The pre-v12 local PCK was matched by SHA-256 to the previously verified classic artifact before baseline runs. Its full export is preserved under ignored QA output. Each run starts at life one and uses ordinary inputs through all nine visitors. No debug encounter skip, player-health change, damage bonus or resource cheat was used.

| Build and policy | Final outcome | Final visitor max HP | Observed player minimum | Final powers / ultimates |
| --- | --- | ---: | ---: | ---: |
| Classic baseline, mixed actions, seed 42 | Victory | 614 | 635.2 / 700 | 4 / 1 |
| Classic baseline, mixed actions, seed 73 | Victory | 614 | 635.2 / 700 | 4 / 1 |
| Classic baseline, chase + held basic, seed 42 | Victory | 614 | 315.25 / 700 | 3 / 1 |
| V12 mechanics, mixed actions, seed 42 | Victory | 1020 | 34.14 / 700 | 9 / 3 |
| V12 mechanics, mixed actions, seed 73 | Victory | 1020 | 34.14 / 700 | 9 / 3 |
| V12 mechanics, chase + held basic, seed 42 | Defeat in final fight | 1020 | Last positive sample 34.14 / 700 | 6 / 2 |

The basic-only defeat left 279.5 enemy HP. Both successful mixed-action runs reached the real second phase and all three ultimate thresholds. The observed final battle interval grew from roughly 3.3 to 9.2 wall seconds under the same 8× QA setting; this is not presented as an exact simulation-time measurement. The same player health and classic move set remained in use.

All six comparative runs completed with zero browser errors or unexpected warnings. Evidence lives under `output/qa/policy-v12-baseline/` and `output/qa/policy-v12-preliminary/`. The two scripted seeds produced identical results, so they demonstrate reproducibility rather than independent statistical variation. This small policy comparison establishes a substantial challenge increase and a legal Victory route, not proof of optimal play or universal player balance.

## Final local validation

The final mandatory build passes **2,275 asset checks**, **615 native semantic checks**, and **3,352 actual-pixel checks** across 92 animation sequences and 673 frame selections. The asset verifier checks exact provider/source/export hashes, every runtime cell's binary alpha, 2×2 pixel blocks, palette limits, clear borders, nonempty contents, distinct action sequences and measured support. It covers 19 recorded provider jobs, 13 runtime atlases, 420 checked source cells and eight derived icons. Source-cell and frame-selection counts are not a claim that deliberately shared neutral/reaction poses are globally different drawings.

The native semantic total is court 110 + game 42 + planner 28 + reign 239 + classic 50 + entrance 65 + sovereign 81. The complete build reports zero engine errors or warnings. The separate historical TypeScript suite also passed 140 checks and both typechecks; it is not counted as proof of the new native engine.

The strict pixel check initially caught a real boot-registration error: a bright-shin detector missed dark toes, leaving some walking soles 18–24 pixels below their anchor. The artist repaired actual support registration by translation while preserving the neutral identity scale. The original support tolerance remained unchanged. All twelve grounded walk contacts and all 36 base preparations then passed. Hurt is honestly three distinct source poses, guard two and land three.

All final browser suites ran headless and sequentially with temporary profiles, caches and evidence on D:. The standard native UI/opening/story/controls/combat/rest suite and all four complete ordinary ending routes passed. Scripted and heuristic Victory each fought all nine visitors; Normal and Do Nothing reached their correct physical endings. The expanded body suite captured every frame 0..11 and twelve different runtime regions for each actual sovereign_combo_0/1/2, sovereign_throw, sovereign_reap and sovereign_nova action through native J-chain/K/L/F inputs. Independent cropped-pixel signatures also prove the six animations are not renamed or reordered copies.

The reign browser suite passed all nine entrances, both non-bargaining first replies, empty-shield next-contact break and recovery, fresh parry, weighted landing, logical hover and real summon/contact/cost/recovery checks. Physical seat proof uses the actual redesigned rest atlas, its measured hip transform and nontransparent body pixels in all six frames: the pelvis meets the painted cushion at world y348. The final king's pale fur/red armor, 148/172-pixel silhouettes, smaller visitors, corrected boots, seated contact and physical blade-through-heart/blood staging were reviewed in actual arena screenshots and approved before release.

Every final local browser report has zero errors and zero unexpected warnings. Screenshot readback performance messages remain separately recorded as driverDiagnostics. No bind-buffer, rendering or script warning is suppressed.

## Final-art difficulty replay

The final-art export repeats the harder encounter with unchanged classic controls and no player-health or resource cheats:

| Ordinary policy, seed 42 | Outcome | Final visitor max HP | Player health at exit | Final powers/ultimates | Exact engine combat time |
| --- | --- | ---: | ---: | ---: | ---: |
| Mixed actions | Victory through all nine visitors | 1020 | 34.14/700 | 9/3 | 59.8167s |
| Chase + held basic | Defeat during the final fight | 1020 | -44.16/700 | 6/2 | 34.8833s |

The final basic-only defeat left 274.22 enemy HP. Its last positive health sample was 34.14; negative exit health is the actual lethal hit, not a survival claim. Both runs reached the real second phase. The final exact engine clock resets at combat start and excludes entrance/dialogue time. The old baseline export has no such clock field, so only its observed wall interval is compared above. The preliminary second scripted seed reproduced the mixed Victory, but that deterministic repeat is not treated as independent statistical variation.

This establishes a substantial challenge increase and a legal Victory path, not proof of optimal strategy or universal player balance. No further stat buff was applied after the successful comparison.

Final ignored local evidence is output/qa/v12-final/local-validation.json with copied build/report files, baseline and policy summaries, screenshot paths and hashes of the tested local PCK/WASM. Reproduce with node scripts/build-godot.mjs, then node scripts/godot-smoke.mjs --serial-routes, node scripts/body-animation-smoke.mjs, node scripts/reign-smoke.mjs and the labeled policy runs. Do not run WebGL suites concurrently.

## Public verification after publication

Exact-commit public UI, body and reign checks are performed after commit and Pages deployment. Their source commit is checked before and after each suite and their outcomes are recorded under ignored output/qa/v12-public-release.json. This source document records verified local results; it does not invent a future commit or claim an unrun public pass. The release response reports the actual public outcomes after those checks.
