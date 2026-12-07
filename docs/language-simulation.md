# The Historical Linguistics generator

The generator now lives on the map (2026-12-06): **Library → Map → History generator** (the Languages tab has a button that opens it). There the language tree comes from the map's peoples and settlements (see "World map and History" in `docs/DECISIONS.md`): languages divide by area, contact comes from shared land and language shift, and languages die where they lose their land. The sounds, words and writing are then grown as described below. The settings below still apply, except that the tree's shape (extinct branches, family fates, homelands and migration) now comes from the map. The headless runner still grows the older abstract tree. It can also run headless with `node tools/run-simulation.js [seed] [--set key=value]`. It grows every language and orthography from a proto-language (**Proto-Primordial** by default), an unattested theoretical language that is the root of every family. Running it replaces all languages and orthographies. Characters keep everything except their languages and orthographies, or are deleted if you choose. The settings of the last run are saved in the library (`historicalLinguistics`).

## Settings

The generator works from the lineages: one lineage is the proto-language's, and every other lineage starts one family.

| Setting | Default | What it does |
| --- | --- | --- |
| Proto-language lineage | Primordial | The lineage of the unattested common ancestor. It starts no family; the proto-language is named "Proto-" plus its name. |
| Generations | 5 | From the first languages to the modern era (3–8). |
| Extinct branches, at least / at most | 6 / 12 | Single languages inside living families whose line ends before the modern era. |
| Living signed languages | 0 | Modern languages that are signed. They are born in the modern generation from a community's spoken language, as most real sign languages are young, and are unwritten. |
| Contact frequency × | 1 | Scales the chance a new language forms in contact with a neighbour. |
| Drift pace × | 1 | Scales every language's expected change (light / moderate / heavy). |
| Long-lived peoples change slower | on | Drift follows the speakers' lifespan. Off: every people changes at the human pace. |
| Independent inventions of writing | 2 | Ancient peoples who invent writing. |
| Tendency toward | none | Triples the weight of one script type wherever it is a possible next step or a place to stay. |
| Pace toward sound-writing × | 1 | How readily a script changes type when it is carried on. |
| Local forms (script variety) × | 1 | How often a daughter makes its own form of a script instead of sharing it, which gives more orthographies. |
| Spread to neighbours × | 1 | Borrowing through contact, and stimulus diffusion. |
| Modern languages written, at least / at most % | 70 / 95 | Target share of spoken modern languages with writing. |
| Every type in modern use | on | Histories are redrawn until every type is in modern use (two of each from 30 spoken languages up; one ideogram is enough), with ideograms in at most about 10%. |
| Modern consolidation × | 1 | Orthographies multiply in the Old and Middle eras and consolidate in the modern one: modern languages take up the script most used around them. Histories are redrawn until the middle eras have more orthographies in use than the Ancient era and the modern era has at most ¾ of the middle peak. 0 turns this off. |
| Seed | 26 | The same settings and seed give the same world. |

Each family (lineage) has its own row:

| Setting | Default | What it does |
| --- | --- | --- |
| Living | 64 shared out by species count + 1 | The family's languages in the modern era, hit exactly when its tree has room. |
| Drift × | 1 | Its languages' pace of change, on top of the overall pace. |
| Contact × | 1 | How often its languages form in contact with neighbours, on top of the overall frequency. |
| Fate | Lives on | Or **dies out after generation g**: the family keeps branching until generation g and has no languages after it. |

**Species tendencies.** Each species (or a lineage without species) has its own **Tends to merge with** list: any other species, in any family. A language's people is its species: a family's root and core line belong to the namesake species, an origin language and its descendants to their own species. For two peoples with a link:

- **Homelands** (family roots, so the namesake species) start closer: 15% of the way per direction.
- **Migration:** each new language drifts toward its partners' languages of the previous generation, 7% of the way a generation.
- **Contact** is likelier: the chance counts as if the partner were 75% closer, and the partner is chosen with weight ×4.
- **Language shift:** when a family dies out, its last languages become substrates (contact, influence about 40%) in next-generation languages of the peoples its species tend to merge with, as when a people shifts to its neighbours' language and leaves words and sounds behind. A dying family with no links leaves no substrate.

A one-sided link has these effects; when both name each other they are doubled (homelands 30%, drift 14%, contact chance as if 150% closer, partner weight ×7).

Settings are saved in the library as `historicalLinguistics` (the family rows under `lineages`, keyed by lineage id; species tendencies under `species`, keyed by species id, as `{merges:[ids]}`). Lineage-level "tends to merge with" and "absorbed by" settings (used briefly on 2026-12-05) are read as links from every species of the one lineage to every species of the other. Settings saved before 2026-12-05 are read as before: "dead languages, at least/at most" became the extinct-branch range, and the number of families became the lineages.

If a target can't be met, the generator keeps the closest result and says so in its report.

# How the languages and orthographies were simulated

On 2026-12-05 every language, orthography and roster character was deleted, and the five language families were grown by an early version of this simulation (seed 26). The run is deterministic: the same seed gives the same world. The sounds, words and grammar of each language come from the app's own generator. The simulation decides only the shape of the history: who descends from whom, who was in contact with whom, how fast each language changed, and how writing spread.

## Result (seed 26)

- **167 languages: 64 modern (living), 95 ancestral, 8 extinct branches.**

  | Family | Modern | Total |
  | --- | --- | --- |
  | Human | 17 | 43 |
  | Elf | 11 | 37 |
  | Gnome | 17 | 39 |
  | Dwarf | 10 | 27 |
  | Ogre | 9 | 21 |

- **55 contact languages.**
- **Drift:** 58 light, 49 moderate, 55 heavy.
- **57 orthographies:** 8 ideograms, 15 logographies, 17 syllabaries, 6 abjads, 11 alphabets. Writing was invented independently by two ancient peoples (Shukefk, the Gnome root, and Nelypa, the Ogre root).
- **Writing in the modern era:**

  | Type | Modern languages using it |
  | --- | --- |
  | Logography | 20 |
  | Syllabary | 15 |
  | Alphabet | 9 |
  | Abjad | 4 |
  | Ideogram | 2 |
  | Unwritten | 18 |

## The tree

- **Five families**, one for each lineage other than the proto-language's (Primordial).
- **Five generations.** All families share one timeline, so generation *g* in one family is contemporary with generation *g* in another.
  - Generation 1 is the root: the origin language of the species named after the lineage (Human, Elf, Gnome, Dwarf, Ogre).
  - Generation 2 is the **species split**. The root divides into a core line, which carries on the head species, plus one daughter per other species, and that daughter is its origin language.
  - Generations 3 and 4 branch.
  - Generation 5 is the modern era.
  - In the app's era labels, generation 1 is Ancient, 2 Old, 3–4 Middle and 5 Modern (only the oldest generation is Ancient and only the newest Modern; the rest split evenly into Old then Middle).
- **Branching is a birth–death process**, the standard model for language phylogenies (as in Bayesian phylogenetics of Indo-European and Austronesian).
  - Each line has one, two or three continuing daughters per generation. Splits are slightly likelier for short-lived peoples, because faster change makes dialects drift apart sooner.
  - Some lines also leave a daughter that dies out.
  - Extinct branches are always a single language, never a whole subtree, as asked. (A family set to die out is the exception: its whole tree ends.)
  - The birth rate is calibrated from the target, so the expected number of living languages is right: each line has 1 + Binomial(3, q) continuing daughters, with q set from the target and the number of generations. A few modern or dead languages are then added or removed where a line has room, to hit the target exactly. Trees are redrawn until every family has a fair share of living languages. Fitting a model to the outcome like this is called *conditioning*, which is how such constraints are normally imposed on a stochastic model.
  - (The world made on 2026-12-05 used an earlier version that redrew whole trees until one hit 64 exactly.)

## Geography and contact (the wave model alongside the tree)

- **Homelands:** each family starts in its own region of a continent, spread around a circle.
- **Daughters migrate:** each daughter moves a random distance from its parent. Species-forming daughters move further (founder migrations).
- **Who meets whom:** contact follows a **gravity model**. A new language's chance of contact falls off with the distance to its nearest contemporary, and the partner is chosen with weight exp(−distance / 8).
  - Partners are always contemporaries of the parent, so they can be in another family, or a sibling line within a dialect continuum.
  - A contact language settles between its two sources.
- **Influence** (10–80%) is higher the closer the two languages are.

## How much each language changed (drift)

Language change is transmitted between generations of speakers. Over the same span of time, a people with longer generations goes through fewer transmissions and changes less. So each language's expected change is:

> change = (80 / speakers' lifespan) × (1 + migration distance / 30) × (1.5 if a founder event) × lognormal noise

This is mapped to **Light** (below 0.75), **Moderate** or **Heavy** (above 1.8).

| Peoples | Lifespan (years) | Usual drift |
| --- | --- | --- |
| Elves, Gnomes, Guenir, Teufel | 260–400 | Light |
| Humans, Dwarves, Ogres | 60–120 | Moderate |
| Goblins, Shelvet, Sektin, Varnal | 30–50 | Heavy |

Founder events (a new species' origin language) and long migrations push drift up, in line with founder effects and isolation in historical linguistics. The noise stands for everything a world model can't see.

## Names of orthographies

An orthography is named with the word for "writing" in the language it first took shape in (a new word, saved with that language's words). A second or third orthography born in the same language takes a synonym instead: script, letters, signs, marks, inscription. Names are never repeated, and never include the type, which the chart's colours show.

## Orthographies

Scripts were simulated on the finished tree, using each language's actual sounds and grammar.

**In a map run (2026-12-06)** who writes, who invented writing and who took it from whom come from the map, not the rules below: writing is invented in the densest long-farmed river or coastal cities, spreads along trade and by sea between dense farmland, and is imposed by conquerors (see "Writing from the map" in `docs/DECISIONS.md`). Each language uses the scripts written by at least 10% of its speakers. The forms, types, names and descriptions still follow the rules below, and the written-share target is not used.

- **Invention:** writing begins as **ideograms**, invented independently in two or three ancient societies, as it was in Mesopotamia, Egypt, China and Mesoamerica. Later independent invention is very rare (2% at generations 2–3).
- **Inheritance:** a daughter keeps its parent's script.
  - Sometimes it develops a local form instead: more often with heavy drift or a long migration, and much more often for ideograms, because proto-writing is unstable and rarely survives long unchanged.
  - Many modern languages share one script, as dozens of languages share the Latin, Arabic or Cyrillic scripts.
- **Borrowing through contact:** a language in contact with a written language usually takes up its script (85% if it has none of its own). It sometimes replaces its own script, or uses both (digraphia). A borrowed script is usually refitted to the new language, and borrowing is when a script is most likely to change type, as with cuneiform for Akkadian, Chinese characters for Japanese, and Phoenician for Greek.
- **Stimulus diffusion:** an unwritten people near a written one may invent a script of its own from the idea alone, as Cherokee did. Its type is one already known by its era, chosen by fit.
- **Expansion, then consolidation:** in the Old and Middle eras local forms are 1.5 times as likely, and one source can give a language **two scripts at once** (20%), as Chinese characters gave Japanese both kanji and kana. A daughter of a language with two scripts keeps each with a 60% chance (at least one), so the scripts diverge down different lines, and a contact language borrows either. In the modern era local forms are less than half as likely, and each written modern language has a 50% chance to take up the script most used among its six nearest modern neighbours, if that script is used more widely than its own. Sound-based scripts pull harder (×0.5 for an ideogram up to ×1.25 for an alphabet), as standard scripts that spread widely have mostly been phonetic. Standardization like this is why a few scripts (Latin, Arabic, Cyrillic, Devanagari) now write most languages, after many more existed in earlier eras.
- **New scripts after the Ancient era:** a script invented from the idea of writing, or independently, takes one of the types already known by its era, chosen by fit to the language, and never an ideogram (unless the tendency is ideogram). If only ideograms are known it is a logography. A new local form of an ideogram always gains sound values after the Ancient era. An unchanged ancient ideogram can still be passed down.
- **Direction of change:** scripts only move toward writing sound (ideogram → logography → syllabary or abjad → alphabet). No phonetic script is known to have turned back into a logography. The step taken depends on the language:

| From | Stays when | Moves to |
| --- | --- | --- |
| Ideogram | rarely | Logography: signs gain sound values (the rebus principle) to write grammar, especially in languages with endings |
| Logography | isolating, analytic or tonal languages (as Chinese kept characters) | Syllabary for simple syllables, especially agglutinative languages (kana); Abjad for complex syllables (acrophony, as Egyptian → Proto-Sinaitic) |
| Syllabary | simple syllables | Abjad for clusters with few vowels; Alphabet for clusters with many vowels |
| Abjad | fusional languages (root-and-pattern words read well without vowels, as in Semitic) | Alphabet when there are many vowels (7+), especially when borrowed (Greek) |
| Alphabet | always | — |

- **History on each script:** each orthography records the script it came from (`parentId`) and the language it first took shape in (`born`). Its Library page shows this history, and its description says what happened and why.
- **Selection:** histories were drawn until the modern era had at least two languages using each of the five types, no more than six using ideograms, and 70–95% written. The selected history is the fifth one drawn.

## Limits

- Five generations is coarse; a real family's history has many more splits.
- Geography is an abstract plane, with no mountains or seas.
- Writing confers no prestige in the model, and contact never kills a language.
- These are deliberate simplifications so the world stays readable.
