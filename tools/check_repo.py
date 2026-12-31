"""發新版之前的檢查：檔名、檔案大小、說明裡的連結、每一課有沒有說明。
用法：在倉庫最上層執行  python3 tools/check_repo.py    看到「都沒問題」才發版。"""
import re, subprocess, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
files = [f for f in subprocess.run(["git", "ls-files", "-z"], cwd=ROOT, capture_output=True, check=True, text=True).stdout.split("\0") if f]
bad = []
for f in files:
    p = ROOT / f
    if not re.fullmatch(r"[A-Za-z0-9._/-]+", f):
        bad.append(f"檔名只能用英文、數字、點、底線、連字號：{f}")
    if p.stat().st_size > 20 * 1024 * 1024:
        bad.append(f"超過 20 MB，請改放 Release：{f}")
    if f.endswith(".md"):
        for link in re.findall(r"\]\(([^)#]+)\)", p.read_text(encoding="utf-8")):
            if not link.startswith(("http", "../../releases")) and not (p.parent / link).exists():
                bad.append(f"連結找不到檔案：{f} → {link}")
    if f.endswith((".R", ".py", ".sh", ".csv", ".md")) and b"\r" in p.read_bytes():
        bad.append(f"換行要用 LF：{f}")
for d in {"/".join(f.split("/")[:2]) for f in files if re.match(r"\d\d-[^/]+/\d+-\d+-", f)}:
    if f"{d}/README.md" not in files:
        bad.append(f"這一課沒有 README.md：{d}")
print("\n".join(bad) if bad else f"都沒問題，看了 {len(files)} 個檔案")
sys.exit(bool(bad))
