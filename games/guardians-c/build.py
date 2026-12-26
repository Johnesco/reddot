#!/usr/bin/env python3
"""Builds Option C: story.src -> story.ni -> Glulx -> the web player in web/.

Run with:  python build.py
Needs Inform 7 installed (C:\\Program Files\\Inform7IDE) and the Parchment
player files from the text-games workspace (C:\\code\\text-games\\i7\\tools).
The built web/ folder is committed, so the site build needs none of this.
"""
import re, shutil, subprocess, sys
from pathlib import Path

here = Path(__file__).resolve().parent
I7 = Path(r"C:\Program Files\Inform7IDE")
TOOLS = Path(r"C:\code\text-games\i7\tools")

# Inform wants tabs for indents; story.src uses four spaces.
src = (here / "story.src").read_text(encoding="utf-8")
ni = re.sub(r"^((?:    )+)", lambda m: "\t" * (len(m.group(1)) // 4), src, flags=re.M)
(here / "story.ni").write_text(ni, encoding="utf-8", newline="\n")

def run(*args):
    r = subprocess.run([str(a) for a in args], cwd=here)
    if r.returncode:
        sys.exit(r.returncode)

run(I7 / "Compilers" / "inform7.exe", "-internal", I7 / "Internal", "-source", "story.ni", "-o", "story.i6", "-silence")
run(I7 / "Compilers" / "inform6.exe", "-w", "-G", "story.i6", "guardians.ulx")
(here / "story.i6").unlink()
print("Compiled guardians.ulx")

if "--compile-only" not in sys.argv:
    run(sys.executable, TOOLS / "web" / "setup_web.py", "--title", "The Legacy of the Guardians of Los Gatitos",
        "--ulx", "guardians.ulx", "--out", "web")
    # The site serves the folder, so the player must be its index page.
    shutil.copyfile(here / "web" / "play.html", here / "web" / "index.html")
    print("Wrote web/index.html")
