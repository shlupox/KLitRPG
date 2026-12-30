# Working on KLitRPG

A worldbuilding workbench for a LitRPG magic system. See `README.md` for what's here and how the app is used.

## Before design work

- Read `docs/DECISIONS.md` first. It records every rule the owner has decided, with dates, and what is only proposed. Whenever the owner decides or changes a rule, add it there with the date.
- `docs/The System.md` is the setting's source document.
- **Ignore existing spells while the magic system is being designed** (owner, 2026-12-29, said several times). They will be replaced; changing how spells come out is the point. Don't check, compare, count or report how a change affects them, don't preserve their scores or tiers, and don't hold a change back for their sake.

## The data

- `magic-library.json` is the source of truth for world data: latent rules, the Adjuration magic system, skill rules, skills (`latents: [primary]` plus `variants: [{latent, name, desc}]`; characters store their chosen variation in `skillVia`), spells (base tier + per-tier effects, optional per-tier `names` (a tier without one keeps the name below it) and its craft in `craft`: `{v: 2, effect, lv: {componentId: levelId}, grow: {tier: {componentId: levelId}}}`, a component not in `lv` at its plain level, `grow` what each tier above the base changes, up or down, carrying up until another tier changes it; a craft without `v` is from the old crafter and not read; `tier` follows from the points, and `scaling` holds only effect text written by hand; a spell's optional `collegeId` points into `colleges` (name, optional `desc`), which only organize spells within a school), effects (`effects`, present once the owner has sorted one in Library → Magic → Magic Designer: `{id, name, desc, at, cost, off, isNew, gone}`, `at` a college id, `wild`, `aside` or empty for not placed, `cost` its base cost in points, `off` the component ids that can't improve it; `ok` is a dropped field, ignore it; ids without `isNew` are `CRAFT_EFFECTS` ids), components (`components`, present once the owner has changed one there: `{id, name, note, levels: [{id, name, cost}]}`; `componentsRev` marks which later components (Sustained focus, Moving target) an older list has been given, keep it), tier points (`tierPoints`, F to SSS, present once changed), languages needed to cast at each tier (`tierLangs`, F to SSS, `{n, kind}` with `kind` empty, `dead`, `ancient` or `both`, present once changed; a level of the `lang` component may carry `langs`, how many it adds or takes), lineages (each with its sub-species), languages, writing systems and the roster. A language stores only its parameters (seed, overrides, drift, parent) and saved words plus its baked sounds and words. A language's `modality` is null (auto), `spoken`, `both` or `signed`. Orthographies are `scripts` (name, type, desc, optional `parentId` and `born` from the simulation); a language lists the ones it uses in `scripts`. Roster characters hold `languages: {languageId: level}` (0 Basic … 4 Native) and `scripts: {scriptId: level}` (0 Basic … 3 Philosophical), plus `prog` (ticks toward the next level of a spell, language or orthography) and `spellMods: {spellId: {...}}`, a character's personal variations of spells: only the fields that differ from the library spell (`name`, `desc`, `names`, `scaling` (an empty string clears a tier), and what changed in `craft`).
- The hosted app (https://shlupox.github.io/KLitRPG/) commits straight to `main` as "Update library from the web app" whenever the owner edits. Pull before reading or editing the file, and expect it to change under you.
- **"History generator" is the owner's name for the Historical Linguistics generator** (renamed 2026-12-06). It is growing into a whole-world history simulation on the map (peoples, settlements, trade, languages, orthographies); the app's labels still say "Historical Linguistics" until that work renames them. When the owner says "History generator", this is what they mean.
- The world map is built from a World Orogen export (seed 69, 1960 Myr, switched from 890 Myr on 2026-12-06). See "World map and History" in `docs/DECISIONS.md` for what is decided; `tools/grid-lab.html` is the grid-size test page.
- The old History generator is switched off (`HISTORY_ON = false`) while it is rebuilt step by step. The rebuilt one (`hgRun`, settings in `world.hg`) runs from the History generator button above the map; culture dials are one shared system (`lib.cultureDials`). **A species brings only its habitat preferences, its hearth and its birth rate (its weight when the species in a hex blend); everything else (the dials and the settings they drive, discoveries such as farming) belongs to culture**, kept as its own record in the run even while each species holds one culture. See "History generator rebuild" and "History generator, step 1" in `docs/DECISIONS.md`.
- The languages and orthographies come from the Historical Linguistics generator (in the app, and headless via `tools/run-simulation.js`; see `docs/language-simulation.md`). Running it replaces all of them. Every family hangs from `proto` (Proto-Primordial, not a language record).
- Spells can be founded by the History generator (owner, 2026-12-14; see "Spells founded in history" in `docs/DECISIONS.md`): such a spell has `founded: true` and `place: {cell, y, muni, why}`; a spell placed on the map by hand has `place: {cell, manual: true}`. Founded colleges and schools carry `place` too (the mana veins' hubs). Founding again replaces every spell and college except hand-placed spells.
- **Names (owner, 2026-12-29): Magic Designer** (called Spell Designer at first) is the tab where schools, their latent weights, colleges, effects, components and tiers are set; **Spell Crafter** is the editor that makes a spell from them (+ New spell).
- Follow "Writing spell descriptions" in `docs/DECISIONS.md` whenever you write or rewrite a spell's description: effects first, no school or college, founding conditions last.
- To evaluate spells or recommend tiers, read the `spells` array: each spell has `schoolId`, `tier` (base tier, 0 = F … 7 = SSS) and `scaling` (effect text keyed by tier index).
- If you edit `magic-library.json` directly, keep the format the app writes (2-space JSON, `format: "latent-generator-library"`), and tell the owner to click **Load from repo** in the Library tab.

## The app

- `index.html` is the whole app: one self-contained file, no build step, no dependencies. Keep it that way. The one exception is `coi-sw.js`, a service worker that makes the page cross-origin isolated so the History generator can share memory with helper threads (owner, 2026-12-18).
- Escape all data put into HTML with `esc()`. The page holds the owner's GitHub token in browser storage, so any injection would expose it.
- Never put a token, or anything that reads one from somewhere other than the owner's own browser, into the repo.
- GitHub Pages serves `main`, so pushing to `main` deploys within a minute or two. **Merge finished work to `main` (live) right away** unless the owner says they want to review first (owner's standing instruction, 2026-12-04: move fast; a bad change can be rolled back). Test in a browser before merging.
- **Several sessions work on this repo at once** (owner's rule, 2026-12-06), so:
  - Each session works on its own branch.
  - Merge to `main` only work that is finished and tested in a browser. Drafts, experiments and anything waiting on the owner stay on the branch.
  - Before merging, fetch `main` and merge it into the branch, and resolve conflicts without overwriting the other session's work.
  - Never force-push `main`.
  - Before design work, check `docs/DECISIONS.md` for areas another session owns.

## Commits

- Author as `shlupox <shlupox@users.noreply.github.com>`. Never use the owner's personal email.
