// Assembles the whole site into _site/:
//   web/                 -> _site/                 (copied as-is)
//   games/<name>/web/    -> _site/games/<name>/    (after running that game's build)
// Run with:  node scripts/build-site.mjs
import { execSync } from "node:child_process";
import { cpSync, existsSync, readdirSync, rmSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const out = join(root, "_site");
rmSync(out, { recursive: true, force: true });
cpSync(join(root, "web"), out, { recursive: true });

const gamesDir = join(root, "games");
for (const name of existsSync(gamesDir) ? readdirSync(gamesDir) : []) {
  const game = join(gamesDir, name);
  if (!existsSync(join(game, "web"))) continue;
  if (existsSync(join(game, "package.json"))) {
    execSync("npm ci && npm run build", { cwd: game, stdio: "inherit" });
  }
  cpSync(join(game, "web"), join(out, "games", name), { recursive: true });
  console.log(`Added /games/${name}/`);
}
