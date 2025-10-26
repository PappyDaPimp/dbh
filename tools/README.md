# DMI to PNG conversion helper

The BYOND art assets in this repository can be exported to PNG by leveraging
[liambaloh/DMI2PNG](https://github.com/liambaloh/DMI2PNG). The `tools/run_dmi2png.py`
wrapper makes it easy to use that project without hard-coding local paths.

## Usage

On Windows you can run the existing batch script:

```
dmi to png.bat
```

or run the Python wrapper directly:

```
python tools/run_dmi2png.py --src . --out assets --tile 32 --groups \
  characters:player.dmi,vegeta.dmi,gohan.dmi,trunks.dmi \
  terrain:grass.dmi,rock.dmi,water.dmi,sand.dmi \
  attacks:ki.dmi,kame.dmi,explosion.dmi \
  items:senzu.dmi,orb.dmi
```

The first run clones the upstream converter into `tools/DMI2PNG/`. Subsequent
runs reuse the local checkout. Set `DMI2PNG_REF` to pin the clone to a specific
commit or tag:

```
set DMI2PNG_REF=v1.2.3   # Command Prompt / PowerShell
python tools/run_dmi2png.py --src . --out assets --tile 32 --groups ...
```

On macOS or Linux use `export DMI2PNG_REF=v1.2.3` before invoking the script.

If you already have the repository elsewhere, place it in `tools/DMI2PNG` or set
`PYTHONPATH`/`PATH` accordingly and the wrapper will pick it up.
