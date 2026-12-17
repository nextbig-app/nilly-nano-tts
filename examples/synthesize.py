"""Create a new WAV with the bundled runtime. No third-party packages are needed."""
import platform
import subprocess
import sys
from pathlib import Path

if len(sys.argv) != 3:
    sys.exit("Usage: python3 examples/synthesize.py TEXT NEW.wav")
root = Path(__file__).resolve().parents[1]
binary = root / "nilly-nano"
if sys.platform == "win32":
    builds = list((root / "runtime").glob("nilly-nano-windows-*.exe"))
    cpu = platform.machine().lower()
    arch = {"x86_64": "amd64", "aarch64": "arm64", "x86": "i686", "i386": "i686"}.get(cpu, cpu)
    binary = builds[0] if len(builds) == 1 else root / "runtime" / f"nilly-nano-windows-{arch}.exe"
    if not binary.is_file():
        sys.exit("Download the Windows package for your processor.")
subprocess.run([binary, "-o", sys.argv[2], "--", sys.argv[1]], check=True)
