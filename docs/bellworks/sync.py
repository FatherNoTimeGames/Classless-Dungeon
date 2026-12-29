"""Package the two source records for Godot. Run with --check in CI."""
import json
from pathlib import Path
import sys

root = Path(__file__).resolve().parent
out = root.parents[1] / "game" / "content" / "bellworks.json"
data = {"generated": "Edit docs/bellworks and run sync.py"}
for kind in ("layout", "missions"):
    data[kind] = json.loads((root / (kind + ".json")).read_text(encoding="utf-8"))
payload = json.dumps(data, separators=(",", ":")) + "\n"
if "--check" in sys.argv:
    if out.read_text(encoding="utf-8") != payload:
        sys.exit("Stale Godot data. Run python3 docs/bellworks/sync.py")
else:
    out.write_text(payload, encoding="utf-8")
