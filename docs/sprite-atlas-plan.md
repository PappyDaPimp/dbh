# Sprite Atlas Plan

## Overview
The legacy BYOND project stores gameplay art as `.dmi` icon files. To run inside a PixiJS client we
need to catalogue the icons that core gameplay depends on, group them into a manageable set of
atlases, and document how their icon states map to the JSON that the renderer will consume. The
lists below are derived from the existing DM source where each icon is referenced.

## Player and NPC Icons
| Icon | Referenced In | Icon states used | Notes |
| --- | --- | --- | --- |
| `player.dmi` | `mob/player`, numerous verbs adjusting `usr.icon_state` | `norm`, `fly`, `pup2`, `sspup`, `super1`, `usssuper`, `pride`, `sspride`, `buster`, `ssbuster`, `kame`, `kame2`, `sskame`, `sskame2` | Primary player sprite sheet with transformations and attack poses.【F:mobs.dm†L1-L16】【F:"Verbs - Power.dm"†L35-L109】【F:"Verbs - Attack.dm"†L1109-L1907】
| `trunks.dmi` | `mob/Tester`, character creation demo | `norm` | Alternate player slot used in demo/test flows.【F:mobs.dm†L4-L16】【F:creation.dm†L401-L475】
| `gohan.dmi` | Character creation, demos | `norm` | Gohan-specific art referenced during character selection.【F:creation.dm†L401-L444】
| `vegeta.dmi` | Character creation, demos | `norm`, `super1` | Vegeta art plus transformed state.【F:creation.dm†L439-L475】【F:"Verbs - Power.dm"†L689-L709】
| `radditz.dmi` | `mob` definitions | `norm` | Enemy/NPC sprite.【F:mobs.dm†L377-L378】
| `corin.dmi` | `mob/Corin` vendor | `norm` | NPC vendor art.【F:mobs.dm†L118-L140】
| `Dende.dmi` | `mob/Dende` | `norm` | Quest NPC art.【F:mobs.dm†L19-L61】
| `triceratops.dmi` | `mob/Triceratops`, related objs | `main`, overlays `up/down/left/right` | Large boss sprite assembled from multiple overlays.【F:mobs.dm†L8-L18】【F:Objects.dm†L85-L116】
| `blode-r.dmi` | `mob/Blop` | `norm` | King Kai assistant NPC.【F:mobs.dm†L63-L88】
| `pbag.dmi` | Training bags | `1`, `2`, `broken`, `break` animation | Punching bag training target.【F:mobs.dm†L143-L184】【F:Objects.dm†L54-L83】
| `bobcat.dmi` | `mob/bobcat` | `norm` | Environmental critter.【F:mobs.dm†L266-L293】

## Combat Effects and Items
| Icon | Referenced In | Icon states used | Notes |
| --- | --- | --- | --- |
| `ki.dmi` | `obj/ki` | default | Ki blast projectile.【F:Objects.dm†L1-L16】
| `kame.dmi` | `obj/kame*`, trail logic | `1`, `2`, `3`, trail state | Kamehameha beam segments.【F:Objects.dm†L147-L159】【F:trail.dm†L4-L33】
| `masenko.dmi` | `obj/masenko` | default | Masenko projectile.【F:Objects.dm†L120-L123】
| `buster.dmi` | `obj/buster` | default | Buster attack projectile.【F:Objects.dm†L160-L163】
| `energy.dmi` | `obj/energy` | default | Charged energy effect overlay.【F:Objects.dm†L142-L148】
| `sb.dmi` | `obj/sb*` overlays | multiple | Spirit bomb staging overlays.【F:Objects.dm†L123-L141】
| `halo.dmi` | `obj/halo` | default | Halo overlay used when dead or visiting King Kai.【F:Objects.dm†L163-L166】
| `sword.dmi`, `sword2.dmi` | Sword item | default | Sword inventory icon + overlay.【F:Objects.dm†L17-L53】
| `orb.dmi` | Quest item | `1`, `2` | Stone orb puzzle item with glow state.【F:Objects.dm†L54-L84】
| `senzu.dmi` | Consumable | default | Senzu bean pickup.【F:Objects.dm†L7-L16】
| `dust.dmi` | Explosion FX | default | Temporary explosion overlay.【F:ExplodeEffect.dm†L49-L83】
| `dirt.dmi` | Explosion scorch | overlays | Terrain damage decal.【F:ExplodeEffect.dm†L49-L83】
| `explosion.dmi`, `ExplodeEffect` (logic) | Explosion visuals | various states | Base explosion sprite sheet used by energy attacks (declared in `Explosions.dm`).【F:Explosions.dm†L1-L120】

## Terrain and Structures
Large portions of the map rely on the `k1.dmi`-`k61.dmi` tile set plus supporting props.

* Ground & cliffs: `k1.dmi` – `k61.dmi`, `grass.dmi`, `sand.dmi`, `dirt.dmi`, `stone.dmi`, `road.dmi`, `black floor.dmi`, `ktile.dmi`, `canyon*.dmi`, `canyonrock.dmi`, `crater.dmi`, `sky.dmi`.【F:Turfs.dm†L3-L558】
* Water & liquids: `water.dmi`, `lo1.dmi` – `lo15.dmi` animated lava, `clouds.dmi` for solid clouds, `kami pole.dmi` ladder supports.【F:Turfs.dm†L274-L456】
* Vegetation & props: `tree.dmi` variants (`icon_state` 1–4), `rock.dmi`, `pole.dmi`, `speed limit.dmi`, `kais.dmi`, `spillar1.dmi`, `spillar2.dmi`, `ladder.dmi` steps.【F:Turfs.dm†L274-L469】

These cover walkable ground, obstacles, and interactable props used throughout the overworld maps.

## Proposed Atlas Groups
1. **characters** – All controllable characters and humanoid NPCs (`player.dmi`, `gohan.dmi`,
   `vegeta.dmi`, `trunks.dmi`, `radditz.dmi`, `corin.dmi`, `Dende.dmi`, `blode-r.dmi`). Keeps humanoid
   animations together so shared animation code can swap textures by character name.
2. **bosses-and-critters** – Oversized sprites requiring composite overlays (`triceratops.dmi`,
   `pbag.dmi`, `bobcat.dmi`, future boss art). Separating them avoids bloating the main
   player atlas and keeps fixed-size punch bag frames grouped for collision proxies.
3. **effects-and-items** – Projectiles, beams, buffs, and pickups (`ki.dmi`, `kame.dmi`, `masenko.dmi`,
   `buster.dmi`, `energy.dmi`, `sb.dmi`, `halo.dmi`, `sword.dmi`, `sword2.dmi`, `orb.dmi`,
   `senzu.dmi`, `dust.dmi`, `explosion.dmi`). These frequently animate and can be streamed together
   for combat systems.
4. **terrain-ground** – Base ground tiles, cliffs, and liquids (`k1.dmi`-`k61.dmi`, `grass.dmi`,
   `sand.dmi`, `dirt.dmi`, `road.dmi`, `stone.dmi`, `water.dmi`, `lo1.dmi`-`lo15.dmi`, `canyon*.dmi`,
   `canyonrock.dmi`, `crater.dmi`, `sky.dmi`). These atlases will be referenced by the map loader.
5. **terrain-props** – Structures and interactables placed on top of ground (`tree.dmi`, `rock.dmi`,
   `pole.dmi`, `kami pole.dmi`, `ladder.dmi`, `spillar1.dmi`, `spillar2.dmi`, `speed limit.dmi`,
   `kais.dmi`, `clouds.dmi`). Keeps one-off props accessible without ballooning the base ground atlas.

Each atlas should export a JSON manifest keyed by icon state name so gameplay code can translate the
existing DM logic directly into Pixi texture lookups.

## Deliverables
* `tools/dmi_atlas_builder.py` will convert `.dmi` sources into PNG atlases and accompanying JSON.
* `web/client/assets/atlasRegistry.js` exposes a PixiJS loader/registry for requesting textures by
  icon + state + direction + frame.
* The groupings above should be mirrored in the conversion config (`groups.yaml` or CLI arguments)
  so new sprites can be slotted into the appropriate atlas without touching runtime code.

## Outstanding Questions
* Several DM verbs reference icon states such as `sskame2` and `usssuper` whose frames must exist in
  `player.dmi`; verify these states when exporting to ensure the JSON manifest includes them.
* `trail.dm` references an icon `'kame trail.dmi'` that is not present in the repository. Confirm
  whether the asset was renamed or needs to be restored before the conversion step runs.【F:trail.dm†L4-L33】
