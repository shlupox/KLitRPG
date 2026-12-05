# KLitRPG

A worldbuilding workbench for a LitRPG magic system. Roll characters from nine latents, see how their latents shape their magic and skills, and keep a library of spells and skills.

## What's here

| Path | What it is |
| --- | --- |
| `index.html` | The app. One self-contained page, no build step or dependencies. |
| `magic-library.json` | The world data: latent rules, the Adjuration magic system, skills, spells, lineages, languages, writing systems and saved characters. |
| `docs/The System.md` | The setting's source document: latents, experientials, logorrhea, primordial magics. |
| `docs/DECISIONS.md` | Running log of design decisions, with dates and what is still only proposed. |
| `docs/language-simulation.md` | The Historical Linguistics generator: its settings, and how and why it simulates language families and orthographies. |
| `tools/` | Runs the Historical Linguistics generator headless (`node tools/run-simulation.js [seed] [--set key=value]`; needs Playwright). Rerunning replaces every language and orthography and empties the roster. |
| `CLAUDE.md` | Working notes for Claude sessions on this repo. |

## Using it

**Offline on this computer:** open `index.html` in Chrome or Edge, then click **Open library file…** and pick `magic-library.json`. From then on every change saves straight into that file. Safari and Firefox can't write files; use **Export library** and save over `magic-library.json` instead.

**Anywhere:** open https://shlupox.github.io/KLitRPG/. Click **Save to GitHub…** and paste a fine-grained token (only the KLitRPG repo, Contents read and write; GitHub adds Metadata read-only automatically) once per device. Every change is then committed to `magic-library.json`. The token stays in that browser and is never saved to the repo. Without a token, edits stay on that device.

**Claude:** run `git pull` before reading `magic-library.json`, since the web app commits straight to GitHub.

## Tabs

- **Generator**: roll a character and see everything about their potential: identity (name, species, age category: Baby, Child, Adolescent, Adult, Elder, which caps current values for the young), latent sheet (current value big, latent potential small), experientials, a Magic Map and Skills Map (radar diagrams) with a short reading of each, the magic tier ladder for every school, and potential in every library skill (both foldable and sortable). At the bottom, population charts show where this character falls among thousands of random people. **Save to roster** keeps them.
- **Rules**: latent value tiers, noise share, the magic system's rules and schools (there is one system, Adjuration), skill rules, and a "What Marches Together" diagram of which schools and skills rise together.
- **Library**: spells (base tier, plus an effect for each tier with its reagent class), skills, and lineages with their sub-species. A lineage sets lifespan, size, and a gain/decay modifier per latent (+ gain, − decay); each sub-species inherits them and can override any. A gain/decay map compares every lineage and sub-species at a glance. Languages are built in family trees: a root language gets a random word order, morphology and blend of two sound realms (all overridable), child languages drift from their parent (Light, Moderate or Heavy), and a contact language blends a child with another language through loanwords, shared sounds and simpler grammar. Each language's sounds and words are saved once generated, so they only change when you reroll or change its settings. All families descend from a proto-language (Proto-Primordial) and are shown as a radial chart (rings are generations, wedges are families); click a language to open its page below. The **Historical Linguistics generator** grows a whole world of families and orthographies by simulation, one family per lineage, with overall settings and per-family controls (living languages, drift, contact, and whether a family dies out and which lineages absorb it). A language can be marked as the origin language of a species. Only the deepest generation is living; every other language is dead, either ancestral or on an extinct branch that stops short (−1, −2…). Generations are named by era: only the oldest is Ancient and only the newest Modern, with Old and Middle between. A language can be spoken, spoken with a signed form, or signed only (no sounds; signs written as glosses). The **Orthographies** tab holds writing systems (ideogram, logography, syllabary, abjad, alphabet); a language can use several and languages can share them, and the tab charts how scripts descend from one another, with bigger boxes for scripts more languages use. Words are kept short and spelled in plain letters by default (switch a language to Precise spelling for a mark per sound); the IPA always shows the exact sounds. Each language page shows its sounds (IPA and spelling), the same 30 sample words and sample sentence as every other language, and generates new words and names.
- **Roster**: a card for each saved character. Opening one shows their sheet: identity, latents (the generator's table with totals; current values editable as they grow) with Magic and Skills Maps of what they know, experientials, and only what they know, each on the same rung ladder: schools of magic (attained in gold, aptitude in purple) with their known spells inside, skills by group (Body, Finesse, Senses, Mind, People), and languages (Basic to Native) with the orthographies they're written in (Can't read, Basic, Functional, Professional, Philosophical; capped by their level in that language). Languages and orthographies being learned are marked Easy, Challenging or Difficult, and each level costs more than the last. Sections fold. The add-language menu lists modern languages, with older ones on request. A new character knows nothing; add schools, spells, skills and languages from the sheet.
