(function () {
  const storyEl = document.getElementById("story");
  const choicesEl = document.getElementById("choices");
  const art = document.getElementById("art");
  const page = document.querySelector(".page");
  const leaf = document.getElementById("leaf");
  const hud = document.getElementById("hud");
  const medalsEl = document.getElementById("medals");
  const statusEl = document.getElementById("status");
  const restartBtn = document.getElementById("restart");
  const pin = document.getElementById("pin");
  const pinText = document.getElementById("pin-text");

  // The ten values, in the order the medallions are found. Each has a
  // matching variable in story.ink (s_curiosity and so on).
  const VALUES = ["Curiosity", "Patience", "Perseverance", "Courage", "Honesty",
    "Compassion", "Respect", "Responsibility", "Teamwork", "Loyalty"];

  // Progress is kept in the browser so a reader can come back later.
  // Change the number if story.ink changes in a way old saves can't follow.
  const SAVE_KEY = "guardians-of-los-gatitos-b-save-2";

  // The places on the map, in the order their medallions are found.
  // Must match the choice text in the map knot of story.ink.
  // Option B: the trail map shown above the choices while the friends walk.
  const trail = document.getElementById("trail");
  const peek = document.getElementById("peek");   // the riddle, when asked for
  const trailNote = document.getElementById("trail-note");
  const ARROWS = { north: "↑", northeast: "↗", east: "→", southeast: "↘", south: "↓", southwest: "↙", west: "←", northwest: "↖" };
  const PLACE_KEYS = ["oak", "pond", "mountain", "cave", "bunkhouse", "bridge", "cemetery", "windmill", "bell", "point"];
  const PLACES = ["The old oak by the road", "The fishing pond", "Cross Mountain", "Whispering Shadows Cave",
    "The old bunkhouse", "The Willow Creek bridge", "The old cemetery", "The old windmill",
    "The ruins beside the barn", "Friendship Point"];

  // How the reader can tell what a choice did:
  //   * a NEW PAGE (a # CLEAR tag) turns like the page of a book;
  //   * ADDED TEXT is typed out a letter at a time in black with a red glow,
  //     like the red dot of a laser. The page scrolls to follow it, and the
  //     glow fades once the typing is done. A tap on the page finishes the
  //     typing at once.
  const TURN_OUT_MS = 260;   // the old page lifting away (matches style.css)
  const TYPE_MS = 28;        // time per letter
  const PAUSE_MS = 240;      // extra pause after . ! ? and between paragraphs
  const GLOW_MS = 2500;      // how long the glow stays after typing ends,
                             // before it fades (the fade itself is in style.css)
  const calm = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

  let story;
  let ended = false;
  let busy = false;          // true while a page is turning
  let typing = null;         // the typing in progress, if any: { finish() }
  // The riddle being solved: { chapter, html }. Kept so it can be read on any page.
  let riddle = null;

  function start() {
    try { localStorage.removeItem(SAVE_KEY); } catch (e) { /* private mode */ }
    story = new inkjs.Story(storyContent);
    storyEl.innerHTML = "";
    riddle = null;
    continueStory();
  }

  // Split "KEY: value" tags into { key, value }.
  function parseTag(tag) {
    const i = tag.indexOf(":");
    return i < 0
      ? { key: tag.trim().toUpperCase(), value: "" }
      : { key: tag.slice(0, i).trim().toUpperCase(), value: tag.slice(i + 1).trim() };
  }

  function continueStory() {
    // Read everything up to the next choice first, so we know whether this
    // is a new page or more text for the page already showing.
    let grid = false;
    let newPage = false;
    let image = null;
    let lines = [];
    ended = false;
    while (story.canContinue) {
      const text = story.Continue().trim();
      const classes = [];
      for (const tag of story.currentTags) {
        const { key, value } = parseTag(tag);
        if (key === "CLEAR") { newPage = true; lines = []; }
        if (key === "IMAGE") image = value;
        if (key === "CLASS") classes.push(value);
        if (key === "GRID") grid = true;
        if (key === "ENDING") ended = true;
      }
      if (text) lines.push({ text, classes });
    }

    const show = () => {
      if (newPage) storyEl.innerHTML = "";
      if (image) setImage(image);
      settle();
      const added = lines.map((line, i) => {
        const p = document.createElement("p");
        p.textContent = line.text;
        if (line.classes.length) p.className = line.classes.join(" ");
        // "typed" stays for good; "fresh" is the glow and is taken away later.
        if (!newPage) p.classList.add("typed", "fresh");
        storyEl.appendChild(p);
        return p;
      });
      choicesEl.classList.toggle("grid", grid);
      rememberRiddle();
      showChoices();
      updateHud();
      updatePin();
      save();
      if (newPage) {
        page.scrollTop = 0;
        turnIn();
      } else if (added.length) {
        scrollTo(added[0]);
        typeOut(added);
      }
    };

    if (newPage && storyEl.childElementCount && !calm) {
      busy = true;
      leaf.classList.remove("turn-in");
      leaf.classList.add("turn-out");
      setTimeout(() => { leaf.classList.remove("turn-out"); busy = false; show(); }, TURN_OUT_MS);
    } else {
      show();
    }
  }

  // The new page settling into place.
  function turnIn() {
    if (calm) return;
    leaf.classList.remove("turn-in");
    void leaf.offsetWidth;            // restart the animation
    leaf.classList.add("turn-in");
  }

  // Types the added paragraphs out one letter at a time. Each paragraph keeps
  // its full text from the start (the part not yet typed is see-through), so
  // lines never jump about as the words arrive.
  function typeOut(paragraphs) {
    const glowing = () => setTimeout(() => paragraphs.forEach(p => p.classList.remove("fresh")), GLOW_MS);
    if (calm) { glowing(); return; }

    const parts = paragraphs.map(p => {
      const full = p.textContent;
      const typed = document.createElement("span");
      const rest = document.createElement("span");
      rest.className = "untyped";
      rest.textContent = full;
      p.textContent = "";
      p.append(typed, rest);
      p.classList.add("pending");
      return { p, typed, rest, full, n: 0 };
    });
    choicesEl.classList.add("waiting");
    let current = 0;
    let timer = null;

    const finish = () => {
      if (typing !== me) return;
      clearTimeout(timer);
      parts.forEach(part => { part.p.textContent = part.full; part.p.classList.remove("pending"); });
      choicesEl.classList.remove("waiting");
      typing = null;
      glowing();
    };
    const me = { finish };
    typing = me;

    const step = () => {
      const part = parts[current];
      if (!part) return finish();
      if (part.n === 0) { part.p.classList.remove("pending"); follow(part.p); }
      part.n++;
      part.typed.textContent = part.full.slice(0, part.n);
      part.rest.textContent = part.full.slice(part.n);
      let wait = TYPE_MS;
      if (part.n >= part.full.length) { current++; wait = PAUSE_MS; }
      else if (/[.!?]/.test(part.full[part.n - 1]) && part.full[part.n] === " ") wait = PAUSE_MS;
      timer = setTimeout(step, wait);
    };
    step();
  }

  // Added text that is no longer new goes back to looking like the rest.
  function settle() {
    if (typing) typing.finish();
    storyEl.querySelectorAll(".fresh").forEach(p => p.classList.remove("fresh"));
  }

  // Where an element sits inside the scrolling page, below the pinned riddle.
  function topOf(el) {
    const pinned = pin.hidden ? 0 : pin.offsetHeight + 8;
    return el.getBoundingClientRect().top - page.getBoundingClientRect().top + page.scrollTop - pinned - 12;
  }

  // Scroll gently so added text starts near the top of the page, but only
  // when some of it (or the choices after it) would otherwise be out of sight.
  function scrollTo(el) {
    if (choicesEl.getBoundingClientRect().bottom <= page.getBoundingClientRect().bottom) return;
    page.scrollTo({ top: Math.max(0, topOf(el)), behavior: calm ? "auto" : "smooth" });
  }

  // Keep the paragraph being typed in view.
  function follow(el) {
    if (el.getBoundingClientRect().bottom <= page.getBoundingClientRect().bottom - 8) return;
    page.scrollTo({ top: Math.max(0, topOf(el)), behavior: "smooth" });
  }

  function setImage(src) {
    if (art.getAttribute("src") === src) return;
    art.classList.remove("shown");
    art.onload = () => art.classList.add("shown");
    art.src = src;
  }

  // When a page shows a riddle, keep a copy for the pinned panel.
  function rememberRiddle() {
    const lines = storyEl.querySelectorAll("p.riddle");
    if (!lines.length) return;
    riddle = {
      chapter: story.variablesState["chapter"],
      html: Array.from(lines, p => p.outerHTML).join(""),
    };
  }

  // The pinned riddle: offered on every page from when a riddle is first read
  // until its medallion is found, except on pages that already show it.
  function updatePin() {
    const solving = riddle && riddle.chapter === story.variablesState["chapter"];
    const onPage = !!storyEl.querySelector("p.riddle");
    // While walking the ranch the riddle is a button, not a pinned bar.
    const walking = story.currentChoices.some(c => c.text === "Study the old map");
    pin.hidden = !solving || onPage || ended || walking;
    pin.open = false;
    pinText.innerHTML = solving ? riddle.html : "";
  }

  function addButton(text, onclick) {
    const b = document.createElement("button");
    b.type = "button";
    b.textContent = text;
    b.onclick = onclick;
    choicesEl.appendChild(b);
    return b;
  }

  // While the friends are walking the ranch, the trail map takes the place
  // of the picture. It marks where they are and where medallions have been
  // found. Pictures are for the scenes at each place. Returns true when walking.
  function updateTrail() {
    const v = story.variablesState;
    const walking = story.currentChoices.some(c => c.text === "Study the old map");
    trail.hidden = !walking;
    art.hidden = walking;
    if (!walking) return false;
    const pointShown = !!v["point_known"] && v["chapter"] === 10;
    trail.classList.toggle("point-known", pointShown);
    trail.querySelectorAll("g").forEach(g => {
      const key = g.id.slice(2);
      const n = PLACE_KEYS.indexOf(key);
      g.classList.toggle("here", key === v["here"]);
      g.classList.toggle("found", n >= 0 && n < v["found"]);
    });
    trailNote.textContent = "The red dot shows where the friends are. Gold marks a medallion already found.";
    return true;
  }

  function showChoices() {
    choicesEl.innerHTML = "";
    const found = story.variablesState["found"];
    peek.hidden = true;
    if (updateTrail()) {
      // While walking, the riddle is not pinned over the page. It is a
      // button instead, like the trail map.
      pin.hidden = true;
      if (riddle && riddle.chapter === story.variablesState["chapter"]) {
        const read = addButton("Read the riddle again", () => {
          if (busy || typing) return;
          peek.innerHTML = riddle.html;
          peek.hidden = !peek.hidden;
          read.textContent = peek.hidden ? "Read the riddle again" : "Put the riddle away";
          read.setAttribute("aria-expanded", String(!peek.hidden));
          if (!peek.hidden) peek.scrollIntoView({ block: "nearest", behavior: calm ? "auto" : "smooth" });
        });
        read.classList.add("look");
        read.setAttribute("aria-expanded", "false");
      }
    }
    let rose = null;   // the compass the direction choices are laid out on
    story.currentChoices.forEach(choice => {
      const b = addButton(choice.text, () => {
        if (busy || typing) return;
        // Only CLEAR tags start a new page, so the text that follows a
        // choice can stay on the same page.
        story.ChooseChoiceIndex(choice.index);
        continueStory();
      });
      // A path ("North: The fishing pond") goes on the compass, in the
      // cell for its direction, as an arrow with the place's name under it.
      const way = /^(North|Northeast|East|Southeast|South|Southwest|West|Northwest): (.+)$/.exec(choice.text);
      if (way) {
        if (!rose) {
          rose = document.createElement("div");
          rose.className = "compass";
          rose.setAttribute("role", "group");
          rose.setAttribute("aria-label", "Paths from here");
          const hub = document.createElement("span");
          hub.className = "hub";
          hub.setAttribute("aria-hidden", "true");
          // A compass needle: the red half points north, the white half south.
          hub.innerHTML = '<svg viewBox="0 0 40 40"><polygon points="20,5 25,20 15,20" fill="#b3261e"/>' +
            '<polygon points="20,35 25,20 15,20" fill="#fff" stroke="#b9a88c" stroke-width=".8"/>' +
            '<circle cx="20" cy="20" r="2.2" fill="#6b4423"/></svg>';
          rose.appendChild(hub);
          choicesEl.insertBefore(rose, b);
        }
        const dir = way[1].toLowerCase();
        b.className = "way " + dir;
        b.textContent = "";
        const arrow = document.createElement("span");
        arrow.className = "arrow";
        arrow.setAttribute("aria-hidden", "true");
        arrow.textContent = ARROWS[dir];
        const name = document.createElement("span");
        name.className = "name";
        name.textContent = way[2];
        b.append(arrow, name);
        b.setAttribute("aria-label", "Go " + dir + " to " + way[2]);
        rose.appendChild(b);
      }
      // On the map, dim the places whose medallion has already been found.
      // A path is labelled "North: The fishing pond"
      const place = PLACES.indexOf(choice.text.split(": ").pop());
      if (place >= 0 && place < found) {
        b.classList.add("solved");
        b.title = "The medallion here has been found";
        b.setAttribute("aria-label", (b.getAttribute("aria-label") || choice.text) + " (medallion already found here)");
      }
    });
    // The story has ended (-> END): offer a fresh start.
    if (!story.currentChoices.length) addButton("Play again", start);
  }

  // The row of ten medallions under the picture.
  function updateHud() {
    const v = story.variablesState;
    const found = v["found"];
    let stars = 0;
    medalsEl.innerHTML = "";
    VALUES.forEach((name, i) => {
      const isFound = i < found;
      const earned = !!v["s_" + name.toLowerCase()];
      if (earned) stars++;
      const li = document.createElement("li");
      li.className = "medal" + (isFound ? " found" : "") + (earned ? " earned" : "");
      li.textContent = isFound ? "★" : String(i + 1);
      const state = isFound ? "earned" : "not found yet";
      li.title = isFound ? name + ": " + state : "Medallion " + (i + 1) + ": " + state;
      li.setAttribute("aria-label", li.title);
      medalsEl.appendChild(li);
    });
    const count = (n, word) => n + " " + word + (n === 1 ? "" : "s");
    statusEl.textContent = "Rank: " + v["rank_name"] + " · " + found + " of 10 medallions";
    // Hidden on the title page, shown once the story is under way.
    hud.hidden = !!storyEl.querySelector("p.title");
    // The links to the other versions of the game show only on the title page.
    const onTitle = !!storyEl.querySelector("p.title");
    // The place the friends are in, at the top of every page of the story.
    const whereEl = document.getElementById("where");
    const n = PLACE_KEYS.indexOf(v["here"]);
    whereEl.textContent = n >= 0 ? PLACES[n] : v["here"] === "barn" ? "The barn" : "The ranch house";
    whereEl.hidden = onTitle;
    document.getElementById("levels").hidden = !onTitle;
    // On the title page the three level buttons stand in for the story's own
    // "Start the story" choice, which stays hidden.
    choicesEl.hidden = onTitle;
  }

  function save() {
    try {
      if (ended) { localStorage.removeItem(SAVE_KEY); return; }
      localStorage.setItem(SAVE_KEY, JSON.stringify({
        state: story.state.ToJson(),
        html: cleanHtml(),
        image: art.getAttribute("src") || "",
        grid: choicesEl.classList.contains("grid"),
        riddle: riddle,
      }));
    } catch (e) { /* storage unavailable: the game still works, it just won't resume */ }
  }

  // The page's text without the "just added" highlighting.
  function cleanHtml() {
    const copy = storyEl.cloneNode(true);
    copy.querySelectorAll(".fresh, .pending").forEach(p => {
      p.textContent = p.textContent;      // drop the typing spans, keep the words
      p.classList.remove("fresh", "pending");
      if (!p.className) p.removeAttribute("class");
    });
    return copy.innerHTML;
  }

  // Picks up where the reader left off, if there is a saved game that still
  // fits this version of the story.
  function resume() {
    try {
      const saved = JSON.parse(localStorage.getItem(SAVE_KEY));
      if (!saved || !saved.state) return false;
      story = new inkjs.Story(storyContent);
      story.state.LoadJson(saved.state);
      if (!story.currentChoices.length) return false;
      storyEl.innerHTML = saved.html;
      if (saved.image) setImage(saved.image);
      choicesEl.classList.toggle("grid", !!saved.grid);
      riddle = saved.riddle || null;
      rememberRiddle();
      showChoices();
      updateHud();
      updatePin();
      return true;
    } catch (e) {
      return false;
    }
  }

  // A tap or click on the page (not on a button) finishes the typing at once.
  page.addEventListener("click", e => {
    if (typing && !e.target.closest("button, summary")) typing.finish();
  });

  restartBtn.onclick = () => {
    if (confirm("Start the story over from the beginning? Your medallions will be put back in their hiding places.")) start();
  };

  // Leaves the title page: takes the story's own "Start the story" choice.
  // Tries again shortly if a page turn is still under way.
  function begin() {
    if (!storyEl.querySelector("p.title")) return;
    const first = choicesEl.querySelector("button");
    if (first) first.click();
    setTimeout(begin, 150);
  }
  document.getElementById("begin").onclick = begin;

  if (!resume()) start();
  // A link from another version (?play) goes straight into the story.
  if (new URLSearchParams(location.search).has("play")) begin();
})();
