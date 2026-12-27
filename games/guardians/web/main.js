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
  const SAVE_KEY = "guardians-of-los-gatitos-save-5";

  // The places on the map, in the order their medallions are found.
  // Must match the choice text in the map knot of story.ink.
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
    pin.hidden = !solving || onPage || ended;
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

  // The places on the map are listed in a different order in every game, and
  // in the same order all through one game: the story picks map_seed once, at
  // the start, and it is saved with the rest of the story. Choices that are
  // not places (studying the map, asking Erin) stay last, in their own order.
  function mapOrder(choices) {
    const seed = story.variablesState["map_seed"];
    if (!seed || !choices.some(c => PLACES.includes(c.text))) return choices;
    // A small seeded random number generator (mulberry32).
    let a = seed >>> 0;
    const rand = () => {
      a = (a + 0x6D2B79F5) >>> 0;
      let t = a;
      t = Math.imul(t ^ (t >>> 15), t | 1);
      t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
      return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
    };
    const order = PLACES.slice();
    for (let i = order.length - 1; i > 0; i--) {
      const j = Math.floor(rand() * (i + 1));
      [order[i], order[j]] = [order[j], order[i]];
    }
    const rank = c => { const i = order.indexOf(c.text); return i < 0 ? order.length : i; };
    return choices.slice().sort((x, y) => rank(x) - rank(y) || x.index - y.index);
  }

  function showChoices() {
    choicesEl.innerHTML = "";
    const found = story.variablesState["found"];
    mapOrder(story.currentChoices).forEach(choice => {
      const b = addButton(choice.text, () => {
        if (busy || typing) return;
        // Only CLEAR tags start a new page, so the text that follows a
        // choice can stay on the same page.
        story.ChooseChoiceIndex(choice.index);
        continueStory();
      });
      // On the map, dim the places whose medallion has already been found.
      const place = PLACES.indexOf(choice.text);
      if (place >= 0 && place < found) {
        b.classList.add("solved");
        b.title = "The medallion here has been found";
        b.setAttribute("aria-label", choice.text + " (medallion already found here)");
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
