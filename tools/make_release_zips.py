"""把每一課打包成一個 zip，放進 dist/，給 Release 附檔用。
用法：在倉庫最上層執行  python3 tools/make_release_zips.py
只用 Python 本來就有的功能。沒有程式也沒有講義的課不打包。
zip 裡的 README.md 會換成 README.txt（純文字），讓沒用過 Git 的人用記事本就能看。"""
import re, subprocess, sys, zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "dist"
SHARED = ["LICENSE", "LICENSE-HANDOUTS.md", "DATA-SOURCES.md"]      # 每個 zip 都附
LGPL = ["licenses/LGPL-3.0.txt", "licenses/GPL-3.0.txt"]            # 有練習資料的課才附


def to_text(md):
    """簡單的 Markdown 轉純文字：拿掉符號，表格變成一行一行。"""
    out, header, code = [], False, False
    lines = md.split("\n")
    for i, s in enumerate(lines):
        if s.startswith("```"):
            code = not code
            continue
        if code:
            out.append("    " + s)
            continue
        s = re.sub(r"\[([A-Z-]+)(?:\.md)\]\([^)]*\)", r"license 資料夾的 \1.txt", s)
        s = re.sub(r"\[([^\]]+)\]\((https?://[^)]+)\)", r"\1（\2）", s)
        s = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", s)
        s = re.sub(r"<(https?://[^>]+)>", r"\1", s)
        s = s.replace("**", "").replace("`", "")
        if re.fullmatch(r"\|[-| ]+\|", s):
            continue
        if s.startswith("|"):
            cells = [c.strip() for c in s.strip("|").split("|")]
            if i + 1 < len(lines) and re.fullmatch(r"\|[-| ]+\|", lines[i + 1]):
                out.append("（" + "｜".join(cells) + "）")
            else:
                out.append("・" + "｜".join(cells))
            continue
        m = re.match(r"(#+) (.*)", s)
        if m:
            s = f"【{m[2]}】" if len(m[1]) > 1 else m[2]
        if s.startswith("回到"):
            continue
        out.append(s)
    return re.sub(r"\n{3,}", "\n\n", "\n".join(out)).strip() + "\n"


def add(z, name, data):
    info = zipfile.ZipInfo(name, (2026, 1, 1, 0, 0, 0))             # 時間固定，內容沒變 zip 就不變
    info.compress_type = zipfile.ZIP_DEFLATED
    info.external_attr = 0o644 << 16
    z.writestr(info, data)


def main():
    OUT.mkdir(exist_ok=True)
    tracked = subprocess.run(["git", "ls-files", "-z"], cwd=ROOT, capture_output=True, check=True, text=True).stdout.split("\0")
    lessons = {}
    for f in filter(None, tracked):
        p = f.split("/")
        if len(p) > 2 and re.match(r"\d\d-", p[0]) and re.match(r"\d+-\d+-", p[1]):
            lessons.setdefault("/".join(p[:2]), []).append(f)
    for folder, files in sorted(lessons.items()):
        if all(f.endswith(".md") for f in files):
            print("略過（只有說明）", folder)
            continue
        name = folder.split("/")[1]
        has_data = any(f.endswith((".csv", ".gz", ".bam", ".gtf")) and "example_results" not in f for f in files)
        with zipfile.ZipFile(OUT / f"{name}.zip", "w") as z:
            for f in sorted(files):
                data, arc = (ROOT / f).read_bytes(), name + f[len(folder):]
                if f.endswith(".md"):
                    data, arc = b"\xef\xbb\xbf" + to_text(data.decode("utf-8")).encode("utf-8"), arc[:-3] + ".txt"
                add(z, arc, data)
            for f in SHARED + (LGPL if has_data else []):
                data, arc = (ROOT / f).read_bytes(), f"{name}/license/{Path(f).name}"
                if f.endswith(".md"):
                    data, arc = b"\xef\xbb\xbf" + to_text(data.decode("utf-8")).encode("utf-8"), arc[:-3] + ".txt"
                add(z, arc, data)
        print(f"{name}.zip", (OUT / f"{name}.zip").stat().st_size // 1024, "KB")


if __name__ == "__main__":
    sys.exit(main())
