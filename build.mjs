// Build: compiles each .ink story into a script the web pages load,
// and copies the ink runtime into web/.
// Run with:  npm run build
import { execFileSync } from "node:child_process";
import { readFileSync, writeFileSync, copyFileSync } from "node:fs";

const stories = [
  { ink: "story.ink", out: "story" },                      // web/index.html
  { ink: "story-branching.ink", out: "branching-story" },  // web/branching.html
];

for (const { ink, out } of stories) {
  execFileSync(process.execPath, ["node_modules/inkjs/bin/inkjs-compiler.js", ink, "-o", `web/${out}.json`], { stdio: "inherit" });
  // Wrap the JSON in a script so the page works when opened straight from disk.
  const json = readFileSync(`web/${out}.json`, "utf8").replace(/^﻿/, "");
  writeFileSync(`web/${out}.js`, `var storyContent = ${json};\n`);
  console.log(`Built web/${out}.js from ${ink}`);
}

copyFileSync("node_modules/inkjs/dist/ink.js", "web/ink.js");
