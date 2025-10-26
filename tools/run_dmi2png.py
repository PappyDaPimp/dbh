"""Helper wrapper around liambaloh/DMI2PNG.

This script ensures the upstream repository is cloned locally and then forwards
any arguments to the converter entry point. It removes the need for developers
to maintain a separate checkout or edit the batch file when paths change.
"""
from __future__ import annotations

import os
import shutil
import subprocess
import sys
from pathlib import Path
from typing import List, Optional

REPO_URL = "https://github.com/liambaloh/DMI2PNG.git"
REPO_DIR = Path(__file__).resolve().parent / "DMI2PNG"
REF_ENV_VAR = "DMI2PNG_REF"


def _run(cmd: List[str], *, cwd: Optional[Path] = None) -> None:
    """Run *cmd* and surface a helpful error message on failure."""
    try:
        subprocess.run(cmd, check=True, cwd=str(cwd) if cwd else None)
    except FileNotFoundError as exc:  # pragma: no cover - defensive guard
        raise RuntimeError(
            "Required executable is missing: " + cmd[0]
        ) from exc
    except subprocess.CalledProcessError as exc:
        raise RuntimeError(
            "Command failed (exit code {}): {}".format(exc.returncode, " ".join(cmd))
        ) from exc


def _checkout_ref(ref: str) -> None:
    """Ensure the cloned repository is set to *ref* if provided."""
    if not ref:
        return

    # Fetch the requested reference and check it out in a detached HEAD state.
    _run(["git", "fetch", "--depth", "1", "origin", ref], cwd=REPO_DIR)
    _run(["git", "checkout", ref], cwd=REPO_DIR)


def ensure_repo() -> None:
    """Clone the DMI2PNG repository locally if it is missing."""
    ref = os.environ.get(REF_ENV_VAR)

    if REPO_DIR.exists():
        _checkout_ref(ref)
        return

    if not shutil.which("git"):
        raise RuntimeError(
            "Git is required to fetch {}. Please install Git or pre-clone the repo to {}.".format(
                REPO_URL, REPO_DIR
            )
        )

    print(f"Cloning {REPO_URL} into {REPO_DIR}...")
    _run(["git", "clone", "--depth", "1", REPO_URL, str(REPO_DIR)])

    if ref:
        _checkout_ref(ref)


def run_converter(argv: List[str]) -> int:
    """Execute the upstream converter with the supplied arguments."""
    script_path = REPO_DIR / "dmi2png.py"
    if not script_path.exists():
        raise RuntimeError(
            "Could not locate dmi2png.py inside {}. "
            "If the repository layout changes, update tools/run_dmi2png.py accordingly.".format(
                REPO_DIR
            )
        )

    cmd = [sys.executable, str(script_path)] + argv
    try:
        completed = subprocess.run(cmd, check=True)
    except subprocess.CalledProcessError as exc:
        return exc.returncode
    return completed.returncode


def main(argv: List[str]) -> int:
    try:
        ensure_repo()
        return run_converter(argv)
    except RuntimeError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":  # pragma: no cover - CLI entry point
    sys.exit(main(sys.argv[1:]))
