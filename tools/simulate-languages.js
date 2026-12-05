// Simulates the growth of the language families and their orthographies, from the lineages in the library.
// It runs inside the app (it needs the language generator): tools/run-simulation.js loads index.html in a
// headless browser, exposes the generator to this file as `T`, calls simulate(T, seed) and writes the result
// into magic-library.json. The method and its reasoning are in docs/language-simulation.md.
//
// simulate(T, seed) -> {languages, scripts, report}. Deterministic for a given seed.
function simulate(T, seed){
  "use strict";
  // ---------- seeded randomness ----------
  const mk = s => () => { s = (s + 0x6D2B79F5) | 0; let t = Math.imul(s ^ s >>> 15, 1 | s); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296; };
  const gauss = r => { let u = 0, v = 0; while (!u) u = r(); while (!v) v = r(); return Math.sqrt(-2*Math.log(u)) * Math.cos(2*Math.PI*v); };
  const pickW = (r, items, w) => { const tot = w.reduce((a,b)=>a+b,0); let x = r()*tot; for (let i = 0; i < items.length; i++){ if ((x -= w[i]) < 0) return items[i]; } return items[items.length-1]; };
  const clamp = (x, a, b) => Math.max(a, Math.min(b, x));

  const D = 5;                 // generations per family: 1 root, 2 species split, 3-4 branching, 5 modern (living)
  const TARGET_MODERN = 64;
  const DEAD_RANGE = [6, 12];  // dead languages: leaves only, never a dead subtree

  // ---------- the five families: one per lineage that has species ----------
  const fams = T.lib.lineages.filter(ln => (ln.species || []).length).map(ln => {
    const sp = ln.species.map(s => ({id:s.id, name:s.name, life:+(s.lifespan ?? ln.lifespan) || 80}));
    const head = sp.find(s => s.name === ln.name) || sp[0];
    return {ln, head, others: sp.filter(s => s !== head)};
  });
  // speakers' lifespan sets the pace of change: languages change between speaker generations, so a lineage
  // whose generations are long changes less per era. rate 1 = an 80-year (human) lifespan
  const rateOf = life => clamp(80 / life, .2, 3);

  // ---------- phase 1: the tree, its geography and contacts (cheap; rerun until it meets the targets) ----------
  function growTree(r){
    const nodes = [];
    const add = o => { o.i = nodes.length; o.kids = []; nodes.push(o); if (o.parent) o.parent.kids.push(o); return o; };
    // homelands spread around a continent, each family in its own region
    const a0 = r() * Math.PI * 2;
    fams.forEach((f, k) => { const a = a0 + k * 2*Math.PI/fams.length + gauss(r)*.25, rad = 30 + gauss(r)*4;
      add({gen:1, fam:k, sp:f.head, x:50 + rad*Math.cos(a), y:50 + rad*Math.sin(a), origin:f.head.id, move:0}); });
    const place = (p, sigma) => { const dx = gauss(r)*sigma, dy = gauss(r)*sigma; return {x:p.x + dx, y:p.y + dy, move:Math.hypot(dx, dy)}; };
    const contactFor = (p, child) => { // contemporaries of the parent, weighted by closeness (a gravity model)
      const cands = nodes.filter(n => n.gen === p.gen && n !== p);
      if (!cands.length) return null;
      const d = cands.map(n => Math.hypot(n.x - child.x, n.y - child.y)), dmin = Math.min(...d);
      if (r() >= .55 * Math.exp(-dmin / 12)) return null;
      const k = pickW(r, cands.map((_, i) => i), d.map(x => Math.exp(-x / 8)));
      return {n:cands[k], d:d[k]};
    };
    const makeChild = (p, sp, sigma, extra) => {
      const c = {gen:p.gen + 1, fam:p.fam, sp, parent:p, ...place(p, sigma), ...extra};
      const k = contactFor(p, c);
      if (k){ c.contact = k.n; c.cdist = k.d; c.x = c.x*.7 + k.n.x*.3; c.y = c.y*.7 + k.n.y*.3; } // a contact zone sits between the two
      return add(c);
    };
    // generation 2: the root splits so every other species of the lineage has an origin language; the core
    // line carries on the head species
    nodes.filter(n => n.gen === 1).forEach(root => {
      const f = fams[root.fam];
      makeChild(root, f.head, 5, {});
      f.others.forEach(s => makeChild(root, s, 11, {origin:s.id, founder:true})); // a species forming is a founder event
      if (r() < .25) makeChild(root, f.head, 7, {dead:true}); // an early offshoot that dies out
    });
    // generations 3..D: a birth–death process; each line has 1-3 continuing daughters, and sometimes a
    // daughter that dies out without issue (dead branches stay single languages)
    for (let g = 2; g < D; g++){
      nodes.filter(n => n.gen === g && !n.dead).forEach(p => {
        const rate = rateOf(p.sp.life), u = r(), pSplit = clamp(.32 + .06 * (rate - 1), .2, .5);
        const k = u < pSplit * .22 ? 3 : u < pSplit ? 2 : 1;
        for (let j = 0; j < k; j++) makeChild(p, p.sp, 5.5, {});
        if (g + 1 < D && r() < .09) makeChild(p, p.sp, 6, {dead:true});
      });
    }
    return nodes;
  }
  let rs = mk(seed), nodes, tries = 0;
  for (;;){
    tries++; nodes = growTree(rs);
    const modern = nodes.filter(n => n.gen === D).length, dead = nodes.filter(n => n.dead).length;
    const perFam = fams.map((_, k) => nodes.filter(n => n.gen === D && n.fam === k).length);
    if (modern === TARGET_MODERN && dead >= DEAD_RANGE[0] && dead <= DEAD_RANGE[1] && Math.min(...perFam) >= 6) break;
    if (tries > 20000) throw new Error("no tree met the targets");
  }

  // ---------- drift strength: expected change between a language and its parent ----------
  // change ∝ speaker generations elapsed (rate from lifespan), raised by migration distance (isolation) and
  // by founder events; lognormal noise for everything else. Light < 0.75 < Moderate < 1.8 < Heavy.
  nodes.forEach(n => { if (!n.parent) return;
    const score = rateOf(n.sp.life) * (1 + n.move / 30) * (n.founder ? 1.5 : 1) * Math.exp(gauss(rs) * .3);
    n.strength = score < .75 ? "light" : score > 1.8 ? "heavy" : "moderate";
    if (n.contact) n.influence = clamp(Math.round(68 - n.cdist * 1.6 + gauss(rs) * 6), 12, 78); // nearer = deeper contact
  });

  // ---------- phase 2: bake the languages with the app's generator ----------
  T.lib.languages = []; T.langCache.clear();
  const names = new Set();
  nodes.forEach(n => {
    let lang;
    for (let attempt = 0; ; attempt++){ // roots are spoken (signed languages arise inside communities, not as family roots)
      lang = {id:T.uid("lang"), v:T.LANG_V, parentId:n.parent ? n.parent.lang.id : null, seed:Math.floor(rs()*4294967296),
        syntax:null, morphology:null, realms:[null,null], mix:null, strength:n.strength || "moderate", words:[]};
      if (n.contact){ lang.contactId = n.contact.lang.id; lang.influence = n.influence; }
      if (n.origin) lang.origins = [n.origin];
      T.lib.languages.push(lang);
      const st = T.langState(lang);
      if (!st.signed || attempt > 20) break;
      T.lib.languages.pop(); T.langCache.delete(lang.id);
    }
    T.nameLanguage(lang);
    for (let k = 1; names.has(lang.name) && k < 50; k++){ // keep names unique: another word from the same sounds
      const st = T.langState(lang), nm = T.capFirst(T.spell(T.genWord(st, T.rngFrom(lang.seed ^ (0x51ed27 * k)), 2), "readable"));
      lang.name = nm; lang.autoName = nm;
    }
    names.add(lang.name);
    n.lang = lang; n.st = T.langState(lang);
  });

  // ---------- phase 3: orthographies (rerun with new seeds until the modern era has every type) ----------
  const TYPES = ["ideogram","logography","syllabary","abjad","alphabet"];
  const feat = n => { const st = n.st, tpl = st.templates || {}, tot = Object.values(tpl).reduce((a,b)=>a+b,0) || 1;
    return {complex: Object.entries(tpl).filter(([t]) => t.includes("CC")).reduce((a,[,w])=>a+w,0) / tot,
      vowels: new Set(st.V.map(v => v.normalize("NFD").replace(/[̀́]/g, ""))).size,
      morph: st.morphology, tonal: !!st.tonal}; };
  function writeHistory(r){
    const scripts = [], out = new Map(); // node -> [script]
    const nameOf = (n, type) => `${n.lang.name} ${type}`;
    const make = (n, type, parent, how) => { const s = {id:T.uid("script"), name:nameOf(n, type), type, desc:how, parentId:parent ? parent.id : null, born:n.lang.id};
      scripts.push(s); return s; };
    // the next type when a script is carried into a language, chosen by fit (see docs/language-simulation.md)
    function nextType(type, f, adopt){
      const isoTone = f.morph === "isolating" || f.morph === "analytic" || f.tonal, rich = f.vowels >= 7;
      const opts = { // [type, weight]; "stay" keeps the type
        ideogram:   [["stay", isoTone ? .3 : .1], ["logography", f.morph === "isolating" ? 1 : 1.6]],
        logography: [["stay", isoTone ? .8 : .2], ["syllabary", (1 - f.complex) * 1.6 + (f.morph === "agglutinative" ? .6 : 0)], ["abjad", f.complex * 1.4]],
        syllabary:  [["stay", (1 - f.complex) * 1.2], ["abjad", .2 + f.complex * (rich ? .4 : 1.2)], ["alphabet", .2 + f.complex * (rich ? 1.2 : .4)]],
        abjad:      [["stay", .7 + (f.morph === "fusional" ? .6 : 0)], ["alphabet", (rich ? 1.3 : .5) + (adopt ? .5 : 0)]],
        alphabet:   [["stay", 1]],
      }[type];
      const t = pickW(r, opts.map(o => o[0]), opts.map(o => o[1]));
      return t === "stay" ? type : t;
    }
    const why = (from, to, n, f) => {
      const L = n.lang.name;
      if (from === to) return `A local form of the ${from} it came from, as written by ${L} speakers.`;
      return {
        "ideogram>logography": `Signs for ideas came to stand for words and their sounds (the rebus principle), so ${L} could write its grammar.`,
        "logography>syllabary": `Signs kept only their sound values, one per syllable, which suits ${L}'s simple syllables.`,
        "logography>abjad": `Each sign came to stand for the first consonant of its word (acrophony); ${L}'s syllables are too varied for a syllabary.`,
        "syllabary>abjad": `Syllable signs dropped their vowels to cope with ${L}'s consonant clusters.`,
        "syllabary>alphabet": `Syllable signs split into consonants and vowels to write ${L}'s clusters and ${f.vowels} vowels.`,
        "abjad>alphabet": `Spare consonant letters were put to use as vowels, which ${L}'s ${f.vowels} vowels need.`,
      }[from + ">" + to] || `Changed from ${from} to ${to} in ${L}.`;
    };
    const derive = (S, n, adopt, how0) => {
      const f = feat(n), pStep = adopt ? .8 : .5 + ({light:0, moderate:.08, heavy:.15})[n.strength];
      const to = r() < pStep ? nextType(S.type, f, adopt) : S.type;
      return make(n, to, S, (how0 ? how0 + " " : "") + why(S.type, to, n, f));
    };
    const byGen = g => nodes.filter(n => n.gen === g);
    // writing is invented independently in two or three ancient societies, as an ideogram
    const roots = byGen(1), inv = [...roots].sort(() => r() - .5).slice(0, r() < .35 ? 3 : 2);
    roots.forEach(n => out.set(n, inv.includes(n) ? [make(n, "ideogram", null, `Invented by ${n.lang.name} speakers: pictures for ideas, with no sound values.`)] : []));
    for (let g = 2; g <= D; g++) byGen(g).forEach(n => {
      const own = [], P = n.parent, K = n.contact;
      // inherited: kept as is, or carried on as a local form that may change type
      (out.get(P) || []).forEach(S => {
        // proto-writing (ideograms) is unstable and rarely survives long unchanged
        const pDerive = .16 + ({light:0, moderate:.07, heavy:.15})[n.strength] + n.move / 150 + (S.type === "ideogram" ? .45 : 0);
        own.push(r() < pDerive ? derive(S, n, false) : S);
      });
      // borrowed through contact: a written neighbour's script is taken up and fitted to the language
      const ks = K ? (out.get(K) || []) : [];
      if (ks.length && r() < (own.length ? .3 : .85)){
        const S = ks[0], A = r() < .75 ? derive(S, n, true, `Borrowed from ${K.lang.name}.`) : S;
        if (own.length && r() < .5) own.splice(0, own.length, A); else if (!own.includes(A)) own.push(A);
      }
      // stimulus diffusion: an unwritten people near a written one invents a sound-based script of its own
      if (!own.length){
        const near = byGen(P.gen).filter(m => (out.get(m) || []).length).map(m => [m, Math.hypot(m.x - n.x, m.y - n.y)]).sort((a,b) => a[1] - b[1])[0];
        if (near && r() < .5 * Math.exp(-near[1] / 14)){
          const f = feat(n), t = f.complex > .35 ? (f.vowels >= 7 ? "alphabet" : "abjad") : "syllabary", S = out.get(near[0])[0];
          own.push(make(n, t, S, `Invented by ${n.lang.name} speakers who had seen the ${S.name} in use; only the idea of writing was borrowed.`));
        } else if (g <= 3 && r() < .02) own.push(make(n, "ideogram", null, `Invented by ${n.lang.name} speakers: pictures for ideas, with no sound values.`));
      }
      out.set(n, own.slice(0, 2));
    });
    return {scripts, out};
  }
  let hist, htries = 0;
  for (;;){
    htries++; hist = writeHistory(rs);
    const modern = nodes.filter(n => n.gen === D), types = new Set(modern.flatMap(n => hist.out.get(n).map(s => s.type)));
    const written = modern.filter(n => hist.out.get(n).length).length;
    const cnt = t => modern.filter(n => hist.out.get(n).some(s => s.type === t)).length;
    if (TYPES.every(t => cnt(t) >= 2) && cnt("ideogram") <= 6 && written >= modern.length * .7 && written <= modern.length * .95) break;
    if (htries > 5000) throw new Error("no orthography history met the targets");
  }
  // keep only scripts somebody uses (a local form that was replaced at once never existed)
  const used = new Set(); hist.out.forEach(l => l.forEach(s => used.add(s.id)));
  let scripts = hist.scripts.filter(s => used.has(s.id));
  // a dropped intermediate passes its parent on, so the chain of descent stays whole
  const all = new Map(hist.scripts.map(s => [s.id, s]));
  scripts.forEach(s => { let p = s.parentId && all.get(s.parentId); while (p && !used.has(p.id)) p = p.parentId && all.get(p.parentId); s.parentId = p ? p.id : null; });
  // a script name is unique: a second script named after the same language gets a numeral
  const seen = new Map(); scripts.forEach(s => { const k = s.name, c = (seen.get(k) || 0) + 1; seen.set(k, c); if (c > 1) s.name = `${k} ${["","","II","III","IV"][c] || c}`; });
  nodes.forEach(n => { const l = hist.out.get(n); if (l.length) n.lang.scripts = l.map(s => s.id); });

  const report = {tries, htries, languages:nodes.length, modern:nodes.filter(n => n.gen === D).length, dead:nodes.filter(n => n.dead).length,
    contact:nodes.filter(n => n.contact).length,
    perFamily: fams.map((f, k) => `${f.ln.name}: ${nodes.filter(n => n.fam === k && n.gen === D).length} modern, ${nodes.filter(n => n.fam === k).length} total`),
    strength: ["light","moderate","heavy"].map(s => s + " " + nodes.filter(n => n.strength === s).length),
    scripts: scripts.length, scriptTypes: TYPES.map(t => t + " " + scripts.filter(s => s.type === t).length),
    modernTypes: TYPES.map(t => t + " " + nodes.filter(n => n.gen === D && hist.out.get(n).some(s => s.type === t)).length),
    unwrittenModern: nodes.filter(n => n.gen === D && !hist.out.get(n).length).length,
    ancientWritten: nodes.filter(n => n.gen === 1 && hist.out.get(n).length).map(n => n.lang.name)};
  return {languages:T.lib.languages, scripts, report};
}
if (typeof module !== "undefined") module.exports = {simulate};
