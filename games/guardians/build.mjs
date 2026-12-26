// Build: compiles story.ink into a script the web page loads,
// and copies the ink runtime into web/.
// Run with:  npm run build
import { execFileSync } from "node:child_process";
import { readFileSync, writeFileSync, copyFileSync } from "node:fs";

execFileSync(process.execPath, ["node_modules/inkjs/bin/inkjs-compiler.js", "story.ink", "-o", "web/story.json"], { stdio: "inherit" });
// Wrap the JSON in a script so the page works when opened straight from disk.
const json = readFileSync("web/story.json", "utf8").replace(/^\uFEFF/, "");
writeFileSync("web/story.js", `var storyContent = ${json};\n`);
console.log("Built web/story.js from story.ink");

copyFileSync("node_modules/inkjs/dist/ink.js", "web/ink.js");
