// Runs tools/simulate-languages.js inside the app and writes the result into magic-library.json.
//   node tools/run-simulation.js [seed] [--dry]
// Replaces every language, orthography and roster character. Needs Playwright with Chromium.
// --dry prints the report without writing. Afterwards, click "Load from repo" in the Library tab.
const fs = require("fs"), path = require("path"), os = require("os");
const { chromium } = require("playwright");
const root = path.join(__dirname, "..");
const seed = +(process.argv.find(a => /^\d+$/.test(a)) || 26), dry = process.argv.includes("--dry");

(async () => {
  const html = fs.readFileSync(path.join(root, "index.html"), "utf8");
  const expose = `window.__t = {lib, langCache, uid, LANG_V, langState, nameLanguage, capFirst, spell, genWord, rngFrom};\n})();`;
  const at = html.lastIndexOf("})();");
  const tmp = path.join(os.tmpdir(), "klitrpg-sim.html");
  fs.writeFileSync(tmp, html.slice(0, at) + expose + html.slice(at + 5));
  const libPath = path.join(root, "magic-library.json"), data = JSON.parse(fs.readFileSync(libPath, "utf8"));

  const browser = await chromium.launch(), page = await browser.newPage();
  await page.route("**/*", r => r.request().url().startsWith("file:") ? r.continue() : r.abort());
  await page.goto("file://" + tmp);
  await page.evaluate(d => { localStorage.clear(); localStorage.setItem("latentgen:library", JSON.stringify({...d, languages:[], scripts:[], roster:[]})); }, data);
  await page.reload();
  await page.addScriptTag({content: fs.readFileSync(path.join(__dirname, "simulate-languages.js"), "utf8")});
  const res = await page.evaluate(s => { const r = simulate(window.__t, s); return JSON.parse(JSON.stringify(r)); }, seed);
  await browser.close();
  console.log(JSON.stringify(res.report, null, 1));
  if (dry) return;
  data.languages = res.languages; data.scripts = res.scripts; data.roster = []; data.savedAt = new Date().toISOString();
  fs.writeFileSync(libPath, JSON.stringify(data, null, 2) + "\n");
  console.log("wrote", libPath);
})();
