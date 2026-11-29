// Build: story.ink -> web/story.js (+ copies the ink runtime into web/)
// Run with:  npm run build
import { execFileSync } from "node:child_process";
import { readFileSync, writeFileSync, copyFileSync } from "node:fs";

execFileSync(process.execPath, ["node_modules/inkjs/bin/inkjs-compiler.js", "story.ink", "-o", "web/story.json"], { stdio: "inherit" });

// Wrap the JSON in a script so index.html works when opened straight from disk.
const json = readFileSync("web/story.json", "utf8").replace(/^﻿/, "");
writeFileSync("web/story.js", `var storyContent = ${json};\n`);
copyFileSync("node_modules/inkjs/dist/ink.js", "web/ink.js");
console.log("Built web/story.js. Open web/index.html to play.");
