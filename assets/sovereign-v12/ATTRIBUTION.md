# Original Winter Tyrant sprite production — v12

AI-use disclosure: Higgsfield GPT Image 2.6 generated the original cat designs, poses and effects. Codex selected iterations, inspected the source grids, registered anatomical landmarks and exported native Godot sprites. This is original generated artwork; no third-party sprite sheet, copyrighted character, music recording or paid asset pack is included by this asset set.

Generation settings were unlimited mode (`use_unlim: true`), 2k, medium, transparent PNG. No paid fallback or media project was created. Nineteen completed jobs comprise three design concepts, thirteen selected production sheets and three rejected production iterations. The source images, exact returned URLs, full actual prompts/reference parameters, selection reasons and SHA-256 hashes are in [manifest.json](manifest.json) and the individual [jobs](jobs/) records.

## Selected identity and iterations

Winter Tyrant concept C, job `561ac7dc-bfb9-44e6-8caf-1ce03eef016e`, supplies the short flat feline face, ivory fur, silver armor, severe crown, crimson/obsidian mantle and physical sword. Concepts A and B remain documented alternatives.

The three production rejections were:

- Initial hovering travel retained the intact base chest/crown and lacked a distinct transformed silhouette.
- Initial airborne combo sheet drew five columns despite the six-column request. Its fragments were rejected; a fresh six-column sheet replaced it.
- Initial heart finisher made the challenger too close to the king's height. The replacement shows a small crouched challenger reaching upward through the towering king's heart.

## Runtime assets

Thirteen selected atlases contain 420 source cells. Eight ability icons are nearest-sampled derivatives of the new sword effects. Actor cells are 320 by 320, with floor landmark (160,280); the neutral body targets are 148 pixels for the base king and 172 for the hovering form. Nine visitor designs and personal v11 gaits remain unchanged.

Each form has three independent sword combos and three independent commands, twelve actual source poses apiece. Frames0–4 load,5–7 strike/release and8–11 recover. Each form also has six separately drawn six-frame preparation rows. Hovering art has dangling boots, opened armor, crown fragments and two torn mantle wings. It does not reuse a ground run shifted upward.

The narrative sheets show the curse bleaching the uncrowned black cat into the ivory ruler, physical armor/crown transformation, tired seated breathing/rising, and a held steel impalement through the heart with blood and a final nova. The held-heart composite is384 by320, floor(192,244), heart(182,148). Its floor-relative heart offset is(-10,-96). The seated haunch landmark is(0,-40), aligned to the visible cushion at world(885,348), giving paws at(885,388).

## Native processing and verification

[export-actors.mjs](export-actors.mjs) uses the largest connected white face component to exclude disconnected crown highlights when measuring the neutral reference. Battle-pose support registration includes dark boot toes and shadows in a torso-aligned corridor, excluding the low-left sword and outer-right tail. One neutral scale per sheet remains fixed; only vertical sole registration changes per pose. The accepted narrative composites retain their reviewed anatomical landmarks. Every actor output reports zero clipped pixels. Palette quantization is32 colors per cell, no dithering, binary alpha and nearest two-pixel clusters.

A strict native check exposed an initial boot-registration error: the bright armor mask stopped at a shin above a dark toe. The exporter was corrected rather than relaxing the support test. All twelve floor-marked walk samples now end1 or3 pixels below the280 landmark, consistent with two-pixel edge clusters. The repaired Godot proof passed3352 checks across92 sequences and673 frame selections.

[export-effects.mjs](export-effects.mjs) preserves faint source wisps using a hard alpha threshold48 (actors use160). The stronger initial threshold had erased a Procession start/fade cell; the nonempty-cell verifier caught and corrected this before final acceptance. Twelve semantic rows contain six actual finite effect frames each. The Crownfall central-blade helper crops one downward physical sword from the three-blade command effect.

Run:

```powershell
node assets/sovereign-v12/build-manifest.mjs
node assets/sovereign-v12/verify-art.mjs
```

The art verifier passes2275 meaningful checks covering exact source/runtime hashes, all420 nonempty hard-alpha source cells, independent action/preparation signatures, story/effect uniqueness, eight distinct icons, source processing hashes and the support proof. Every source cell is also checked for actual two-by-two RGBA cluster uniformity, at most32 opaque colors and a transparent exterior border. A two-pixel transparent FX margin prevents source arcs touching the cell edge. Engine fixtures separately check actual ActorView regions and runtime geometry.

The classic sword move behavior remains in use. Retired body-Pressure mechanics and hand-attack artwork are not restored by these files.
