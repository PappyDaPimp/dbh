@echo off
setlocal

rem Change to the project root (this script's directory).
cd /d "%~dp0"

python tools\run_dmi2png.py ^
  --src . ^
  --out assets ^
  --tile 32 ^
  --groups ^
    characters:player.dmi,vegeta.dmi,gohan.dmi,trunks.dmi ^
    terrain:grass.dmi,rock.dmi,water.dmi,sand.dmi ^
    attacks:ki.dmi,kame.dmi,explosion.dmi ^
    items:senzu.dmi,orb.dmi

endlocal
