# Asset Pipeline Workflow

## Conversion Workflow
Use `tools/dmi_atlas_builder.py` to convert BYOND `.dmi` icon files into PixiJS-ready atlases.
The script requires **Python 3.9+** and the [Pillow](https://pillow.readthedocs.io/) package to read
PNG metadata.

```bash
pip install Pillow
python tools/dmi_atlas_builder.py \
    --src /path/to/dmi \
    --out web/public/atlases \
    --group characters:player.dmi,vegeta.dmi,gohan.dmi,trunks.dmi,radditz.dmi,corin.dmi,Dende.dmi,blode-r.dmi \
    --group bosses-and-critters:triceratops.dmi,pbag.dmi,bobcat.dmi \
    --group effects-and-items:ki.dmi,kame.dmi,masenko.dmi,buster.dmi,energy.dmi,sb.dmi,halo.dmi,sword.dmi,sword2.dmi,orb.dmi,senzu.dmi,dust.dmi,explosion.dmi \
    --group terrain-ground:k1.dmi,k2.dmi,k3.dmi,k4.dmi,k5.dmi,k6.dmi,k7.dmi,k8.dmi,k9.dmi,k10.dmi,k11.dmi,k12.dmi,k13.dmi,k14.dmi,k15.dmi,k16.dmi,k17.dmi,k18.dmi,k19.dmi,k20.dmi,k21.dmi,k22.dmi,k23.dmi,k24.dmi,k25.dmi,k26.dmi,k27.dmi,k28.dmi,k29.dmi,k30.dmi,k31.dmi,k32.dmi,k33.dmi,k34.dmi,k35.dmi,k36.dmi,k37.dmi,k38.dmi,k39.dmi,k40.dmi,k41.dmi,k42.dmi,k43.dmi,k44.dmi,k45.dmi,k46.dmi,k47.dmi,k48.dmi,k49.dmi,k50.dmi,k51.dmi,k52.dmi,k53.dmi,k54.dmi,k55.dmi,k56.dmi,k57.dmi,k58.dmi,k59.dmi,k60.dmi,k61.dmi,grass.dmi,sand.dmi,dirt.dmi,stone.dmi,road.dmi,water.dmi,lo1.dmi,lo2.dmi,lo3.dmi,lo4.dmi,lo5.dmi,lo6.dmi,lo7.dmi,lo8.dmi,lo9.dmi,lo10.dmi,lo11.dmi,lo12.dmi,lo13.dmi,lo14.dmi,lo15.dmi,canyon.dmi,canyon1.dmi,canyon2.dmi,canyonrock.dmi,crater.dmi,sky.dmi \
    --group terrain-props:tree.dmi,rock.dmi,pole.dmi,'speed limit.dmi',kais.dmi,clouds.dmi,'kami pole.dmi',ladder.dmi,spillar1.dmi,spillar2.dmi \
    --index web/public/atlases/index.json
```

Each `--group` flag produces a `{group}.png` spritesheet and a `{group}.json` manifest that retains
the original icon state names. The JSON schema mirrors the BYOND data structure:

```json
{
  "atlas": "characters",
  "image": "characters.png",
  "icons": {
    "player.dmi": {
      "frameSize": [32, 32],
      "states": {
        "norm": {
          "dirs": ["SOUTH", "NORTH", "EAST", "WEST"],
          "frames": {
            "SOUTH": [
              { "frame": 0, "delay": 1, "atlas": "characters", "key": "player.dmi:norm:SOUTH:0", "x": 0, "y": 0, "w": 32, "h": 32 }
            ]
          }
        }
      }
    }
  }
}
```

* `states` are keyed exactly by the DM `icon_state` string, so combat and animation logic can
  translate `usr.icon_state = "super1"` directly into Pixi lookups.
* Frame rectangles (`x`, `y`, `w`, `h`) live inside the individual frame entries and can be consumed
  by Pixi without additional processing.
* An optional index file lists every atlas, its image, and the source `.dmi` files processed.

## PixiJS Loader
`web/client/assets/atlasRegistry.js` wraps PixiJS asset loading and exposes a simple registry:

```js
import { preloadAtlases, getTexture, getAnimation } from '../assets/atlasRegistry.js';

await preloadAtlases([
  { name: 'characters', image: '/atlases/characters.png', data: '/atlases/characters.json' },
  { name: 'effects-and-items', image: '/atlases/effects-and-items.png', data: '/atlases/effects-and-items.json' }
]);

const idleSouth = getTexture('player.dmi', 'norm', { direction: 'SOUTH', frame: 0 });
const attackFrames = getAnimation('player.dmi', 'kame', 'EAST');
```

* `getTexture(icon, state, { direction, frame })` returns a `PIXI.Texture` for a specific frame.
* `getAnimation(icon, state, direction)` returns an ordered array containing `{ texture, delay, key, atlas }`
  objects so animation systems can honour BYOND's timing metadata.
* `hasTexture` and `getAtlasMetadata` allow feature code to probe availability without throwing.

Call `clearAtlases()` when performing a full scene teardown to release cached textures.
