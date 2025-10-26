#!/usr/bin/env python3
"""Convert BYOND .dmi icon files into PixiJS-friendly atlas PNGs and JSON manifests.

The script groups `.dmi` sources into atlases, preserves icon state names, and records
per-frame rectangles that a PixiJS loader can translate into `Texture` instances.

Example
-------
python tools/dmi_atlas_builder.py \
    --src assets/dmi \
    --out web/public/atlases \
    --group characters:player.dmi,vegeta.dmi,gohan.dmi \
    --group effects:ki.dmi,kame.dmi,masenko.dmi \
    --max-width 2048 --padding 2
"""
from __future__ import annotations

import argparse
import json
import sys
from dataclasses import dataclass
from pathlib import Path
from typing import Dict, List, Optional, Sequence, Tuple

try:
    from PIL import Image
except ImportError as exc:  # pragma: no cover - dependency is optional at runtime
    raise SystemExit(
        "Pillow is required to run dmi_atlas_builder.py. Install it with `pip install Pillow`."
    ) from exc

# ---------------------------------------------------------------------------
# Metadata parsing
# ---------------------------------------------------------------------------

DIR_MAP = {
    1: ["SOUTH"],
    2: ["SOUTH", "NORTH"],
    4: ["SOUTH", "NORTH", "EAST", "WEST"],
    8: [
        "SOUTH",
        "NORTH",
        "EAST",
        "WEST",
        "SOUTHEAST",
        "SOUTHWEST",
        "NORTHEAST",
        "NORTHWEST",
    ],
}


@dataclass
class FrameRecord:
    """A single frame extracted from a DMI icon."""

    image: "Image.Image"
    icon: str
    state: str
    direction: str
    frame_index: int
    delay: Optional[float]
    manifest_ref: Dict[str, object]


@dataclass
class IconManifest:
    """Manifest information produced for a single DMI icon."""

    name: str
    frame_size: Tuple[int, int]
    states: Dict[str, Dict[str, object]]

    def to_json(self) -> Dict[str, object]:
        return {
            "frameSize": list(self.frame_size),
            "states": self.states,
        }


def _get_description_text(image: "Image.Image") -> str:
    """Extract the BYOND metadata block from a Pillow image."""

    # Pillow stores PNG text chunks inside ``info`` or ``text`` depending on version.
    description = image.info.get("Description")
    if description:
        return description
    # ``PngImageFile`` exposes a ``text`` dict for arbitrary tEXt chunks.
    text_chunks = getattr(image, "text", {})
    if text_chunks:
        for key, value in text_chunks.items():
            if key.lower() == "description":
                return value
    raise ValueError("DMI metadata not found in image description chunk.")


def parse_dmi_description(description: str) -> Tuple[int, int, List[Dict[str, object]]]:
    """Parse the BYOND description metadata into width/height/state definitions."""

    width = height = None
    states: List[Dict[str, object]] = []
    current: Optional[Dict[str, object]] = None

    for raw_line in description.splitlines():
        line = raw_line.strip()
        if not line or line.startswith("#"):
            continue
        if "=" not in line:
            continue
        key, value = [part.strip() for part in line.split("=", 1)]
        if key == "version":
            continue
        if key == "width":
            width = int(value)
            continue
        if key == "height":
            height = int(value)
            continue
        if key == "state":
            state_name = value.strip().strip('"')
            current = {
                "name": state_name,
                "dirs": 1,
                "frames": 1,
                "delay": [],
                "loop": None,
                "rewind": None,
            }
            states.append(current)
            continue
        if current is None:
            # Ignore metadata outside a state block
            continue
        if key == "dirs":
            current["dirs"] = int(value)
        elif key == "frames":
            current["frames"] = int(value)
        elif key == "delay":
            current["delay"] = [float(v) for v in value.split(",") if v]
        elif key == "loop":
            try:
                current["loop"] = int(value)
            except ValueError:
                current["loop"] = None
        elif key == "rewind":
            current["rewind"] = value.lower() in {"1", "true", "yes"}

    if width is None or height is None:
        raise ValueError("DMI description is missing required width/height metadata.")
    return width, height, states


def direction_names(count: int) -> List[str]:
    names = DIR_MAP.get(count)
    if names:
        return names
    # Fallback for unusual direction counts – preserve ordering to keep deterministic output.
    return [f"DIR_{index + 1}" for index in range(count)]


def extract_icon_frames(path: Path) -> Tuple[IconManifest, List[FrameRecord]]:
    image = Image.open(path)
    image = image.convert("RGBA")
    description = _get_description_text(image)
    frame_width, frame_height, state_defs = parse_dmi_description(description)

    columns = image.width // frame_width
    rows = image.height // frame_height
    if columns * rows == 0:
        raise ValueError(f"Icon {path} has invalid dimensions for frame slicing.")

    tiles: List[Image.Image] = []
    for row in range(rows):
        for column in range(columns):
            left = column * frame_width
            upper = row * frame_height
            box = (left, upper, left + frame_width, upper + frame_height)
            tiles.append(image.crop(box))

    tile_index = 0
    states_manifest: Dict[str, Dict[str, object]] = {}
    frames: List[FrameRecord] = []

    for state in state_defs:
        state_name = str(state["name"])
        dirs = int(state.get("dirs", 1))
        frames_per_dir = int(state.get("frames", 1))
        delays = state.get("delay", []) or []
        dir_names = direction_names(dirs)
        state_entry = states_manifest.setdefault(
            state_name,
            {
                "dirs": dir_names,
                "frames": {direction: [] for direction in dir_names},
                "loop": state.get("loop"),
                "rewind": state.get("rewind"),
            },
        )

        for dir_index, direction in enumerate(dir_names):
            for frame_idx in range(frames_per_dir):
                if tile_index >= len(tiles):
                    raise ValueError(
                        f"Icon {path} ended early while parsing state '{state_name}'."
                    )
                tile = tiles[tile_index]
                tile_index += 1
                delay_idx = dir_index * frames_per_dir + frame_idx
                delay_value: Optional[float] = None
                if delays:
                    if delay_idx < len(delays):
                        delay_value = delays[delay_idx]
                    else:
                        delay_value = delays[-1]

                frame_manifest: Dict[str, object] = {
                    "frame": frame_idx,
                    "delay": delay_value,
                }
                state_entry["frames"][direction].append(frame_manifest)
                frames.append(
                    FrameRecord(
                        image=tile,
                        icon=path.name,
                        state=state_name,
                        direction=direction,
                        frame_index=frame_idx,
                        delay=delay_value,
                        manifest_ref=frame_manifest,
                    )
                )

    icon_manifest = IconManifest(
        name=path.name,
        frame_size=(frame_width, frame_height),
        states=states_manifest,
    )
    return icon_manifest, frames


# ---------------------------------------------------------------------------
# Atlas building
# ---------------------------------------------------------------------------

@dataclass
class PackedAtlas:
    image_path: Path
    json_path: Path
    manifest: Dict[str, object]


def pack_frames(
    group_name: str,
    frames: List[FrameRecord],
    *,
    output_dir: Path,
    max_width: int,
    padding: int,
    icons: Dict[str, IconManifest],
) -> PackedAtlas:
    if not frames:
        raise ValueError(f"Group '{group_name}' did not contain any frames to pack.")

    placements: List[Tuple[int, int, FrameRecord]] = []
    x_cursor = 0
    y_cursor = 0
    row_height = 0
    used_width = 0

    for frame in frames:
        width, height = frame.image.size
        if width > max_width:
            raise ValueError(
                f"Frame from {frame.icon} is wider ({width}px) than the configured max-width ({max_width}px)."
            )
        if x_cursor + width > max_width:
            x_cursor = 0
            y_cursor += row_height + padding
            row_height = 0
        placements.append((x_cursor, y_cursor, frame))
        x_cursor += width + padding
        row_height = max(row_height, height)
        used_width = max(used_width, x_cursor - padding)

    total_height = y_cursor + row_height
    atlas_image = Image.new("RGBA", (used_width, total_height), (0, 0, 0, 0))

    for x, y, frame in placements:
        atlas_image.paste(frame.image, (x, y))
        frame.manifest_ref.update(
            {
                "atlas": group_name,
                "key": f"{frame.icon}:{frame.state}:{frame.direction}:{frame.frame_index}",
                "x": x,
                "y": y,
                "w": frame.image.width,
                "h": frame.image.height,
            }
        )

    image_path = output_dir / f"{group_name}.png"
    json_path = output_dir / f"{group_name}.json"
    image_path.parent.mkdir(parents=True, exist_ok=True)
    atlas_image.save(image_path)

    manifest_payload: Dict[str, object] = {
        "atlas": group_name,
        "image": image_path.name,
        "icons": {name: manifest.to_json() for name, manifest in icons.items()},
        "meta": {
            "frameCount": len(frames),
            "maxWidth": max_width,
            "padding": padding,
        },
    }

    json_path.write_text(json.dumps(manifest_payload, indent=2))
    return PackedAtlas(image_path=image_path, json_path=json_path, manifest=manifest_payload)


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------


def parse_args(argv: Optional[Sequence[str]] = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--src", type=Path, default=Path("."), help="Directory containing .dmi files")
    parser.add_argument("--out", type=Path, default=Path("atlases"), help="Output directory")
    parser.add_argument(
        "--group",
        action="append",
        dest="groups",
        default=[],
        help="Atlas definition in the form name:icon1.dmi,icon2.dmi",
    )
    parser.add_argument(
        "--max-width",
        type=int,
        default=2048,
        help="Maximum atlas width in pixels before wrapping to a new row",
    )
    parser.add_argument(
        "--padding",
        type=int,
        default=2,
        help="Padding in pixels between frames when packing the atlas",
    )
    parser.add_argument(
        "--index",
        type=Path,
        default=None,
        help="Optional path for writing an index JSON summarising all atlases",
    )
    return parser.parse_args(argv)


def parse_group_arg(entry: str) -> Tuple[str, List[str]]:
    if ":" not in entry:
        raise ValueError(f"Group '{entry}' must be in the form name:file1.dmi,file2.dmi")
    name, files = entry.split(":", 1)
    file_list = [token.strip() for token in files.split(",") if token.strip()]
    if not file_list:
        raise ValueError(f"Group '{entry}' does not list any icon files.")
    return name.strip(), file_list


def build_atlases(args: argparse.Namespace) -> List[PackedAtlas]:
    if not args.groups:
        raise SystemExit("At least one --group definition is required.")

    atlases: List[PackedAtlas] = []
    index_payload: Dict[str, Dict[str, object]] = {}

    for entry in args.groups:
        group_name, icon_names = parse_group_arg(entry)
        icons: Dict[str, IconManifest] = {}
        frames: List[FrameRecord] = []
        resolved_sources: List[str] = []

        for icon_name in icon_names:
            source_path = (args.src / icon_name).resolve()
            if not source_path.exists():
                raise FileNotFoundError(f"Icon '{icon_name}' not found relative to {args.src}")
            icon_manifest, icon_frames = extract_icon_frames(source_path)
            icons[icon_manifest.name] = icon_manifest
            frames.extend(icon_frames)
            resolved_sources.append(str(source_path))

        atlas = pack_frames(
            group_name,
            frames,
            output_dir=args.out,
            max_width=args.max_width,
            padding=args.padding,
            icons=icons,
        )
        atlases.append(atlas)
        index_payload[group_name] = {
            "image": atlas.image_path.name,
            "data": atlas.json_path.name,
            "icons": list(icons.keys()),
            "sources": resolved_sources,
        }

    if args.index:
        args.index.parent.mkdir(parents=True, exist_ok=True)
        args.index.write_text(json.dumps(index_payload, indent=2))

    return atlases


def main(argv: Optional[Sequence[str]] = None) -> int:
    args = parse_args(argv)
    try:
        build_atlases(args)
    except Exception as exc:  # pragma: no cover - CLI surface for manual use
        raise SystemExit(str(exc)) from exc
    return 0


if __name__ == "__main__":  # pragma: no cover
    sys.exit(main())
