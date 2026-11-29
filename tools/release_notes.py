"""Cuts the newest section (first "## " heading up to the next one) out of CHANGELOG.md.
The release workflow writes it to RELEASE_NOTES.md, which .pkgmeta uses as the CurseForge file changelog.
Usage: python tools/release_notes.py CHANGELOG.md RELEASE_NOTES.md
"""
import sys

src, dst = sys.argv[1], sys.argv[2]
out, seen = [], False
for line in open(src, encoding="utf-8"):
    if line.startswith("## "):
        if seen:
            break
        seen = True
    if seen:
        out.append(line)
if not out:
    sys.exit("no '## ' section in " + src)
open(dst, "w", encoding="utf-8").write("".join(out).rstrip() + "\n")
print("".join(out[:1]).strip(), f"({len(out)} lines)")
