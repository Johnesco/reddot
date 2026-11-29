# Franklin and the Red Dot Ranger: interactive story

An Ink choose-your-path adaptation of the picture book by Richard Hildreth.
Good choices move the story forward. Wrong turns show a "Stop and think" card,
then send the reader back to choose again.

## Edit, build, play

- Write the story in `story.ink` (all of it is in that one file).
- Build: `npm run build` (compiles to `web/story.js`)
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
