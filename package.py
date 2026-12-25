"""Build an installable ZIP containing only RVPanel, its docs and license."""
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED

root = Path(__file__).resolve().parent
target = root / "dist" / "RVPanel.zip"
target.parent.mkdir(exist_ok=True)
with ZipFile(target, "w", ZIP_DEFLATED) as archive:
    for name in ("enabled.txt", "Scripts/main.lua", "README-EN.txt", "README-TR.txt"):
        archive.write(root / "RVPanel" / name, "RVPanel/" + name)
    archive.write(root / "LICENSE", "RVPanel/LICENSE")
print(target)
