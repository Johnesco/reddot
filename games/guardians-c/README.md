# The Legacy of the Guardians of Los Gatitos: Option C (typed commands, Inform 7)

One of several versions being made to show the author. Option A is in `../guardians/`
and Option B in `../guardians-b/`. This version is the same game as Option B (walk the
ranch, search each place), but written in Inform 7: the reader types what Franklin does.

## How it plays

- **Typed commands.** `NORTH`, `SEARCH`, `LOOK UP`, `EXAMINE MIRROR`, `CALL ERIN` and so on.
  `HELP` lists them. The story is told in the second person ("You are Franklin").
- **Walking and searching.** The ranch has the same layout as Option B. `SEARCH` in the
  right place starts that chapter's scene. `MAP` shows the ranch and where you are.
- **Clues.** `HINT` thinks the riddle over with Ellie; `TALK TO ERIN`, at the ranch house,
  gives a plain clue. Inside a scene, `HINT` instead suggests a command to try, and is not counted.
- **Wrong turns.** A wrong move prints "Whoa there, partner!" and is counted. Where the
  story asks what Franklin says or decides, the reader answers with a number.
- **Medallions and rank.** A medallion found is earned in full. Rank follows the medallions
  found. Wrong turns and hints are shown once, at the very end.
- **No dead ends.** The story cannot be lost or left unwinnable.

## Edit, build, play, test

- Write the story in `story.src` (four-space indents; the build turns them into tabs).
- Build: `python build.py` compiles it and writes the web player into `web/`.
  This needs Inform 7 and the Parchment files from `C:\code\text-games\i7\tools`.
  The built `web/` folder is committed, so the site build needs neither.
- Play: `python -m http.server 8084 --directory web`, then open http://localhost:8084
- Test: `tests/best.txt` and `tests/worst.txt` are full playthroughs. Run one with
  `C:/code/text-games/i7/tools/interpreters/glulxe.exe guardians.ulx < tests/best.txt`

## Files

- `web/lib/parchment/` is the Parchment web interpreter (MIT License) and the encoded story
- `web/index.html` is a copy of the generated `web/play.html`
- `web/play.html` has one hand edit, the "More below" button near the end. `build.py` keeps it,
  but running `setup_web.py --force` would write over it.
