# Franklin and the Red Dot Ranger: interactive story

An Ink choose-your-path adaptation of the picture book by Richard Hildreth.
Good choices move the story forward. Wrong turns show a "Stop and think" card,
then send the reader back to choose again.

## Two versions

| Page | Story file | What it is |
|---|---|---|
| `web/index.html` | `story.ink` | Wrong turns show a stop-and-think card and send the reader back |
| `web/branching.html` | `story-branching.ink` | Really branches: side paths rejoin the story, and some lead to unhappy endings where the reader starts over |
| `web/chart.html`, `web/chartbranching.html` | | Story maps of each version (snapshots, not rebuilt automatically) |

## Edit, build, play

- Write the stories in `story.ink` and `story-branching.ink` (one file each).
- Build: `npm run build` (compiles both into `web/`)
- Play: open `web/index.html` in a browser, or serve the folder:
  `python -m http.server 8123 --directory web`

## Story conventions (see the header of story.ink)

| In story.ink | Does |
|---|---|
| `+ [choice]` | good choice, always available |
| `* [choice] -> think(-> knot, "message")` | wrong turn: stop-and-think card, then back; disappears once tried |
| `# IMAGE: images/p05.jpg` | show an illustration |
| `# CLEAR` | start a fresh page |
| `# CLASS: name` | style a line (title, think, badge…) |

## Files

- `web/images/` contains the illustrations taken from the author's PDF (p01 to p16 = book pages 1 to 16)
- `web/THIRD-PARTY-NOTICES.txt` is the inkjs MIT license notice; ship it with the game
- `build.mjs` is the build script
