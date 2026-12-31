"""從 CHANGELOG.md 最上面那一版，做出 Release 的版本號和說明。
用法：python3 tools/release_notes.py version    印出版本號
      python3 tools/release_notes.py notes      印出說明（要先打包好 dist/ 裡的 zip）"""
import re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
m = re.search(r"^## (v\d+\.\d+\.\d+)（.+?）\n(.*?)(?=^## v|\Z)", (ROOT / "CHANGELOG.md").read_text(encoding="utf-8"), re.S | re.M)
if not m:
    sys.exit("CHANGELOG.md 裡找不到版本，標題要寫成：## v0.1.0（2026-12-31）")
if sys.argv[1:] == ["version"]:
    print(m[1])
elif sys.argv[1:] == ["notes"]:
    print("**怎麼下載：** 在下面的 Assets 點你要的那一課，下載後先解壓縮，再打開裡面的 `README.txt`。\n")
    print("| 檔案 | 哪一課 |\n|---|---|")
    order = lambda z: [int(n) for n in z.stem.split("-")[:2]]
    for z in sorted((ROOT / "dist").glob("*.zip"), key=order):
        title = next(ROOT.glob(f"[0-9][0-9]-*/{z.stem}/README.md")).read_text(encoding="utf-8").split("\n")[0]
        print(f"| `{z.name}` | {title.lstrip('# ')} |")
    print("\nSource code 那兩個是整個倉庫，只要一課的話不用下載。\n\n---\n\n" + m[2].strip())
else:
    sys.exit(__doc__)
