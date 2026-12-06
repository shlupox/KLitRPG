// Runs the Historical Linguistics generator (built into index.html) headless and writes the result into
// magic-library.json. This grows the older abstract tree; the app's History generator (Library → Map) grows the tree
// from the map's peoples instead.
//   node tools/run-simulation.js [seed] [--dry] [--set key=value ...]
// Settings start from the library's last run (historicalLinguistics), then the seed and any --set overrides,
// e.g. --set generations=6 --set signed=2 (per-family settings live in historicalLinguistics.lineages, species merges in historicalLinguistics.species). Replaces every language and orthography and empties the roster.
// Needs Playwright with Chromium. Afterwards, click "Load from repo" in the Library tab.
const fs = require("fs"), path = require("path"), os = require("os");
const { chromium } = require("playwright");
const root = path.join(__dirname, ".."), argv = process.argv.slice(2);
const dry = argv.includes("--dry"), seedArg = argv.find(a => /^\d+$/.test(a));
const sets = {}; argv.forEach((a, i) => { if (a === "--set" && argv[i + 1]){ const [k, v] = argv[i + 1].split("="); sets[k] = v === "true" ? true : v === "false" ? false : isNaN(+v) || v === "" ? v : +v; } });

(async () => {
  const html = fs.readFileSync(path.join(root, "index.html"), "utf8");
  const at = html.lastIndexOf("})();");
  const tmp = path.join(os.tmpdir(), "klitrpg-sim.html");
  fs.writeFileSync(tmp, html.slice(0, at) + "window.__t = {lib, simulateHistory, HL_DEFAULTS, protoLang, hlProtoLineage, hlMigrate};\n})();" + html.slice(at + 5));
  const libPath = path.join(root, "magic-library.json"), data = JSON.parse(fs.readFileSync(libPath, "utf8"));
  const P = {...(data.historicalLinguistics || {}), ...sets};
  if (seedArg) P.seed = +seedArg;

  const browser = await chromium.launch(), page = await browser.newPage();
  await page.route("**/*", r => r.request().url().startsWith("file:") ? r.continue() : r.abort());
  await page.goto("file://" + tmp);
  await page.evaluate(d => { localStorage.clear(); localStorage.setItem("latentgen:library", JSON.stringify({...d, languages:[], scripts:[], roster:[]})); }, data);
  await page.reload();
  const res = await page.evaluate(P => { const T = window.__t, r = T.simulateHistory(P);
    return JSON.parse(JSON.stringify({languages:r.languages, scripts:r.scripts, report:r.report, warnings:r.warnings, params:{...T.HL_DEFAULTS, ...T.hlMigrate(P)},
      proto:(pl => pl ? {...T.protoLang(), name:"Proto-" + pl.name, lineage:pl.id} : T.protoLang())(T.hlProtoLineage(P))}));  }, P);
  await browser.close();
  console.log(res.report); res.warnings.forEach(w => console.warn("warning:", w));
  if (dry) return;
  Object.assign(data, {languages:res.languages, scripts:res.scripts, roster:[], proto:res.proto, historicalLinguistics:res.params, savedAt:new Date().toISOString()});
  fs.writeFileSync(libPath, JSON.stringify(data, null, 2) + "\n");
  console.log("wrote", libPath);
})();
