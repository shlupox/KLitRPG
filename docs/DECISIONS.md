# Decisions

A running log of design decisions for the magic system and the KLitRPG app (`index.html`). The source of truth for the world is `The System.md`; this file records what we decided while iterating, and why. Newest entries go at the bottom of each section.

## Latents

- **Nine latents, rolled separately.** Each of the nine is an independent roll. No correlation between rows or columns.
- **Mental pliability is Awareness** (renamed from Creativity, 2026-12-03). Grid:

  |               | Offense   | Pliability   | Defense   |
  | ------------- | --------- | ------------ | --------- |
  | **Physical**  | Strength  | Dexterity    | Endurance |
  | **Mental**    | Cognition | Awareness    | Focus     |
  | **Emotional** | Charisma  | Adaptability | Fortitude |

- **Tier chances: 60 / 30 / 10.** Unchanged from The System.
- **Value descriptors** (2026-12-03): 55 is **Champion** (was Peak Performance), 89 is **Unnatural** (was Bounds of human capability).
- **Values are weighted within each tier** (2026-12-03). Originally equal odds within a tier ("tragic luck of the draw"); changed to:
  - 0–8: higher values more likely, falling off to 0. Weights 0→1, 1→2, 2→3, 3→4, 5→5, 8→6.
  - 13–55: middle values more likely. Weights 13→1, 21→2, 34→2, 55→1.
  - 89–233: lower values more likely, falling off to Mythological. Weights 89→3, 144→2, 233→1.
  - Effect on a population: ~23% have at least one 0, ~14% have at least one 233, ~61% have at least one latent of 89+.
- **No tier names.** Do not show "Common / Uncommon / Rare". Tiers are shown only by each value's descriptor and the tier color. Where a tier must be referred to, use its value range (e.g. "13–55").
- **No firmage tiers yet.** Power tiers will be established through iteration; "firmage" may not be a relevant term anymore.

## Current values

- **Every latent has a current value**, rolled evenly between 0 and the latent. This shows the gap between actual and potential.
- **Current values are visually primary; latents are smaller.** Everywhere the two appear together, the current value is the big number and the latent is shown small beside it (e.g. **12** /34).
- **Current values have up/down arrows** so they can be ticked by hand (2026-12-03).

## Experientials

- **Three per person: Primary, Secondary, Tertiary**, always three different ones. All six are equally likely.
- **Noise shares: 75% / 19% / 6%** (Secondary ≈ a quarter of Primary). Confirmed 2026-12-03.
- **Noise is experience, and it only applies to latents** (2026-12-03). A character spends noise to level up their actuals in discrete steps. Noise never feeds magic. Magic is learned the hard way: study, practice and experimentation.
- **Experientials are not a factor in magic** (2026-12-03). An earlier pass showed a "temperament alignment" between experientials and schools; it was removed. The latent cap already says everything about a character's natural fit with a school.

## Magic

Decided (2026-12-03):
- **Magic is not hard-capped by latents.** Latents set a *tier* per magic category: F, D, C, B, A, S, SS, SSS.
- **A character's tier is where learning gets much harder.** Each tier above their potential is exponentially harder to learn.
- **One magic system** (2026-12-05, replacing "multiple systems, one active" from earlier the same day). There is only Adjuration: its schools can be added, removed and reweighted and its rules changed in Rules → Magic System Rules, but there is no creating, duplicating, switching or deleting systems. Browsers holding extra systems keep only the active one; spells saved under a removed system move to Adjuration (keeping their school where it exists). The file still stores `magicSystems` as a list of one.
- **Adjuration is the magic system** (2026-12-03). It replaced the D&D-style "Eight Schools" placeholder, which is gone. Schools and latent weights (user-authored):

  | School | Covers | Latents (weight) |
  | --- | --- | --- |
  | Palladium | Dispelling, wards, shields, anti-magic purification | Fortitude .4, Endurance .3, Focus .3 |
  | Animation | Shaping, manipulating objects, telekinesis, automation | Cognition .35, Adaptability .35, Dexterity .3 |
  | Panosophy | Knowledge of all things, revealing truths, historical state restoration, foresight | Awareness .5, Cognition .3, Focus .2 |
  | Enchantment | Binding spells to objects, places, or people; magical charges and batteries | Charisma .5, Awareness .25, Adaptability .25 |
  | Adjuration | Manifesting raw elements, states of matter, or arcane energy | Strength .4, Cognition .4, Charisma .2 |
  | Neuromancy | Stimulating the senses and nervous system, illusions, reading and writing to the mind | Awareness .4, Charisma .3, Focus .3 |
  | Necromancy | Body magic, healing, decay, aging, speak with or raise the dead | Endurance .35, Fortitude .35, Cognition .3 |
  | Primordials | Rendering intent, system clarity, telegraphing, terrestrial magic, dead reckoning, weather | Dexterity .35, Awareness .3, Adaptability .35 |
- **Three magic measurements per school** (2026-12-03):
  - **Latent potential:** from the combination of latents (shown faded, with a black cap marker).
  - **Current potential:** from current values (shown solid purple).
  - **Attained:** magic actually learned, shown in **gold**, ticked up by hand per school. Steps are quarter tiers. It can go past the latent cap; each step there costs the effort multiplier. A new roll starts with nothing attained.
- **Difficulty is measured from current potential, not just the latent cap** (2026-12-03). Any tier current potential hasn't fully reached costs more, including the tier it is partway through, so raising actual values makes magic easier to learn. Multiplier = growth^(tier − last fully reached tier). When current potential is in the same tier as latent potential, that tier counts as reached, which gives the original behavior (×1 up to the latent cap, then ×3, ×9…). **Keep the jump:** when current potential enters the latent tier, costs drop all at once (e.g. ×9 → ×1); this is intentional, a breakthrough moment, not smoothed.
- **Aptitude** (named 2026-12-05) is current potential: the tier a character's current latent values reach for a school or skill (shown solid purple). Learning costs ×1 up to aptitude and more beyond it, so a character with high aptitude from a skill's latents learns that skill faster. Skills already followed this rule; the sheet and generator now call it aptitude.
- **Skills are separate** (2026-12-05): knowing or attaining one skill never makes another easier, even one that shares its latents. Only the skill's own aptitude matters.
- **Wider spread** (2026-12-03): the average person should land around C or D, while SS (144) and SSS (233) stay where they are and SSS stays near-impossible.

Proposed in the first exploratory pass, not yet confirmed:
- **Latent value → tier:** F 0–2, D 3–8, C 13–21, B 34, A 55, S 89, SS 144, SSS 233 (2026-12-03; was F 0–1, D 2–3, C 5–8, B 13–21, A 34–55).
- **A school blends several latents by weighted average of values** (2026-12-03; was average of tiers). Averaging tiers squeezed everyone toward the middle; averaging values lets one strong latent lift a school, which widens the top while the new thresholds lower the middle. Alternatives in the editor: average of tiers, best latent only.
- **Current magic tier** comes from current values through the same formula; potential tier from latents.
- **Effort growth:** ×3 per unreached tier (×3, ×9, ×27…).
- Population results (40,000 simulated characters, measured on the earlier Eight Schools weights; Adjuration's weights are close, see the Population tab for live numbers):

  | Setup | F | D | C | B | A | S | SS | People with an S+ school | People with no B+ school |
  | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
  | Old: old thresholds, average of tiers | 2% | 23% | 42% | 25% | 7% | 0.9% | <0.1% | 6% | 17% |
  | **New: new thresholds, average of values** | 4% | 38% | 34% | 13% | 8% | 2.8% | 0.1% | 15% | 35% |
  | New thresholds, average of tiers | 10% | 46% | 29% | 12% | 3% | 0.4% | <0.1% | 3% | 46% |

  SSS potential still essentially never happens (every weighted latent must be 233); it is reachable only through attained effort.

## Skills

Decided (2026-12-03):
- **Skills are created in a library**, each with a name, a description and **two influencing latents**.
- **Skills use the same tier ladder as schools:** latent potential, current potential and attained (gold), F through SSS, with the same difficulty rules.
- **Skills can be unknown.** A skill appears on a character sheet only after it is added as **known**.

- **Primary and secondary latents** (2026-12-05, superseded the same day by variations, below): a skill's first latent is its primary and pulls 2/3, the second is its secondary and pulls 1/3 (was equal). Skills are graded F–SSS with attained, current potential and latent potential exactly like magic schools.
- **The skill list leaves out profession skills**, which will come from the settlement system's vocations; Hunting is the exception (2026-12-05).

- **The skill list** (2026-12-05), 19 skills in groups, primary / secondary latent:
  - Body: Athletics (Endurance / Strength), Acrobatics (Dexterity / Adaptability), Fighting (Strength / Dexterity), Marksmanship (Focus / Strength)
  - Finesse: Fingerwork (Dexterity / Focus), Sneakery (Awareness / Dexterity)
  - Senses and wilds: Perception (Awareness / Endurance), Survival (Fortitude / Endurance), Hunting (Endurance / Awareness; includes harvesting and preserving parts), Beastology (Charisma / Fortitude)
  - Mind: Investigation (Cognition / Focus), Lore (Fortitude / Cognition; includes history), Spellcraft (Focus / Cognition), Linguistics (Adaptability / Charisma)
  - People: Empathy (Adaptability / Awareness), Therapeutics (Cognition / Fortitude), Influence (Charisma / Adaptability; persuasion and deception), Performance (Charisma / Dexterity), Leadership (Strength / Charisma; includes intimidation and tactics)
  - Every latent is primary twice and secondary twice, except Charisma (primary three times) and Dexterity (secondary three times), from Performance getting its own skill. Merged: History into Lore, Nature into Survival and Beastology, Deception and Persuasion into Influence, Intimidation into Leadership.

- **Skill variations** (2026-12-05, replacing fixed secondaries): a skill has one **primary latent**, which pulls **55%**, and named variations (**four**, one per related latent, since later the same day). Each variation has a secondary latent, which pulls **45%** (the split was ⅔ / ⅓). A variation's latent must be **related** to the primary: one of the other two latents in its Physical/Mental/Emotional row or its Offense/Pliability/Defense column, so each primary has four candidates. A character learns a skill **through one variation of their choosing**, picked from the sheet's add menu (which shows each variation's potential for them) and changeable on the sheet (the rank is kept). Skills are meant to be democratic, a path to mastery for those with little access to magic.
  - The generator shows each skill's potential through the character's **best** variation, names it, lists every variation's tier in the tooltip, and outlines (dashed) the tiers only some variations reach.
  - What Marches Together scores each person's skills through their best variation.
  - Linguistics aptitude for orthographies uses the character's chosen variation (or their best).
  - Population effect (4,000 random people, all 19 skills): average skill potential rises from about D+ to C+ (tier index 1.84 → 2.49 through the best variation; 1.29 through the worst). With a primary of 0–8 it rises 1.15 → 2.04. Skill potentials of A or better go from 12.8% to 23.4%.
  - The library's skill editor sets the primary and up to four variations (latent, name, description); a variation's latent menu offers only the related latents. Stored as `latents: [primary]` and `variants: [{latent, name, desc}]` on a skill, and `skillVia: {skillId: latent}` on a character.
- **The built-in skills' variations** (2026-12-05), primary: variations (secondary latent):
  - Athletics (Endurance): Powerhouse (Strength), Pacer (Focus), Unbroken (Fortitude), Sprinter (Dexterity)
  - Acrobatics (Dexterity): Vaulter (Strength), Wire-walker (Awareness), Scrambler (Adaptability), Contortionist (Endurance)
  - Fighting (Strength): Duelist (Dexterity), Brawler (Endurance), Technician (Cognition), Champion (Charisma)
  - Marksmanship (Focus): Hawkeye (Awareness), Reckoner (Cognition), Steady Arm (Endurance), Cold Blood (Fortitude)
  - Fingerwork (Dexterity): Light Fingers (Awareness), Tinker (Adaptability), Steady Hands (Endurance), Breaker (Strength)
  - Sneakery (Awareness): Shadow (Dexterity), Lurker (Focus), Infiltrator (Adaptability), Planner (Cognition)
  - Perception (Awareness): Sentinel (Focus), Keen Eye (Cognition), Sixth Sense (Adaptability), Hair-trigger (Dexterity)
  - Survival (Fortitude): Hardened (Endurance), Forager (Adaptability), Wayfinder (Focus), Shepherd (Charisma)
  - Hunting (Endurance): Stalker (Focus), Trapper (Dexterity), Big Game (Strength), Relentless (Fortitude)
  - Beastology (Charisma): Tamer (Fortitude), Whisperer (Adaptability), Naturalist (Cognition), Wrangler (Strength)
  - Investigation (Cognition; moved to Awareness below): Sleuth (Awareness), Archivist (Focus), Interrogator (Charisma), Enforcer (Strength)
  - Lore (Fortitude; moved to Cognition below): Scholar (Focus), Storykeeper (Charisma), Polymath (Adaptability), Wanderer (Endurance)
  - Spellcraft (Focus): Theorist (Cognition), Spell-reader (Awareness), Warder (Fortitude), Channeler (Endurance)
  - Linguistics (Adaptability): Interpreter (Charisma), Mimic (Awareness), Philologist (Fortitude), Signer (Dexterity)
  - Empathy (Adaptability; moved to Fortitude below): Intuitive (Awareness), Confidant (Charisma), Anchor (Fortitude), Mirror (Dexterity)
  - Therapeutics (Cognition): Surgeon (Focus), Diagnostician (Awareness), Caretaker (Charisma), Bonesetter (Strength)
  - Influence (Charisma): Silver Tongue (Adaptability), Advocate (Cognition), Hard Bargainer (Fortitude), Strongarm (Strength)
  - Performance (Charisma): Improviser (Adaptability), Composer (Cognition), Spectacle (Strength), Trouper (Fortitude)
  - Leadership (Strength; moved to Adaptability below): Commander (Charisma), Tactician (Cognition), Vanguard (Endurance), Skirmisher (Dexterity)
  - Primaries are unchanged. Old secondaries that weren't related to the primary were replaced (Marksmanship's Strength, Fingerwork's Focus, Perception's Endurance, Hunting's Awareness, Lore's Cognition, Therapeutics' Fortitude, Performance's Dexterity). As secondaries: Adaptability 9, Awareness, Cognition and Focus 8 each, Charisma and Fortitude 6, Endurance 5, Strength 4, Dexterity 3.
- **Four variations per skill: every related latent** (2026-12-05, was three). Each skill offers a variation through all four latents that share its primary's row or column; the fourth for each built-in skill is the last one in its list above. Existing libraries gain them once (built-in skills their named fourth, other skills unnamed variations for the missing related latents); a variation deleted later stays deleted. As secondaries every latent now appears 8 times, and 9 for Strength, Cognition, Adaptability and Fortitude (the four related to Charisma, which is the one primary with three skills).
  - Primaries stayed as they were at first (moved for balance later the same day, below): two skills per latent and three on Charisma (Beastology, Influence, Performance), which is as even as 19 skills over 9 latents allows. Rows 6/6/7, columns 7/6/6.
  - Population effect: through the best variation, average skill potential goes from 2.49 (three variations) to 2.72; with a primary of 0–8, from 2.04 to 2.29; skills at A or better from 23.4% to 28.3%. Through the worst, 1.23.
- **Sheet skill rows** (2026-12-05): line one reads "Skill: Variation" (e.g. Beastology: Whisperer); the skill name opens the skill's library page. (The variation was a menu to change it until the same day's lock-in, below.) Line two names the two latents (Charisma + Adaptability). The row's rank text is gone; the − and + buttons stay, and the rungs show the rank.
- **Primaries moved for balance** (2026-12-05, after the fourth variation): Lore Fortitude → **Cognition**; Investigation Cognition → **Awareness** (the owner's pick over Strength, which would have been perfectly even); Leadership Strength → **Adaptability**; Empathy Adaptability → **Fortitude**. Their variations now:
  - Investigation (Awareness): Sleuth (Cognition), Archivist (Focus), Tail (Dexterity), Undercover (Adaptability). Interrogator and Enforcer went, as neither latent is related to Awareness.
  - Lore (Cognition): Scholar (Focus), Storykeeper (Charisma), Antiquarian (Awareness), Delver (Strength). Polymath and Wanderer went.
  - Empathy (Fortitude): Confidant (Charisma), Intuitive (Adaptability), Anchor (Endurance), Listener (Focus). Mirror went.
  - Leadership (Adaptability): Commander (Charisma), Vanguard (Fortitude), Skirmisher (Dexterity), Tactician (Awareness).
  - Primaries per latent: Strength 1 (Fighting), Awareness and Charisma 3, every other latent 2. Rows 5/7/7, columns 6/7/6. As secondaries: Adaptability 10; Strength, Cognition, Focus and Fortitude 9; Dexterity and Awareness 8; Endurance and Charisma 7.
  - Existing libraries take the new primary and variations once, for any of these four skills still on its old primary. A character's chosen variation is kept when it still exists, otherwise they take their best.
  - Population: unchanged in effect (best-variation average 2.71, A or better 28.3%).
- **Labor** (2026-12-06), a new Body skill on **Strength** (Fighting had been Strength's only skill): hard physical work, hauling, digging, building, forging and farming. Variations: Workhorse (Endurance), Artisan (Dexterity; reworded the same day, see below), Engineer (Cognition), Foreman (Charisma). A library with the built-in skills gains it once, after Athletics.
  - Population (4,000 random people): average potential through the best variation 2.73, A or better 28.6%, right at the average of all skills. Best variation: Workhorse 28%, Artisan 26%, Engineer 24%, Foreman 21%. With every related latent offering a variation, all 20 skills now average within 0.04 tiers of one another; they differ in who is good at them, not in how high people go.
  - Primaries per latent: Awareness and Charisma 3, every other latent 2. Rows 6/7/7, columns 7/7/6.
- **Crafting** (2026-12-06), a new Finesse skill on **Focus**. It covers *how* a crafter works, not what they make (owner's framing). Variations: Inventor (Cognition), designs new things; Appraiser (Awareness), an eye for materials, flaws and quality; Smith (Endurance), long, heavy work at the forge, the loom or the bench; Perfectionist (Fortitude), scraps it and starts again until it's right. A library with the built-in skills gains it once, after Sneakery. Population: best-variation average 2.73, A or better 28.8%; best variation Inventor 30%, Appraiser 26%, Smith 23%, Perfectionist 21%. Primaries now: Awareness, Focus and Charisma 3, every other latent 2.
- **Riding** (2026-12-06), a new Finesse skill on **Dexterity** (the owner's pick over Adaptability): handling mounts, wagons and boats, and staying in control at speed. Variations: Lancer (Strength), power in the charge, masters big, strong mounts; Outrider (Endurance), long days in the saddle or at the reins; Helmsman (Awareness), reads terrain, water and weather ahead, steers boats and wagons; Trick Rider (Adaptability), vaults, stunts, takes to any new mount or vessel. Gained once, after Crafting. Primaries now: Dexterity, Awareness, Focus and Charisma 3, the other five latents 2; rows 7/8/7.
- **Empathy's variations reworked** (2026-12-06), so it holds deception too rather than a separate Deception skill: Confidant → **Manipulator** (Charisma), draws people out to use what they say; Intuitive → **Chameleon** (Adaptability), matches the energy of any person or room, true command of their own thoughts and feelings; Listener → **Poet** (Focus), holds a feeling for a long time and gives it articulate, nuanced voice; Anchor (Endurance) stays. Existing libraries take the new ones once where the old name and latent remain (no character had specialized in Empathy).
- **Labor's Artisan is about flair, not trades** (2026-12-06): "Work with an artistic flair: handsome as well as sound" (was "Skilled trades: masonry, carpentry and smithing"), so it doesn't claim Crafting's ground.
- **The rule for skills and variations** (2026-12-06): each describes **how a character approaches challenges** with the skill, not a job description or a specific material output. An audit against it rewrote 8 skill descriptions and 17 variations (applied once to existing libraries where the old wording remained):
  - Renamed: Hunting's Big Game → **Mauler** ("Takes on the biggest quarry head-on, with raw power"); Crafting's Smith → **Tireless** ("Endures long, heavy work without the quality slipping"). Job-title names that read as archetypes (Surgeon, Engineer, Foreman, Archivist, Poet, Helmsman) stay, with approach descriptions.
  - Reworded from tasks or objects to approaches: Workhorse, Engineer, Tinker, Breaker, Trapper, Wayfinder, Storykeeper, Delver, Archivist, Bonesetter, Composer, Spectacle, Powerhouse, Helmsman; and Signer, in the owner's words: "Communicating with more than words, picking up every extralinguistic cue."
  - Skill descriptions: Labor ("Meeting a task with bodily effort: putting your back into it until the work is done."), Hunting (no butchering or preserving), Performance (no list of art forms), Marksmanship (no list of weapons), Lore (the past as a way to understand the present).
  - Overlaps removed: Beastology no longer includes riding (Riding's ground); Investigation no longer includes appraising worth (Crafting's Appraiser); Leadership no longer includes intimidation (left to Influence's Strongarm and Fighting's Champion). Influence (what people believe) and Empathy's Manipulator (what they reveal) both reach for deception; kept as is.
- **The skill map** (2026-12-06, reworked three times the same day): the library's Skills view is a chart with the selected skill's page below, like Languages and Orthographies; the list is gone. It is **compact swim lanes**: one lane per group (Body, Finesse, Senses, Mind, People), its skills as cards flowing along it in latent order, so a lane is only as long as its skills (a fixed column per latent left most of the grid empty). Each card is tagged with its primary latent in that latent's band colour (Physical, Mental, Emotional) and lists its variations, each with a dot in its secondary's band colour (hover for the two latents). No stars, icons or night-sky theme (a circle and loose organic clusters were tried first; the groups are rigid, so lanes suit them). The latent buttons above, grouped by band with each one's count of primaries, light every skill and variation that draws on a latent; clicking a card opens that skill. A Find menu and + New skill sit above it.
- **Base skills and specialization** (2026-12-06): a character first trains a skill as its **base**, governed by the primary latent alone, and it progresses normally with no specialization. **The base keeps the 55 / 45 split with an empty second latent at value 0** (owner's fix the same day, so a base skill isn't the primary at full weight), which caps it below any specialization; this is under the hood and shown nowhere. A skill with no variations can't specialize, so it stays on its primary at full weight. They can **specialize** at any time, which adds the variation's latent (55% primary, 45% secondary) and starts them using the skill that way; the rank carries over. Specializing is permanent (narratively only some variations may be open to a character, and an early choice can be regretted); to choose again, forget the skill and add it anew. Skills on existing sheets with no recorded choice are base skills.
  - The add menu lists skills only, each with that character's range of potential (e.g. Labor · F–S). A base row reads "Skill" with "Primary · base" and the variations as buttons below (no "Specialize:" label; the buttons are affordance enough); hovering a variation previews its potential in the bar (its tooltip gives only the two latents and the short description), and clicking it specializes, after a confirm. A specialized row reads "Skill: Variation" with its two latents below.
  - The generator and the population charts still show each skill's potential through its best variation; the sheet's Skills Map and Linguistics' help with orthographies use the skill as the character has it (base or specialized).
- **No tooltips on the bars' boxes** (2026-12-06): a rung no longer has a tooltip; what it said is mostly on the rung itself.
- **Progress bars** (2026-12-05), every one (magic schools, spells, skills, languages, orthographies, and the generator's ladders): taller and chunkier (rungs 50px, were 34), with + stacked over − beside the bar instead of under the name, and the name (and its second line) centred in the row. The level text that sat between − and + is gone; the rungs show the level, and the buttons' tooltips give the steps. The × to forget stays by the name.
- **Skill groups** (2026-12-05): Body, Finesse, Senses, Mind, People (Senses was "Senses and wilds"). Each skill has a group, set in its library page; the library list, the generator and the sheet show skills by group. The ⅔ and ⅓ marks were dropped from skill lists (the editor still labels primary and secondary).

Proposed: skills share one set of skill rules (thresholds, combine method, ×3 growth) with the same defaults as Adjuration, editable under Rules → Skill Rules. A new roll starts with no known skills.

## Spells and reagents

Decided (2026-12-04):
- **No requirements.** Spells need no reagents, components or conditions: casting is psychosomatics plus language. The requirement library (and burden) is removed.
- **Reagents modify casting** and are graded only by class, one per tier: Common (F), Uncommon (D), Rare (C), Epic (B), Legendary (A), Mythic (S), Primordial (SS), Celestial (SSS). Specific reagents aren't named.
- **A spell has a school, a base tier (the lowest level it can be cast at), a description, and an effect for each tier from its base up to SSS** describing how its power scales.
- **Known spells:** a character knows a spell at a level (base tier or higher). They cast it up to that level without a reagent. A spell they don't know, or a level above what they know, takes a reagent of the tier being cast.
- **Future:** Claude will evaluate all spells and recommend base tiers based on relative power.

- **Spells sit inside their school on the sheet** (2026-12-05). Learning a spell from a school the character doesn't know adds the school at nothing attained. Forgetting a school forgets its spells. A spell's row has a rung per tier: blank below its base tier, gold up to the level it's known at; click a rung or use −/+ to set it.
- **Known level is not capped by attained school tier** (2026-12-04). A character can know a spell at any level from its base tier up, regardless of how far they've attained in its school.
- **Colleges** (2026-12-05): a magical organization below schools, only for organizing spells. A college belongs to one school; a spell must have a school and may have one college within it (or none). Colleges play no part in mastery of schools or spells. They are made from a spell's page (College → "+ New college…") and renamed or deleted there; deleting a college leaves its spells in the school, and removing a school removes its colleges. The spell list groups spells by school, then college, and can be filtered by college. Stored as `colleges` (`{id, systemId, schoolId, name}`) with `collegeId` on a spell.
- **Delete all spells** (2026-12-05): a button in the Spells list deletes every spell after a confirmation; characters lose their known spells, and schools and colleges are kept.

## Lineages and species

Decided (2026-12-04):
- **Lineages are evolutionary paths** that house sub-species. All sub-species of a lineage share related features: the lineage records the shared features, each sub-species its distinct ones.
- **Lineages and their sub-species:**

  | Lineage | Sub-species |
  | --- | --- |
  | Primordial | none yet |
  | Human | Human, Teufel, Forod, Varnal |
  | Elf | Elf, Elohin, Guenir, Mapokante |
  | Gnome | Ddokin, Hune, Goblin, Shelvet |
  | Dwarf | Dwarf, Orc, Darug, Sektin |
  | Ogre | Ogre, Theerkin |

- **Lineage parameters, inherited by every sub-species, which can override any of them** (2026-12-04):
  - **Lifespan** (years).
  - **Size:** Tiny, Small, Medium, Large, Huge, Gigantic.
  - ~~Gain / decay~~ per-latent modifiers (2026-12-04) were **removed** (owner, 2026-12-07: not needed), with their heatmap and the percentages on the character sheet; old values are dropped from the library.
  - **Habitat** (2026-12-07, owner's decision): where a species prefers to settle, checked against the map.
    - **Climate preference:** one of five climates, the Köppen groups (my grouping of the map's 30 Köppen classes): **Tropical** (A), **Arid** (B), **Temperate** (C), **Continental** (D), **Polar** (E).
    - **Elevation preference:** **Flat**, **Hilly** or **Mountainous**, from the heightmap. My thresholds: the relief inside the hex (lowest to highest ground) under 300 m is flat, 300–1,000 m hilly, 1,000 m or more mountainous, and any hex above 2,500 m is mountainous. On the current map that gives about 29% flat, 46% hilly and 24% mountainous land.
    - **A multiplier beside each.** When a species settles a hex that matches a preference, the food the hex gives *that species only* is multiplied; when both match, both multipliers apply. A set preference without a multiplier uses ×1.5 (my default). The History generator, being rebuilt, will apply these; `speciesFoodMult(species, hex)` gives the number.
    - Edited in the **Species table** (which replaces the gain/decay map) and on the lineage page below it, under Habitat. A lineage row sets what its sub-species inherit; a blank sub-species value inherits.
    - **Temperature and precipitation** (2026-12-07, owner's request), each with a multiplier like the others. **Temperature** (the yearly mean, the map's Temperature layer): **Cold** under 8 °C, **Mild** 8–20 °C, **Hot** 20 °C or more (my thresholds; about 28%, 37% and 35% of land). **Precipitation** (the yearly mean, the map's Precipitation layer): **Low** under 30 mm a month, **Medium** 30–80, **High** 80 or more (my thresholds; about 31%, 47% and 22% of land). Every preference a hex matches multiplies that species' food there.
    - **Habitat slots** (2026-12-07, owner's request): below the Species table, a visualizer for carving the world into fields. One row per measure (Climate, Elevation, Temperature, Precipitation) with a box per class showing its share of land and the species that prefer it, plus a No preference box. Below it, every combination of the four as a grid (climate and elevation down, temperature and precipitation across), each cell shaded by how much land it covers, with its share and a dot for each species whose preferences it matches (a blank preference matches anything). Land shares need the map; without it the page offers a Load the map button.
    - **Set by dragging, with shared multipliers** (2026-12-07, owner's decision), replacing the Species table and the habitat fields on the lineage page:
      - The Species page shows every species as a chip, grouped by lineage (click a lineage's name to open its page). Drag a chip onto a cell of **Every combination** to give it all four preferences, onto one measure's box to set just that one, or onto that measure's **No preference** box to clear it. On a touch screen, tap the chip, then the cell or box. Every drop saves the library (and commits it when GitHub is connected).
      - **Preferences belong to each species, with no inheritance.** On load, a lineage with sub-species hands its preferences to the sub-species that set none, then keeps none itself; a lineage without sub-species keeps its own.
      - **One food multiplier per measure for everyone** (`lib.habitatMult`: climate, terrain, temp, precip), set above the palette. Each match multiplies; the page shows what a hex matching all four gives. Existing libraries start from the most common per-species value, which was ×1.1 for each measure (7 of 9 lineages); the per-species multipliers are dropped. This supersedes "A multiplier beside each" and "Edited in the Species table" above.
      - Birth rate stays on the lineage page (and each sub-species' overrides).
      - **Simplified** (2026-12-07, owner's request): the By measure section and every hint on the page are gone; the page is the multipliers, a **Reset** button, a box per lineage, and the grid filling the page's width. A lineage's box holds the chips of its species with no preferences. A placed species shows as its named chip in each cell it fits (one cell when all four are set), not as a dot. Drag a chip onto a cell to give it that cell's four, or back onto a box to clear them; Reset (after a confirmation) clears everyone. Clicking a chip opens its lineage's page below with that sub-species' details open; clicking a box's name opens the lineage. Tap-to-place is dropped, so placing needs a mouse.
    - The map's Layers panel has a **Habitat** section for everyone (not only with `?raw`): Nothing, Climate (five groups) or Elevation (flat, hilly, mountainous), with opacity and a legend.
  - **Selecting a species no longer scrolls** the page down to its details (owner, 2026-12-07).
- A character's species is one sub-species. A lineage with no sub-species (Primordial, for now) can be picked directly.
- **Not yet:** features and mechanics for any lineage or sub-species, age ranges by species, and whether species affect latents. Species are picked by hand; rolling keeps the chosen species.

## Age

Decided (2026-12-04):
- **Age is a category, not a number:** Baby, Child, Adolescent, Adult, Elder.
- **Current values are capped by age, for every character** (rounding and minimums decided 2026-12-04):
  - Baby: 2.
  - Child: 20% of the latent, rounded to the nearest whole number, at least 3.
  - Adolescent: 70% of the latent, rounded, at least 1 above the Child cap.
  - Adult and Elder: no cap.
  - Every cap is limited by the latent. **Crossing an age boundary always raises the cap by at least 1 point** if the latent allows; 2 is the lowest cap.

  | Latent | 1 | 2 | 3 | 5 | 8 | 13 | 21 | 34 | 55 | 89 | 144 | 233 |
  | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
  | Baby | 1 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
  | Child | 1 | 2 | 3 | 3 | 3 | 3 | 4 | 7 | 11 | 18 | 29 | 47 |
  | Adolescent | 1 | 2 | 3 | 4 | 6 | 9 | 15 | 24 | 39 | 62 | 101 | 163 |
  | Adult / Elder | 1 | 2 | 3 | 5 | 8 | 13 | 21 | 34 | 55 | 89 | 144 | 233 |
- **Elders gain 25% more noise from their experientials.**

How the app applies it: rolling and rerolling current values stay under the cap; typed values are held to it; changing a character's age lowers any current value above the new cap (a saved character's sheet asks first). Each latent's bar shows a tick where the cap sits. Age and species stay set when rolling. A character with no age set is uncapped. The Population charts still simulate uncapped (adult) characters.

## Library tab

- **Order** (2026-12-05): Lineages, Languages, Orthographies, Skills, Spells. Lineages opens first.

## Library file

- **`magic-library.json` at the repo root is the shared source of truth** (with GitHub saving, the copy on GitHub is the latest; `git pull` first) (2026-12-03): latent rules, magic systems, skill rules, skills, spells and roster. Claude reads and edits this file; the browser's own storage is only a cache.
- In Chrome or Edge the page links to the file once (Library tab → Open library file…) and saves every change to it automatically. When linking, the file's contents replace the browser's. Safari and Firefox use Export/Import instead.
- The page shows a warning banner whenever changes can't be saved (blocked storage, file not linked, permission lost, write failed).
- When Claude edits the file directly, the user reloads the page (or reconnects) to pick up the changes. Avoid editing in the page and in the file at the same time.

## Generator tool

- Single self-contained HTML file, no dependencies; rules, current character and roster saved in the browser, with JSON export/import.
- Lock any latent or experiential to keep it when rerolling; any value can be set by hand (doing so locks it).
- **Four tabs** (2026-12-03): **Character** (latent sheet, experientials, summary, magic tier ladder with shape chart and reading, known skills, roster); **Library** (spells, skills, and the library file link); **Population** (latent distributions plus magic potential tiers per school); **Rules** (latent value tiers, noise share, **Magic System Rules**, **Skill Rules**).
- Population view summarizes distributions (key odds, totals, latents per tier, best/worst latent, row/column totals, realization) rather than listing individuals.
- The Defense column (Endurance + Focus + Fortitude) doubles as logorrhea resistance.
- **Not yet:** names (will come from a culture-specific name generator), age and species (species will vary age widely).
- **Generator and Roster are separate tabs** (2026-12-04). Tabs are now Generator, Roster, Library, Population, Rules.
  - **Generator** (was Character) shows everything about a rolled character's potential: latents, experientials, summary, every school's tier ladder and every library skill's potential. It has no attained, known skills or known spells.
  - **Roster** shows a card per saved character; opening one shows that character's own sheet with only what they know. A saved character starts knowing no schools, skills or spells; they are added on the sheet. Schools are now "known" per character like skills, and attained is tracked only for known schools and skills.
  - **Space for identity:** name and age are typed by hand in the Generator and on the sheet; species is shown but not selectable until species are defined.
  - The Library shows which roster characters know each spell or skill, with links to their sheets.
- **Population moves into the Generator; tabs are Generator, Rules, Library, Roster** (2026-12-04). The Population tab is gone: its charts sit at the bottom of the Generator and mark where the current character falls (outlined in gold, with percentiles). The population is simulated once and re-simulated when rules change or on **Simulate again**; rolling only redraws the markers. Species are picked from lineages (see Lineages and species).
- **Generator layout** (2026-12-05): the "Shape of their magic" and new "Shape of their skills" diagrams, each with its reading (strongest and weakest, how many reach B+; for skills also strongest and weakest group), sit directly under the latent table so the page flows without a gap. The Magic and Skills panels below are full width, fold (remembered), and each sorts "as defined" or "by potential".
- **Magic Map and Skills Map** (2026-12-05): the shape diagrams are named "Magic Map" and "Skills Map". Character sheets have them too, under the latent table, showing only known schools and known skills (rank in gold); with nothing known the map stays, empty. Generator ladders show no "latent X · aptitude Y" line (skills keep their latent names).
- **Maps with one or two items** (2026-12-05): a radar needs three points, so with one or two known schools or skills the map shows a tier bar per item on the same F–SSS scale (dashed = latent through its whole tier, purple = aptitude partway into its tier, gold underline = rank), read like the ladders. From three items it draws the map again.
- **Sheet uses the generator's side column** (2026-12-05): the sheet's Identity block (Name, Species with size, Age with lifespan) and a Summary block match the generator's; the big name heading and the species/age row above the latent table are gone.
- **Less text on the generator** (2026-12-05): no header subtitle, no explanatory notes under the latent table, identity or diagrams, no "(set in Rules)" after the system name. An age's cap rule shows only as a tooltip on that age.
- **Latent table** (2026-12-05): row and column totals have no labels (the row and column headers already name them; "Total" keeps its label). Character sheets use the same table as the generator, totals included, with only current values editable.
- **Deleting a character** (2026-12-05): the sheet has a red **Delete character** button (was a "Remove from roster" link); it still asks first.

## Languages

- **Language generator in the Library** (2026-12-05). Languages are naming languages, not full languages: a sound inventory (IPA with a spelling), syllable shapes, 30 sample words (25 until 2026-12-05), one sample sentence, and a word/name generator.
- **Languages are baked** (2026-12-05). A language is generated once from its seed and settings, and its sounds, sample words and grammar are saved with it in `magic-library.json` (`languages[].baked`, sounds as space-separated IPA). Later changes to the generator never rewrite an existing language. A language is regenerated only when it is rerolled, one of its settings changes, or a language it is built from (its parent or contact language) is regenerated; then everything built from it regenerates too. Generated words are kept as text and never change.
- **Syntax (4):** Head-final (SOV), Head-initial (SVO), Verb-initial (VSO), Non-configurational (free order; shown in a seeded most-common order).
- **Morphology (5, a scale from fewest pieces per word to most):** Isolating, Analytic (English-like), Agglutinative, Fusional, Polysynthetic. It tilts word length (see Readability).
- **Phonology realms (6); each language blends two, a primary and a secondary, 50–95% primary.** Widened 2026-12-05 to a broad IPA set, including th (θ ð):

| Realm | Feel | Consonants | Vowels | Syllables |
| --- | --- | --- | --- | --- |
| Labial | soft, round, murmuring | p b m f v w ɸ β ʍ | o u y ø ɔ œ ʊ | CV, CVC, V, VC |
| Sibilant | sharp, whispering, crisp | s z ʃ ʒ ts dz tʃ dʒ θ ð ɕ ʑ ʂ ʐ | i e ɪ ɛ iː | CV, CVC, CCV, VC |
| Guttural | deep, rough, ancient | k g q ɢ x ɣ χ ʁ ħ ʕ ʔ h | a ɑ o ɒ ʌ | CVC, CV, CVCC, VC |
| Percussive | clipped, martial, rhythmic | t d k g p b tʼ kʼ pʼ ʈ ɖ c ɟ | a e ə ʌ | CCVC, CVC, CVCC, CV, CCV |
| Liquid | smooth, lilting, elegant | l r ɾ ʎ ɫ j w m n ŋ ɲ ð | long vowels, ɪ ʊ | open CV, V, CVC |
| Melodic | sung, airy, hypnotic | m n ɲ ŋ l h w j | many vowels, nasal vowels, diphthongs | V, CV |

  Every language also has m n t k p s l and a i u (usually e o). A root takes most of its primary realm, some of its secondary, and a few sounds from other realms, for about 23–42 sounds (average about 33). Tones are a feature of a language, not separate vowels: Melodic-leaning languages are often tonal, and a tonal language marks high (á) and low (à) tones on its words.
- **Readability over accuracy** (2026-12-05). Words are meant to read well on an English fantasy page, not to be realistic:
  - Word length: mostly 2 syllables; isolating leans to 1, polysynthetic to 3; 4 is rare (about 1–3%). The median word is 4–6 letters. Syllables join by dropping a consonant, not adding a vowel, so words keep their intended length.
  - Shape: at most one consonant cluster and one ejective per word, no three vowel letters in a row, and a word whose spelling runs past a letter limit (5/8/10/12 letters for 1–4 syllables) is redrawn. Grammar pieces (endings, small words) are one short syllable.
  - Spelling: each language has a **Readable** spelling (default) and a **Precise** spelling (a letter or mark per sound). Readable keeps marks on vowels because they suit fantasy names (2026-12-05): ɑ â, ɒ å, ø ø, œ ö, y ü, ɔ ô, ɛ ä, ə ë, ɪ ï, ʊ û, ʌ ŭ, long vowels with a macron (ā ē ī ō ū), and þ and ð for the th sounds in both spellings. It drops tone marks, spells close consonants alike (ʂ and ɕ both "sh", χ "kh", ejectives as plain t k p), spells nasal vowels "an", "en"…, and allows at most one apostrophe. The IPA always shows the exact sounds. Spelling is display only and regenerates nothing.
  - Diversity comes from sounds, realm blends and syllable shapes rather than length.
  - Languages baked by an earlier generator show an **Update** button that rebuilds the family with the same seeds and settings (generated words are kept).
- **Irregular words** (2026-12-05): when a sound change would leave a sample word strange (a single sound, all vowels or no vowel, a tangle of clusters, or identical to another word), that word resists the change and keeps its older form, like irregular words in real languages. The rest of the language still follows the rule. Irregular words have a dotted underline, the tooltip says which change they resisted, and the changes list names them. New roots are always at least two sounds long.
- **Family trees:** a family's root gets a random syntax, morphology, two realms and blend, each overridable. Child and sibling languages start from the parent's words and grammar and drift: sound changes chosen to suit the child's realms (about 30 kinds: lenition, palatalization, th-fronting, tonogenesis, final consonant loss, nasal vowels and so on), some words replaced by new roots, and sometimes a shift in word order, morphology or sound blend. Every drift can be overridden. Trees fold in the side panel, per family and per branch.
- **Drift strength** (rescaled 2026-12-05): Light (the old Moderate: 4 sound changes, 15% new roots), Moderate (the old Heavy: 7 changes, 35% new roots), Heavy (new: 12 changes, 60% new roots, both realms can change, morphology can move two steps). Existing languages were moved onto the new scale. New languages default to Moderate.
- **Sample words** show the parent's word struck through wherever it changed; a new root or loanword is purple. No "new" labels.
- **Contact languages** (2026-12-05): a child of one language shaped by contact with another existing language (often from another family), with an Influence setting (random 25–60%, overridable 10–80%). It borrows sample words and small words (once, but, and…), never endings; loanwords are fitted to the nearest sounds the language has; it adopts some of the other language's sounds (and possibly its tones); its grammar only simplifies: word order moves toward SVO or a shared order, free order becomes fixed, morphology moves to the simpler of the two and sometimes a step simpler. The page lists what was borrowed, adopted and fitted.
- **Sample words (same 30 for every language; ten of each, changed 2026-12-05):** nouns person, child, water, fire, sun, moon, stone, tree, hand, eye; verbs be, go, see, eat, know, sit, wish, give, speak, die; adjectives good, bad, big, small, old, young, new, cold, red, long. Languages made with 25 words keep every word they had and only gain the five new ones: a child mostly takes its parent's new word fitted to its own sounds (some get a new root, at its drift's rate), a root gets new words.
- **Sample sentence:** "Once I was young, I'm not a kid anymore, but sometimes I sit and wish I was a kid again." Rendered in the language's word order and morphology with a word-by-word gloss and IPA.
- **Word generator:** one word at a time from the language's sounds, for a typed English word or a random common one; **Generate name** compounds two sample words (e.g. "Stone-Hand"). Generated words are saved with the language.

- **Living and dead languages** (2026-12-05; terms changed later that day): only the deepest generation (the modern era) is spoken. A language there is **living**; **every other language is dead**. A dead language whose line continues down to a living language is **ancestral**; one whose line stops short is on an **extinct branch**, marked with how many generations before the modern era it ends (−1, −2…). "Dead" no longer means "extinct branch". The family header shows its number of generations and living languages, and each language page says how to keep a dead branch alive (extend it to the deepest generation). Adding a deeper generation anywhere in a family kills every branch that doesn't reach it.
- **Clicks** (2026-12-05): ʘ ǀ ǃ ǁ ǂ are in the sound library, all written **!** in both spellings. They are rare: a root has about a 3% chance of one to three clicks, more when Percussive or Melodic. A click only starts a word (for readability). Contact languages can pass clicks on.
- **Signed languages** (2026-12-05): a language's **Communication** is Spoken, Spoken with a signed form (a tag; generation is unchanged), or Signed only. Signed only is a blank sound style: no sounds, and signs are written as English glosses in capitals (WATER, BE-PST.1SG). A new family root is signed about 3% of the time. A child of a signed language stays signed unless it gains a spoken form (Light 15%, Moderate 30%, Heavy 50%, or about 40% plus the influence in contact with a spoken language); then every word is new, in the contact language's sounds or new ones. A child of a spoken language is spoken unless set to signed. A spoken language in contact with a signed one borrows no words or sounds, only simpler grammar. All of this can be set by hand.
- **Eras** (changed 2026-12-05): only the oldest generation is **Ancient** and only the newest is **Modern**. The generations between are split as evenly as possible into **Old**, then **Middle**; one word can cover several generations, and an odd one out goes to Middle (3 generations: Ancient, Middle, Modern; 4: Ancient, Old, Middle, Modern; 5: Ancient, Old, Middle, Middle, Modern; 6: Ancient, Old, Old, Middle, Middle, Modern). The language page shows the era with living/ancestral/dead.
- **Origin languages** (2026-12-05): a language can be marked as the origin language of one or more species (a sub-species, or a whole lineage), on its detail page. The tree shows the species on the language, and a character's sheet suggests their species' origin languages. Most languages aren't one, so the page shows only a small "+ origin of a species" link until one is set.

- **Simulated families** (2026-12-05): all languages, orthographies and roster characters were deleted and replaced by a simulation (`tools/simulate-languages.js`, seed 26; method and reasoning in `docs/language-simulation.md`). Five families, one per lineage with species (Primordial has none), over five generations: the root is the origin language of the lineage's namesake species; generation 2 splits into a core line plus an origin language for each other species; then a birth–death process with geographic contact (gravity model) gives 64 modern languages, 95 ancestral and 8 dead (dead branches are single languages). Drift scales with the speakers' lifespan (long-lived peoples change less per generation), migration distance and founder events. Writing was invented as ideograms by two ancient peoples and spread by inheritance, contact borrowing and stimulus diffusion, moving only toward sound-writing, by fit to each language's syllables, vowels and morphology; every type is in modern use.
- **Lineage-based generation** (2026-12-05): the Historical Linguistics generator works only from lineages. A setting picks the **proto-language's lineage** (Primordial for this world); the proto-language is named "Proto-" plus that lineage and starts no family. Every other lineage starts one family, with its own controls: living languages, drift ×, contact ×, and **fate**: lives on, or dies out after a chosen generation (its last languages become substrates in the next generation of the peoples its species tend to merge with, as language shift; "absorbed by" lineages was removed later that day). This replaces "one family per lineage", "families" and "extinct families". Example: the Gnome family can die out because Gnomes moved into Human and Dwarf societies.
- **Extinct branches** (2026-12-05): the generator's "dead languages, at least/at most" are now "extinct branches, at least/at most": single languages inside living families whose line ends before the modern era.
- **Orthography names** (2026-12-05): an auto-named orthography never includes its type. It is named with a new word for "writing" in the language it first took shape in, saved with that language's words; further orthographies born in the same language use synonyms (script, letters, signs, marks, inscription). The current library's orthographies were renamed this way.
- **Merging peoples** (2026-12-05, made per species the same day): the generator's **Species tendencies** table gives each species a "Tends to merge with" list of other species, in any family, whatever its family's fate. Those peoples start closer, migrate toward each other and are in contact more often, and when a family dies out its species shift into the peoples they merge with (this replaced the "Absorbed by" checkboxes). The effect is doubled when both name each other.
- **Orthographies expand, then contract** (2026-12-05): orthographies multiply in the Old and Middle eras and consolidate toward the modern era, where languages take up the most-used script around them ("Modern consolidation ×"). A language can gain two scripts from one source in the same era, and its daughters and contact languages may take one or the other. After the Ancient era a new script never starts as an ideogram: it takes one of the types already known by its era.
- **Delete all languages and orthographies** (2026-12-05): a button in the Historical Linguistics generator deletes every language and orthography, with the same "Also delete all characters" checkbox (otherwise characters only lose their languages and orthographies).
- **Orthography history** (2026-12-05): an orthography can record the script it came from (`parentId`) and the language it first took shape in (`born`); its Library page shows "First written in", "Came from" and "Gave rise to".

- **Historical Linguistics generator** (named 2026-12-05): the language simulation is built into the app (Library → Languages), with settings for living languages, generations, families tied to lineages or not, extinct families, dead languages, living signed languages, contact, drift pace, lifespan-driven drift, inventions of writing, a tendency toward one script type, pace toward sound-writing, script variety, spread, written share and every type in modern use (see `docs/language-simulation.md`). Running it replaces all languages and orthographies; characters lose their languages and orthographies, or are all deleted if chosen. The last run's settings are saved as `historicalLinguistics` in the library.
- **Proto-Primordial** (2026-12-05): every family descends from one root, Proto-Primordial, an unattested theoretical language with no sounds or words. It sits at the centre of the language chart, and its page (name, description, families) opens from there. Stored as `proto` in the library.
- **One timeline** (2026-12-05, replacing per-family depth): all families are contemporary, so the modern era is the deepest generation anywhere. A family or branch that stops short of it is dead, and eras (Ancient, Old, Middle, Modern) are counted across the whole world. A brand-new hand-made family starts dead until it is extended.
- **Language chart** (2026-12-05): the Languages view is a radial family chart instead of a list. Proto-Primordial is in the centre; each ring is a generation, oldest inside, labelled by era; each family is a wedge in its own colour; a language's width is the number of languages its line ends in; extinct branches stop at their ring (marked †, in their family's colour: dead languages are not greyed, changed 2026-12-05). Origin languages are bold and signed languages dashed. Contacts are drawn as curves for the selected language only (the "Show contacts" checkbox was removed 2026-12-05). **Show an orthography** (2026-12-05): a dropdown next to "Find a language" outlines the languages written in one orthography, in its type's colour, and fades the rest; an orthography's page links to the tree with it set ("Show these languages in the language tree"). An era that spans several generations is labelled once, centred across them. Click any language to open its page below the chart; "Find a language" jumps to one. Opening one doesn't scroll the page, and there is no "Back to the chart" link (removed 2026-12-05).
- **Orthography chart** (2026-12-05): the Orthographies view is a tree of scripts, coloured by type, in columns by the era they first took shape in, with arrows from the script each came from (solid = evolved, long dashes = borrowed, short dashes = inspired by) and the number of languages using each; a box is taller and wider the more languages use it, and a large box spells out "N languages" (changed 2026-12-05). Click one to open its page below. Scripts record how they came about as `via` (invented, inherited, borrowed, inspired).

## Character languages

- **Known languages on the character sheet** (2026-12-05), with five levels: Basic, Intermediate, Advanced, Fluent, Native. Stored on each roster character as `languages: {languageId: level}` (0 Basic … 4 Native).
- **Adding a language** (2026-12-05): the sheet's menu lists only Modern (living) languages; "Show older languages" adds the Ancient, Old and Middle ones, labeled by era.
- Every character needs at least one native language and can have several. It isn't set when rolling; the sheet warns until one is set. The first language added is Native; later ones start at Basic. Non-native languages are being learned.
- **Difficulty** is per learner: Easy, Challenging or Difficult, shown on each language being learned with its score, and a tooltip explaining it. Reworked 2026-12-05:
  - A language has three systems: word order, morphology and sounds. Systems the learner's native languages use are "known" and make learning easier, but a known system in a new language is still work.
  - Each system starts at difficulty 100. Each language the learner speaks cuts it, natives first, then fluent; the cuts stack (multiply), so knowing more languages makes everything easier. Cuts (changed 2026-12-05 to make learning harder): same system native −35%, fluent −20%; neighboring system native −15%, fluent −10%; far system no cut. Basic to Advanced languages don't count.
  - Systems sit on circles, ordered to be realistic (2026-12-05):
    - Word order: SOV, SVO, VSO, free. SOV and SVO differ by one move, as do SVO and VSO; free order most often leans SOV. Opposites: SOV/VSO, SVO/free.
    - Morphology, following the typological cycle: Isolating → Agglutinative → Polysynthetic → Fusional → Analytic → back to Isolating (isolating languages grow affixes, agglutination taken further is polysynthesis, heavy affixing fuses, fusional endings wear away as in English, analytic becomes isolating).
    - Sounds, neighbors sharing sounds: Melodic, Liquid, Labial, Signed, Percussive, Guttural, Sibilant. Signed (added 2026-12-05) sits between Labial (the most visible sounds) and Percussive (the most rhythmic); it is far from the rest.
    - For sounds, each of the target's two realms is scored by its share of the blend, and a known language knows both of its realms.
  - Total out of 240 (word order 100, morphology 100, sounds 40), shown out of 100. Easy below 72, Challenging 72–84, Difficult 85 and up. With one native language the floor is 65 (every system the same).
  - In testing with one native language: an unrelated language is about 7% Easy, 45% Challenging, 49% Difficult; a child of the native language about 26% Easy, 64% Challenging, 10% Difficult. Native plus a fluent language makes unrelated languages about 26% Easy; two natives about 51%; three about 85%.
  - No native language means no difficulty is shown.
- The language page no longer lists who speaks it (removed 2026-12-05); the page ends with the changes from its parent. Deleting a language removes it from every character.

## Orthographies

- **Orthographies** (writing systems; renamed from "Writing" 2026-12-05) have their own Library tab next to Languages, and are stored as `scripts` in `magic-library.json` (name, type, description). A language lists the orthographies it uses (`languages[].scripts`): it can have several, including several of the same type, and several languages can share one.
- **Types (5):** Ideogram (symbols for the idea of a concept), Logography (symbols for morphemes), Syllabary (consonant + vowel syllables), Abjad (consonants only), Alphabet (phonemes).
- **Reading and writing** levels (renamed 2026-12-05): Can't read, Basic, Functional, Professional, Philosophical, stored on a character as `scripts: {scriptId: 0–3}` (absent = can't read; older Native readings became Philosophical). On the sheet an orthography shows only inside the box of each language the character knows that uses it.
- One skill per orthography, shared across the languages that use it, but **capped by the character's level in each language**: Basic speech caps reading at Basic, Intermediate at Functional, Advanced at Professional, Fluent or Native allows Philosophical.
- **Difficulty** (changed 2026-12-05): every orthography starts at 100. **Knowing one orthography never helps learn another**, not of the same language and not of the same type. Only two things make it easier, and they stack (multiply): Linguistics attained (below) and **aptitude**, the raw current values of Linguistics' latents (Adaptability ⅔, Charisma ⅓) read as its current potential tier, −2.5% per tier (up to −20%).

## Learning levels (languages and orthographies)

- **Each level costs more than the one before** (2026-12-05), like tiers beyond aptitude in magic. The difficulty score (0–100, after every cut) sets how much more: growth = 1 + 2 × score/100 per level. A score of 100 grows ×3 a level, like magic (Basic ×1, then ×3, ×9, ×27); an easy 50 grows ×2. Native isn't learned. The sheet shows each level's cost on its rung, compared with Basic.
- The difficulty tag (until 2026-12-06) keeps its Easy / Challenging / Difficult label; its tooltip is short: each system as familiar, close or new, any Linguistics or aptitude cut, and the growth per level.
- **Languages stay in the order learned** (2026-12-06), like schools and skills: the sheet no longer sorts them by level, which moved a row while it was being edited.
- **Difficulty is shaded into the bar** (2026-12-06), replacing the tag: a language's or orthography's unreached levels take the colour of its difficulty, Easy a mauve between purple and red, Challenging red, Difficult dark red, each level a little deeper than the one before (the × still gives the cost). Reached levels stay purple with gold, the level in progress fills with gold, and with no difficulty to show (no native language yet) unreached levels are plain grey. In the dark theme Difficult is a saturated crimson, since dark red disappears on a dark panel. The difficulty breakdown moved to the name's tooltip; the sheet's legend shows the three shades.

## Character sheet

- **One look for every progression** (2026-12-05): spells, languages and orthographies use the same rung ladder as magic and skills. Gold marks what's reached; pale purple is normal effort; red, with a ×, is more effort.
- **Levels take four ticks** (2026-12-05): spells, languages and orthographies move up a level in 4 ticks (−/+), like attained magic, with the progress shown as a gold bar filling the next rung. Shift-click moves a whole level; clicking a rung sets that level with no progress. Stored as the whole level plus `prog: {spell|lang|script: {id: ticks}}` on the character.
- **Layout** (2026-12-05): no "next ×" beside the + buttons (the rungs show it); the level between − and + has a fixed width so the buttons never move; names and their difficulty tag stay on one line.
- **Rank** (2026-12-05): on the sheet, a school's or skill's attained level and a spell's known level are called **rank** ("rank C 2/4").
- **Less text on the sheet** (2026-12-05): no line under a school, spell, language or orthography (an orthography shows only "reads X here" when capped); a skill keeps only its latents; the rungs carry the rest. No "big number = current value" note under the latents.
- **Identity** (2026-12-05): a species' size shows under the Species menu and its lifespan under the Age menu, on the generator and the sheet. "Rank" and its tier are gold everywhere. The orthography tooltip lists only the difficulty and any Linguistics or aptitude cut.
- **Native** (2026-12-05) is set by clicking a language's Native box; clicking a lower box of a native language makes it a learned language at that level. The first language added is native. There are no "mark native" or "not native" links.
- **Names link to the Library** (2026-12-05): on the sheet, a spell, language or orthography name opens its library page.
- **Collapsible** (2026-12-05): the Magic, Skills and Languages panels, each school's spells, each skill group, and each language's orthographies fold; folds are remembered.
- **No roster information on library pages** (2026-12-05): spell, skill, lineage, language and orthography pages no longer list who knows them, and library lists no longer show "known by" counts.

## Rules page

- **What Marches Together** (2026-12-05): a diagram at the bottom of Rules shows how closely each pair of schools and skills rise and fall together, measured across 4,000 random people (fixed seed, so it changes only when rules, schools or skills change). It is a heatmap ordered so similar items sit side by side, with outlined blocks for groups whose average correlation is above 0.5, a list of those groups, and the ten school–skill pairs that march most closely. Hover a cell for the pair and its strength.

## Linguistics

- **Linguistics makes learning languages and orthographies easier** (changed 2026-12-05): the cut grows with each attained tier, from −4% at F attained to −44% at SSS attained, each tier adding a little more than the last: F 4%, D 8.4%, C 13.3%, B 18.6%, A 24.3%, S 30.4%, SS 37%, SSS 44% (partial tiers fall between). Applied to the final language or orthography difficulty and shown in the tooltip. Aptitude from raw latents applies to orthographies only, for now.

## Naming

- **Characters, not Roster** (2026-12-06): the tab of saved characters is called Characters ("Save character" in the generator, "← Characters" on a sheet). The library file still stores them as `roster`.

## Repo and hosting

- **Repo** (2026-12-03): https://github.com/shlupox/KLitRPG. Layout: `index.html` (the app), `magic-library.json` (world data), `docs/` (The System, this log), `README.md`. Old one-off exports (`latent-roster-*.json`) and editor/OS clutter are gitignored.
- **Hosting:** GitHub Pages serves `index.html` from `main`, root, at https://shlupox.github.io/KLitRPG/. The repo is public (decided 2026-12-03); only the owner can push.
- **Saving to the repo** (2026-12-04): each device connects once with a fine-grained GitHub token (KLitRPG only, Contents read/write plus the Metadata read-only GitHub requires, with an expiry). The token is kept only in that browser's storage, never in the library, exports or repo, so visitors can't write. Changes are committed to `magic-library.json` about 4 seconds after editing stops, as "shlupox" with the GitHub noreply address. Connecting replaces the browser's library with the repo's. If the repo changed on another device while this one has unsaved edits, the page asks which version to keep. Connecting GitHub unlinks any local library file so there is one source of truth.
- Without a token, the hosted page loads `magic-library.json` on a device's first visit and edits stay on that device.
- **For Claude:** the repo is the source of truth. Run `git pull` before reading or editing `magic-library.json`; after editing it, commit and push, and the user clicks **Load from repo**.

## Document cleanup

- Removed the stray table fragment from a previous draft and the "firmage around tier B" sentence from The System (2026-12-03). The settlement-stones paragraph still needs to say what activates the stones.

## Library layout (2026-12-06)

- **Lineages:** the side list is gone. + New lineage sits at the top right of the gain/decay map, and the lineage page runs full width below it.
- **Spells chart:** shaped like a radial "spells by school and level" chart.
  - Schools are pie wedges; tiers are rings, F innermost to SSS outermost.
  - A spell is a dot at its base tier. Each higher tier it is described at gets a square in the same lane, joined to the base by a line, so a spell that levels up reads as a spoke.
  - Hovering shows the spell's name only; clicking opens its page below. + New spell is at the top right.
- **Placeholder and delete:** a button adds placeholder spells, and "Delete all spells" clears them. The library was seeded with 67 placeholder spells to show the chart.
- **Proposed:** the spell list's filters (search, school, college, base tier) were dropped with the list; "Find a spell" replaces search. They can come back as chart highlighting if wanted.
- **Spell chart, round two (2026-12-06):**
  - Marks are one fixed size however many spells there are. A school's wedge is as wide as its spells need.
  - The chart stays about 1000px wide at most (2026-12-06): the centre widens only up to a cap, and past that crowded marks may overlap (the owner prefers some overlap to a chart that's too wide).
  - Selecting a spell doesn't scroll the page, the same as the other charts (2026-12-06).
  - Colleges are sub-slices of their school's wedge, named in a band outside the rings, with spells in no college last.
  - Clicking an open spell, skill, language, orthography or lineage again closes it. On the spell chart, clicking the background also closes it.
  - Placeholder spells now come with placeholder colleges (0–3 per school). "Delete all spells" also removes placeholder colleges; your own are kept. The library's existing placeholder spells were sorted into such colleges.
  - Round three (2026-12-06): circles and lines only, no squares; no legend under the chart; no spell count beside a school; no tier letters. Tiers read by shade instead: each ring is deeper than the one inside it, with F light but visibly coloured. Marks are a little smaller.
  - Spells in no college get no band outside the rings (2026-12-06), so that slice ends the same way as a school with no colleges at all.
- **One school on its own (2026-12-06):** clicking a school (its name or anywhere in its slice) opens a linear chart of just that school.
  - Tiers run left to right as columns, F to SSS, shaded deeper as they rise like the rings; the tier letters label the columns.
  - One row per spell, named on the left, grouped by college (spells in no college last). A spell is a circle at each tier it is described at, joined by a line.
  - Clicking a spell opens its page below, as on the circle; clicking it again closes it.
  - "← All schools" returns to the circle, and a menu switches to another school.
- **Library → Schools (2026-12-06):** the school editor moved out of Rules into its own Library tab, between Skills and Spells.
  - Rules keeps the system's name, how latents combine, tier thresholds and Notes (and "Restore Adjuration defaults").
  - The tab shows a card per school (name, description, latent weights) with + School at the top right.
  - Each card lists the school's colleges: rename in place, × to delete (its spells stay in the school, in no college), + College to add one.
  - Colleges have an optional description (2026-12-06), written under the college's name on its school's card. It shows in the spell chart's college-band tooltip and on the page of each spell in the college.

## World map (proposed, not live)

- **Decided by the owner (2026-12-06):** the hex grid sits on the globe (geodesic hexes over the 2:1 equirectangular maps, about equal-area cells, 12 pentagons), and map images are kept in the repo. The owner later said only the land-mass map needs to stay on the site; other layers are read once into per-cell values.
- **The map and planet work now belongs to another session** (2026-12-06), not this one.
- **An untested first draft exists, but was removed:** a World tab, in commit `aa948bd` on branch `main-dzk0we`, never merged to `main`. It was removed from that branch in the commit after it. To reuse it, run `git show aa948bd -- index.html`, or cherry-pick the commit and drop the stray-file deletions. It contains:
  - a geodesic grid builder, `buildGrid(f)`, with 10f²+2 cells and a slider from f = 3 to 64;
  - image layers read as categories (detected colour palette, named, merge by shared name, ignore) or numbers (colour stops with values, no-data colours);
  - 13 samples per cell, with values stored compactly in `lib.world.data`;
  - images shrunk to at most 4096×2048 PNG and committed to `maps/`;
  - places stored by latitude and longitude;
  - hover inspection, zoom, and a background-layer choice.

## Working with several sessions

- **Branches and merging (2026-12-06):** each session works on its own branch and merges to `main` right away only once work is finished and tested. Drafts stay on the branch. Fetch and merge `main` first. The full rule is in `CLAUDE.md`. It refines the 2026-12-04 "merge right away" instruction after an untested draft nearly shipped alongside another session's work.

## World map and History (2026-12-06)

This section is the map and planet session's (the "other session" named above). It supersedes the proposed World tab draft: the Map tab will be built fresh, reusing ideas from it where they fit.

The world is the planet from a World Orogen export (seed 69, the moment at 1960 Myr since 2026-12-06, before that 890 Myr; Earth-sized, 6,371 km radius). The plan is a **Map** tab, first in the Library (then Lineages, Languages, Orthographies…), and a whole-world history simulation run on it.

Decided:
- **The Historical Linguistics generator is now called the History generator.** It will simulate peoples, settlements, trade, languages and orthographies on the map's geography instead of an abstract plane. Rerunning it (replacing every language and orthography) is expected.
- **Hex grid:** a geodesic grid (12 pentagons, two centred on the poles, every other cell a hexagon, all of about equal area), so distances stay true. Its size is configurable until the owner settles on one using `tools/grid-lab.html`.
- **Grid size: 324,002 cells** (frequency 180; hexes about 26 mi / 43 km across, ~1.3 days to cross on foot). Chosen by the owner in the grid lab (2026-12-06).
- **Uniform grid, space-saving data** (decided by the owner, 2026-12-06): keep the grid uniform for the History generator and pathing, and save space in the data instead: open sea stored at a coarser level (frequency 45 or 90, whose cells are ancestors of the 180 cells), land and coasts at full detail. Finer detail later (frequency 360, 720) only in hexes that need it, addressed through the same hierarchy.
- **Two views, toggled:** a flat 2:1 map and a globe. The globe shows every cell. On the flat map every cell still works, but the badly stretched ones near the poles are faded (shown on hover). The grid's visibility is a toggle.
- **Time scale is a History generator setting**, so different spans can be compared. Expected span: about 20,000 years.
- **The present is the Bronze Age**, but Iron Age materials are shown on the map, because populations will use them.
- **Primordial has no homeland.**
- **Travel speeds default to human standards**, in miles and km, **miles first**.
- **Data:** use as much of the Orogen data as possible, as toggleable layers, smoothed to fit the hexes. Whatever gives the smallest footprint and fastest load (raw values per cell rather than stored images, if that works).
- **A separate world file** holds the map's data, places and simulation results (not `magic-library.json`).
- **Places added by hand survive History runs.** A run can start from scratch or with species origins placed beforehand.

**The Map tab (built 2026-12-06):**
- `world/cells-f180.bin` (2.5 MB) holds every layer for every cell, built from the Orogen export by `tools/build-world.swift`: terrain, climate, sea, food and people, and 49 resources (metals, fuel, Stone, Bronze and Iron Age reach, gems, building stone), plus rivers traced on the hexes. 113,835 land hexes. The app builds the grid itself (same cell numbering as the builder) in a background worker.
- `world/world.json` holds the places added by hand: `{format: "klitrpg-world", version: 1, places: [{id, name, type, cell, notes, links: [{kind: lineage|species|language|script, id}], manual: true}]}`. With GitHub connected it is saved to the repo like the library (its own file, its own commits); otherwise it stays in the browser. Simulation results will go in this file too, kept apart from `manual` places.
- Both views are drawn with WebGL2. Layers colour the hexes over the satellite view; units are imperial first with metric in brackets.
- Clicking a hex opens its page below the map (terrain, climate, food, resources graded ●○○ to ●●●, places). Links: `#map/<cell>` opens the map at a hex; places linked to a lineage, species, language or orthography show as "On the map" on that page.

**Routes (built 2026-12-06):** the Map's Route tool joins two or more stops (click hexes, or "Route from here" on a hex page) and gives distance and time three ways:
- **On foot** (default 20 mi a day) and **Mounted** (default 35 mi a day): the quickest way over land, paces editable. A day is about 8 hours on the move. Each hex slows travel by its terrain: relief (hills, mountains), altitude above 2,500 m, ice sheet, snow, forest (the wood layer), jungle (Köppen Af/Am), and waterless desert (harder on horses). Crossing a river or great river (not following it) adds 0.15 or 0.5 day. Sea and lakes can't be crossed; sea travel is to come with the History generator. Paths move to the 6 neighbours or the 6 cells beyond them, so they run within a few percent of straight.
- **As the crow flies:** the great-circle distance, with the time it would take on open ground.
These terrain costs are the starting point for the History generator's movement and trade.

**Settlements (first version, built 2026-12-06; the numbers are starting points for the owner to judge):** the Map's Settlements tool runs a Bronze Age settlement model. It is the engine the History generator will drive: its species origins will replace the farming hearths chosen here, and per-species settings will change the rates.
- **Food:** each land hex feeds a tenth of the Orogen's pre-industrial density, plus fishing on coasts (more where cold water wells up). Foragers live everywhere thinly.
- **Spread:** farming (herding where crops fail) spreads from a few hearths (default 5, the best farmland near rivers, one per large landmass first) at about 1.5 km a year, slowed by terrain, and crosses the sea by boat (2026-12-06, owner's request: a technology limit on open water, to be tweaked until it works). Settings: years since farming began (default 6,000), number of hearths, open sea boats can cross (default 120 mi; coasts can be followed any distance), seed.
- **Growth:** population grows toward what the land feeds (logistic, 0.3% a year), so old farmland is full and the frontier thin.
- **Towns, cities and villages:** where many people live within two hexes, more where a river, coast or ore is at hand; at least 3 hexes apart, cities (10,000+) at least 8 apart. **The cutoff slides with remoteness** (owner's idea, 2026-12-06): next to other settlements a place needs about 2,000 people to be marked, falling to 100 at 12 hexes (about 500 km) from the nearest, so remote frontier farms, fishing hamlets and island colonies show as villages while dense heartlands don't fill with them. Your own City, Town and Village places join the run as fixed settlements. The default run gives about 190 million people, 220 cities, 1,900 towns and 440 villages.
- **Trade:** routes join neighbouring settlements over land or by boat within the open-sea reach (40 mi a day by boat, half a day to board or land). **Roads** (owner's request, 2026-12-06): routes are laid twice; those of the first pass become roads (track ×1.15 speed, trade route ×1.35, major trade route ×1.6), and the second pass prefers them. The route tool uses the latest run's roads, and can cross water by boat (its own reach setting). Each settlement lacking copper, tin, salt, timber, tool stone, gold, silver or gems gets it from the nearest source along the network; the flow ranks routes as track, trade route or major trade route, and trade hubs grow.
- **Saving:** results are saved in `world/world.json` under `sim` (hearths, settlements, routes with compact paths); per-hex population is recomputed from them. Simulated settlements are not places: "Keep as a place" turns one into a place you can name, which every later run keeps.

**Map cleanup (owner, 2026-12-06):** the raw data layers (the Orogen's terrain, climate, food and resource layers) are for the simulations, not for users: the Map no longer lists them (add `?raw` to the address to see them, for working on the data). **Later:** simplified views that show many resources at once, colour-coded, and a simple weather and climate glimpse.

**History generator on the map: peoples (step 1, built 2026-12-06; the numbers are starting points for the owner to judge).** The Map's History tool. Decided by the owner (2026-12-06):
- **Origins are set per lineage.** Each lineage's origin can be placed on the map (Place / Move, × to let the run choose); unplaced ones are chosen by the run (good forager land on a large landmass, far from the others). **Primordial has no homeland.** Placed origins are also the Settlements run's farming hearths, before any it chooses.
- **Each sub-species branches off from its lineage's origin and land**: the lineage's namesake species (Human for the Human lineage) starts at the origin; at the species split (default 16,000 years ago) the lineage's land divides among its species, each other species taking the part nearest a seed far from the origin.
- **Aggression can kill a people (and later its language), and the run says so**: "die out" events, in red, name who took their last land.
- **Characters were dummy data.** They were replaced by seven generated characters (one per lineage plus an Orc and a Goblin) as touch points for the simulation; each has a `home` hex in its species' land, shown on the sheet with a link to the map.
- **Living languages: geography decides, aiming at a target number set as a setting** (step 2, to come).

How it works: every species is a people. Peoples spread as foragers (an open frontier moves about a hex every 50 years, slowed by hard land), grow toward what the land feeds, and cross the sea from crowded coasts as far as their boats reach, which grows from 15 mi at the start to 300 mi by now (scaled by each people's seafaring). Farming begins (default 6,000 years ago) on each people's best farmland and spreads hex to hex to whoever lives there, raising what the land feeds. When peoples meet: those that tend to merge (the Historical Linguistics merge lists) and aren't aggressive mix, and a much bigger one slowly absorbs the other; otherwise the more aggressive and more numerous take land by force, and a far bigger people absorbs a thin one. Per-species settings: **temper** (Peaceful, Wary, Bold, Aggressive), **seafaring** (None, A little, Some, Great) and **hard land** (Soft … Very hardy: how well it lives in mountains, desert and ice). The timeline shows who held every hex every 500 years (slider and play); events list origins, splits, farming, sea crossings, first contact, large wars and absorptions, and peoples dying out; hex pages show who held the hex over time. Results are saved in `world/history.json` (pushed to the repo with GitHub connected); settings and origins in `world/world.json` under `history`.

**One map, and languages from the map (step 2, built 2026-12-06; the numbers are starting points for the owner to judge).** Decided by the owner (2026-12-06), after finding step 1's coloured territories confusing:
- **One map, no tool tabs.** Explore is what the map does by default. **Route** is a button in the map's side panel that turns routing on and off. The Explore / Route / Settlements / History tabs are gone.
- **Settlements are always shown** ("that's the point of the map"). The separate Settlements tool and its settings are gone: settlements now come out of every History run.
- **History is shown through settlements, not coloured borders.** Strict territories divided by species are not the intent: the world should mix peoples in some cosmopolitan places and stay rigid in others, even where the mix is only a tenuous sharing of land. Each settlement is coloured by its largest people, with a ring when other peoples live there too, and its page lists its peoples and languages by share. Step 1's territory colouring, timeline slider and per-hex history are removed (a time slider may come back later).
- **The History generator panel opens on top of the Map**, the way the Historical Linguistics generator used to open on the Languages tab (the **History generator** button). It holds origins, the peoples (temper, seafaring, hard land, tends to merge with), all the settings, the run, the report and the chronicle. **The Historical Linguistics generator is removed from the Languages tab** and folded into it; the Languages tab has a button that opens it.
- **Lineages is the first Library tab**, then Map.

How step 2 works:
- **Communities, not territories.** Every land hex holds up to four communities, each a people speaking a language. Each 100-year step: growth, pioneers into open land, drift between neighbouring hexes (strongest along rivers and coasts, so those become cosmopolitan), conflict, language shift and sea voyages.
- **Temper decides how peoples meet:** Peaceful and Wary peoples share land; Bold peoples fight a little; Aggressive peoples fight hard, send war bands across a crowded frontier, and impose their language where they hold a hex. **The default is Wary for every species**, so there are no wars unless the owner sets some peoples Bold or Aggressive.
- **Language shift:** a community heavily outnumbered by speakers of another language slowly takes it up (faster between peoples set to merge, or within one people), and leaves a substrate: the new language counts it as a contact.
- **Languages divide at each generation boundary by area:** separate landmasses always part, the rest is split around the farthest-apart points. The number of daughters aims at the **target number of living languages**; geography decides where. Contact comes from shared hexes, borders and speakers who shifted in.
- **Languages die** when, at a generation boundary, they are the main language of fewer than three hexes or of under 40% of the hexes they started with, or when no one speaks them. Their last speakers join the language around them (a substrate). The report and chronicle say so, and why: "conquered by the …" or "its speakers shift to …". Peoples can die out too.
- **Farming starts at one hearth per lineage** (its peoples' best farmland near its origin), and the sea reach (15 mi at the start, 300 mi by now) is also what trade routes can cross.
- The tree that comes out is handed to the language engine for sounds, words, grammar and writing, as before. **A run replaces every language and orthography**, and every roster character gets the language of their home hex at Native.
- Results are saved in `world/history.json` (version 2: the present-day communities of each hex, the language tree and the events) and the settlements in `world/world.json` under `sim`.

**Map layout, round two (owner, 2026-12-06):**
- **The site uses the screen's width** (up to 1,760px, was 1,180px) on every page.
- The line under "Map" describing the planet is gone. The **History generator** button sits in line with the Flat map | Globe toggle, at the right.
- **Route is a window over the map** (top left), modelled on Google Maps directions: tabs for on foot, mounted and straight line with each one's total, lettered stops joined by a dotted line, a row to add the next stop, reverse and clear, the chosen way's time, distance and notes, and Pace folded away. It collapses to its title and total, and × closes it. When closed, a **Route** button opens it.
- **The sidebar** is a collapsible window of layer toggles over the map (top right), kept short because it covers the map: satellite, trade routes, rivers, places, hex grid, fade the poles. The zoom buttons moved to the bottom right.
- **The peoples' colours are listed in a bar under the map**, replacing the hint text. Only peoples who lead a settlement are listed, most settlements first.
- The Languages tab no longer has a History generator button.
- **Settlements form only where the peoples' run left people.** Before this, the settlement model's farming reached land no people had settled, and those places showed as white dots with no people.

**Hex popups (owner, 2026-12-06):** clicking a hex opens popups over the map instead of a page below it.
- **General Info** (left of the hex): who lives there (about how many people, each people's share and the languages they speak), then tabs. **Resources** opens first on every hex, with no key for the dots (hover a resource for poor, moderate or rich). The other tabs are **Food & People** (Sea on water), **Climate** and **Terrain**, condensed to what matters. It also has Route from here, Copy link and close.
- **Point of Interest** (right of the hex): appears only when the hex has a settlement or a place, and is empty for now, until POIs are designed. Until then, adding and editing places, a settlement's trade details and "Keep as a place" are not shown anywhere.
- Popups follow the hex as the map moves; × or Esc closes them, and they stay hidden while routing.
- Round two (2026-12-06): Resources is one plain list with no group headings. The popups stand well clear of the hex (about 90–140px, more when zoomed in) so the land around it stays visible.

**Writing from the map (owner, 2026-12-06):** in a map run, who writes and where writing came from is decided on the map; the orthography engine only gives each script its form.
- **Invented in the first cities:** the densest land farmed for at least 1,500 years, on a river or coast, with at least 25,000 people in the hex and its neighbours. Up to the set number of **independent inventions** (an upper limit, default 2). A large landmass without writing that farms waits for its own invention (its cities may be 40% smaller) before a second one lands far off on a written continent.
- **Spreads along trade between dense farmland** (a town of about 7,500 people around it), fastest along rivers and coasts, and by sea to dense coasts within the boats' reach. It fades where people thin out. Foragers and thin land stay unwritten.
- **Conquerors impose it:** an Aggressive people that takes a hex's language over brings its writing.
- **Another people that takes it up makes its own form** (refitted to its language, which may change type, sometimes twice); a quarter invent their own from the idea alone ("inspired"). An invented script's first form is an ideogram, and the next generation's form always writes words.
- **Languages inherit the scripts their speakers use** (any with at least 10% of a language's speakers, at most two).
- The chronicle records each invention, each people writing reaches, and each imposition.
- **The written share comes from geography:** the 70–95% target is not used in map runs. The middle-era peak remains a soft target, met only by redrawing type choices; with about 3,000 years of writing, a world may end with mostly logographies.
- **"Every type in modern use" is removed** (owner, 2026-12-06: they always turned it off). Which types exist now comes only from how scripts change as they pass between languages.
- The run saves each hex's script (`writing` in the map's history) for the map and settlement popups later.

**History generator settings (owner, 2026-12-06):**
- Every number the run uses is now a setting, laid out in columns like the spell crafter (no collapsible sections): Time and place (with the origins), Population, Movement, Towns and trade, Language shift, Languages (with the per-family table), Writing: invention, Writing: spread, Orthography forms. Each has a tooltip. Communities a hex can hold (default 4, up to 12) is a setting too, saved with each run (owner: breaking saved histories is fine while iterating). Only the 100-year step is fixed, because every rate is per century.
- Peoples moved to **Anthropology → Culture** (temper, seafaring, hard land, tends to merge with). Anthropology's main tab, the gain/decay map, is now **Species**.
- **Every run picks a new seed** unless **Fix seed** is ticked, and **deletes all characters** by default (a box to keep them).
- A **progress bar** over the top of the map shows the stage and percent while it runs.
- The last run's summary and the chronicle are no longer shown.

**Development plan (owner, 2026-12-06):**
- **Library tabs, renamed and combined (done 2026-12-06):** Anthropology (was Lineages), Map, Linguistics (Languages and Orthographies as tabs), Magic (opens on Spells, with a Schools tab), Skills (last).
1. Each hex's languages and orthographies in its popup (done 2026-12-06): under who lives there, "Written in" lists the orthographies of the languages spoken (with their type), or "No writing here". Each name opens its Library page.
2. Map views for languages and orthographies (done 2026-12-06): Languages and Orthographies toggles in the sidebar, usable together (owner, round two). Languages lightly colours each hex by its largest community's language. Orthographies draws a dotted border, in each orthography's colour, around the area where it is written (the main language's orthography, where writing reached). Languages of one family share a hue. The bar under the map lists the most widespread of each (20 languages, 30 orthographies), in place of the peoples. Orthographies appears only once a run has saved where writing is.
   - **Mixing (owner, 2026-12-06):** languages and writing now overlap, as they do in real places.
     - A minority switches language slowly: only when its language is under 25% of the hex, by about 7% of its people a century (15% when conquered), half that in towns. Until then it speaks both.
     - Everyone in a hex shares what the land feeds, set by the people best suited to it, so minorities aren't starved out.
     - Market towns (1,500+ people in a hex) draw people from neighbouring languages, and from other towns up to about 1,500 km away along trade, who keep their own language and script.
     - Each community writes its own script, carried with it when it moves. A written place's newcomers slowly take up writing; the conquered often keep their own script beside the conquerors' for a while.
     - In the test run, people living in hexes with two languages of 10% or more went from 3.5% to 9.7%; hexes with two scripts doubled.
     - The map: the Languages fill blends a hex's languages by share, and when zoomed in a second language of 15% or more is a dot, a second script a dotted ring. Popups list each orthography's share, and the unwritten share.
3. Species rules move to each species on the Anthropology page (temper, seafaring, hard land, merging), with new ones for monsters: the largest society it can form (e.g. Sektin colonies of at most 1,000, never a nation), a fixed temper that culture can't change, being easy to dominate by larger numbers, and raiding the countryside rather than threatening cities.
4. Cultures (proposed; the owner will propose value categories and how they change): the goal is mixed societies, diverse peoples under one cultural banner, so that peoples of one species can fight each other when their cultures differ and both are aggressive. Cultures form where peoples meet and hold values (temper and the like) in place of the species' fixed setting; values drift over time and with events, within the bounds the species allows. Dials for how often cultures form and how fast values change.

- **New map (2026-12-06):** the owner supplied a new export, `KLitWorld.zip` (the same seed 69 world at 1960 Myr), as the map's base. `world/cells-f180.bin` was rebuilt from it with `tools/build-world.swift` (123,856 land hexes; 24,929 river hexes). **The satellite is kept at the full 8192 × 4096** so the map stays as crisp as the export allows when zoomed in (about 5 km a pixel): the app shows the 4096 copy at once and swaps in the 8192 one (`maps/satellite-8192.jpg`, about 8 MB) once it has loaded, if the graphics card takes a texture that size. The map files' URLs carry a version (`MAP_VER`) so browsers don't keep a cached copy of the old map. Histories made on the old map are ignored (the land count differs); the History generator has to be run again, which replaces the languages and orthographies.

- **History generator rebuild (2026-12-06):** the owner switched the History generator off to rebuild it methodically, one strong layer at a time, in this order: 1. Culture, 2. Migration, 3. Trade and resources, 4. Conquest and wars, 5. Languages and orthographies, 6. Magic and spell discovery. Its code stays in `index.html` behind `HISTORY_ON = false`: the map shows no History generator button, simulated peoples, towns, trade routes or language views. The plan above (species rules, cultures) is replaced by this order.
- **Culture system (2026-12-06), step 1:** culture is set aside from the map and built first, as a culture generator on Anthropology → Culture (replacing the per-species table). Decided by the owner:
  - A culture holds its values on **circular continuums, like a clock**: each value's attributes share the face in equal slices, and the last wraps round to the first. Near a border between two attributes a belief is weakly held; centred in its slice it is entrenched. Over time the values tick one way or the other, changing how the culture behaves.
  - The values: **Resources** (how resources are shared): Socialist ↔ Individualist. **Reciprocity** (gift-giving, trade, favours, obligation): Emotional ↔ Stoic. **Organization** (how it creates structure): Open Egalitarian ↔ Banishment Egalitarian ↔ Strict Hierarchical ↔ Dynamic Hierarchical. **Behavior** (what it values in its people): Boldness ↔ Intimacy ↔ Humility ↔ Exhibitionism. **Outlook** (where it seeks glory): Inward ↔ Outward. **Identity**: Trade ↔ Military ↔ Population.
  - **Superstitions:** what the culture loves (inspires greatness), likes (creates happiness), dislikes (avoids) and hates (cannot stand).
  - Cultures are randomly generated like characters on the main page (roll, locks), and the values will later drive variables in the simulation.
  - Built (my choices, open to change): each value has a drift of up to 6° a century, either way, which wanders a little each century; "+100 years" and "+1,000 years" let time pass. Entrenchment is shown as a percentage (100% in the middle of a slice, 0% at a border). Superstitions are drawn from a list of about 100 things (animals, colours, numbers, omens, customs), four different ones per culture. Saved cultures are kept in the library (`cultures` in `magic-library.json`).
  - **Round two (2026-12-06), owner's requests:** a seventh value, **Outsiders** (how the culture approaches foreigners): Curious ↔ Xenophobic. A **Play** button lets time run at a century every half second. **Superstitions may change every 500 years.**
  - **Drift, reworked** (the first version kept spinning once a value lost entrenchment, because its drift never faded). Built (my choices, all tunable on the page under "How time moves a culture"): each century a value's drift gets a random kick (up to 2° a century) and fades by 5%, so values wander back and forth; entrenchment slows a value (a centred belief moves at half its drift); a settling pull of up to 0.6° a century draws a value toward the middle of its slice, zero at the middle and at the border, so a border is a tipping point and a value that crosses entrenches in its new belief. With these defaults a value changes belief about 1.5–3 times in 20,000 years and averages about 62% entrenched. Each superstition has a 30% chance of changing every 500 years. Locked values and superstitions hold still while time runs.
  - **Six clocks (2026-12-06, owner's decision), replacing the seven values above.** The owner asked to combine the seven values with seven more (Mobility, Change, Knowledge, Legitimacy, Conflict, Land, Faith) into fewer that cover culture simply and lend themselves to mechanics. Each clock has four beliefs; neighbours are natural shifts and opposite slices are opposites:
    - **Wealth** (how wealth is made, held and shared): Communal → Gift → Market → Tribute. Trade, how hard the land is worked, inequality. (Resources, Reciprocity, Land.)
    - **Authority** (who leads, and why people accept it): Council → Exile → Lineage → Contest. How large a society grows before it splits, stability, succession. (Organization, Legitimacy; the owner's four organization types in their order.)
    - **Pursuit** (what the culture strives for): Hearth → Commerce → Wandering → Conquest. Population growth, trade, migration, starting wars. (Identity, Outlook, Mobility.)
    - **Strangers** (what it does with the foreigners it meets): Absorb → Bargain → Shun → Dominate. Mixing and assimilation, language contact, treaties, isolation, subjugation. (Outsiders, Conflict.)
    - **Truth** (how it knows the world): Tradition → Faith → Inquiry → Mystery. How fast the culture changes; writing (Faith keeps liturgical scripts alive) and magic (Mystery discovers spells but hides them).
    - **Virtue** (what it admires in a person): Boldness → Intimacy → Humility → Display. Raiding and quarrels, loyalty under conquest, monuments; colours characters.
    - Every belief carries a tooltip saying what it will do in the History generator, and the card shows the current belief's effect.
    - Proposed, not built: culture distance (the sum of the angles between two cultures) to decide merging, assimilation and war; entrenchment as resistance to influence from neighbours and conquerors; superstitions as modifiers on resources and places.
  - **Clock faces (owner's design):** a plain circle on the page colour, its slices separated by thin purple lines. Only the slice the hand is in lights up, more opaque the more entrenched the belief (10% at a border to 80% at the middle). Slice colours run from purple to red, clockwise. Labels always stay legible (an outline in the page colour behind them); only the hand may cover one.
  - **Drift, simplified (owner's rule):** two settings only. **Drift amount**: each century a value moves a random amount, up to this, in a random direction. **Dampen**: entrenchment slows the move by this factor (a belief at the middle of its slice moves at 1 − dampen of it). Defaults **12° and 0.25** (owner's choice, 2026-12-06, after trying them; it replaced my 10° and 0.8, which left most values unchanged for 20,000 years): a four-slice value changes belief about 10 times in 20,000 years (the middle 80% of runs 3–19), first after about 2,800 years, and averages about 54% entrenched; a culture changes some belief every 300–350 years. The per-value drift and its arrow are gone. The superstition change chance (30% each per 500 years) stays.
- **Culture dials are built by the owner (2026-12-07).** The six clocks are removed; dials will be rebuilt one by one as the simulation is tuned. The drift mechanic (drift amount and dampen) is kept for everything from now on. Superstitions stay.
  - **Dial builder** (Anthropology → Culture → + New dial, or ✎ on a dial): a name, the question it answers, and **2–8 features**, each linked to a **simulation parameter** from a dropdown, with a **multiplier**. Saved in the library as `cultureDials`.
  - **How a feature drives a parameter** (my rule): the multiplier applies in full when the culture is entrenched at the middle of that feature's slice, and not at all at its border: 1 + (multiplier − 1) × entrenchment. Dials linked to the same parameter multiply together. The page shows each dial's current effect and the culture's combined effect on every parameter.
  - **Only two parameters drive the simulation for now** (owner's rule, to start slow): **population growth** and **outward expansion**. Nothing else (temper, merging, trade, writing…) does. The list of parameters grows as the History generator is rebuilt.
- **The dials are one system for every culture (2026-12-07, owner):** we aren't making specific cultures; we're making a system that creates cultures and lets them evolve. Every culture has the same dials; only the settings (where each hand sits) differ per culture. Anthropology → Culture is now **Culture system**: the shared dials (with the builder), how time moves every culture, and a throwaway **sample culture** to try them on. Naming and saving cultures is gone (old saved cultures stay in the library file, unused).
- **History generator, step 1 (2026-12-07, owner's rules):** the **History generator** button is back above the map, with only these settings: **Timeline** (20,000 years), **Water crossing** (100 miles; static, it doesn't evolve), **Hearths** (per origin species, set on the map), **Minimum divergence population** (100), and **Force divergence** (per sub-species, from a year; off by default). The old generator's code stays behind `HISTORY_ON = false`.
  - **Rules (owner):** if no hearth is set, the run picks one for each origin species from its habitat preferences. Each species' birth rolls a new culture. A sub-species can split off in any hex holding at least the minimum divergence population of its origin species, a hex matching its preferences first. Without a forced year it waits for a matching hex; with one, from that year it takes the best hex holding enough of its origin species, matching or not.
  - **Built (my choices, all open to change):**
    - An **origin species** is a lineage's namesake species, or a lineage with no sub-species.
    - Each origin species starts as a **band of 50** at its hearth (below the 100 needed to split, so nothing splits in year 0).
    - A picked hearth is the hex that feeds that species best, on a landmass of at least 2,000 hexes and at least 2,500 km from other hearths. It is saved, so the next run starts there too; **Auto** clears it.
    - A **matching hex** matches every habitat preference the sub-species has (its own or inherited). A sub-species with no preferences finds every hex matching, so it splits as soon as its origin species reaches 100 in a hex. The splitting group is **half** that hex's origin species.
    - **Food:** each hex feeds 0.02 foragers per km² for each farmer per km² on the map's People layer (at least 0.01 per km²), plus up to 0.3 per km² on coasts where the sea wells up. A species' habitat multipliers scale that for it.
    - **Growth** (×the culture's growth multiplier): logistic, at most about 1% a year when land is empty, slowing as everyone in the hex together nears what it feeds that species.
    - **Expansion** (×the culture's expansion multiplier): once a hex holds 30% of what it feeds a species (divided by the multiplier), 40% of that species there (times the multiplier, at most 80%) leaves as one band. It goes to a neighbouring hex with room, or to land across water within the crossing distance (chosen half as readily).
    - 50-year steps; cultures drift each century; sub-species are checked each century.
  - **Every number is a setting (2026-12-07, owner):** whenever I make a decision for the generator, its numbers are exposed in the History generator panel, grouped by section, so the workings stay transparent. Sections: **Time and the world** (timeline, step, snapshots, water crossing, seed with "new seed each run"), **Food** (foragers per farmer, least food, coast bonus), **Population growth** (growth rate), **Outward expansion** (settler pressure threshold, settler share, share cap, room a band needs, smallest band, water crossing appeal), **Hearths** (origin start population, picked hearth's smallest landmass and distance from others), **Divergence** (minimum population, type, divide share, check interval), and **Culture** (the drift settings, read-only). The settings above replace the numbers in "Built" below where they differ.
    - **Owner's defaults:** settler pressure threshold **40%**, settler share **25%**, origin start population **50**.
    - **Divergence type (owner):** **Add**, the default, makes the new species from the people its origin species would have grown in that hex that turn; the origin species doesn't grow there that turn, so only a hex that is still growing can split. **Divide** moves a share of the origin species in the hex (50% by default) to the new species.
    - **No reach setting:** nothing caps how far the frontier moves except the step. A band moves one hex (about 26 miles) or one water crossing a turn, so a shorter step moves it faster.
    - The dial builder shows, beside each feature's Drives, the current baseline it multiplies (read-only). The "at full entrenchment" note under each dial is gone.
    - The Divergence section lists each sub-species' preferences, marks the inherited ones, and counts the land hexes that match them all. With the owner's library on 2026-12-07, **Teufel** (Temperate inherited from Human, with Hot, Low and Mountainous), **Darug** (Cold inherited from Dwarf, with Temperate) and **Sektin** (Mountainous inherited from Dwarf, with Tropical, Hot and Low) match no hex, so they split off only if forced.
  - **Round three (2026-12-07, owner):**
    - **Settlers always choose the most appealing hex** they can reach, and distance lowers appeal. Appeal = the hex's room for that species (what it feeds them, less who is there) × (1 − **hex appeal falloff**)^(hexes away − 1). The falloff defaults to 25% per hex (my number), and it replaces "water crossing appeal" and the random pick. A neighbouring hex loses nothing. Land across water counts every sea hex crossed, so shorter crossings win. At 100% nobody crosses water.
    - **Hearth start:** each origin species has a start year (default 0) in the Hearths table.
    - **Growth no longer depends on the step length:** each step a species grows by people × (e^(rate × culture multiplier × step ÷ 100) − 1) × (1 − everyone in the hex ÷ what the hex feeds it). At rate 1, a species in empty land multiplies by e (2.72) a century, about 1% a year.
    - **Divergence (owner's rule, confirmed):** before its forced year a sub-species splits only into a hex matching all its preferences. From the forced year it splits at the best hex holding the minimum of its origin species: the most preferences matched, then the most food for it, then the most origin people, even if it matches none. Without a forced year it waits for a full match.
    - Not yet, by the owner's choice: competition between species beyond sharing a hex's food, and decline (famine, disease, bad years).
  - **Drivers (2026-12-07, owner):** the owner sets which generator settings each driver changes. **Anthropology → Culture → Drivers** lists the drivers a dial feature can pick under Drives. Each driver has a name and links to generator settings, each **multiplied (×) or divided (÷)** by the culture's multiplier; click to switch. The owner can add, rename and delete drivers. They live in the library as `simDrivers`.
    - A species' multiplier for a driver is the product over its dials of 1 + (feature multiplier − 1) × entrenchment, as before. Every linked setting is changed by it for that species only, recalculated each century as its culture drifts.
    - **Linkable settings** (my choice): those that can differ between species. These are foragers per farmer, least food, coast bonus, growth rate, settler pressure threshold, settler share, share cap, room a band needs, smallest band, hex appeal falloff, minimum divergence population, and divide share. A sub-species' split uses its origin species' minimum and share. Not linkable: the run's frame (timeline, step, snapshots, seed, check interval), the hearth picks (made before any culture exists), and the static water crossing. Percent settings stop at 100%.
    - The defaults reproduce the earlier fixed rule: Population growth × growth rate; Outward expansion ÷ threshold and × share.
    - The generator panel marks each setting with the drivers that change it, and the run's summary has a column per driver.
  - **Drivers folded into the dials (2026-12-08, owner): a multiplier per setting, built in the dial builder.** A single multiplier per driver couldn't express what the owner wants, and drivers will be unique to each dial anyway. Supersedes the shared drivers above.
    - A dial lists the History generator settings it **drives** (`vars`), picked in the dial builder (same linkable settings as before). Each feature sets **its own multiplier for each** (`mults`, blank = ×1; below 1 shrinks the setting, so there is no separate divide).
    - A culture's multiplier for a setting is the product over its dials of 1 + (its feature's multiplier − 1) × entrenchment.
    - The builder is one table: features down, driven settings across (each with its current generator value), a multiplier in each cell. The Drivers section is gone. The generator panel marks each setting with the dials that drive it; the run's summary has a column per driven setting.
    - **Migration:** each feature's multiplier went to every setting its driver linked, inverted where the driver divided. The owner's Growth dial: Outward = threshold ×0.4, share ×2.5, distance preference ×2.5; Inward = growth, food yield and crowding ×1.75. At full entrenchment this matches the old effect exactly; part-way it differs slightly for the inverted ones (1 + (0.4 − 1) × r instead of 1 ÷ (1 + 1.5 r)). `lib.simDrivers` is dropped.
  - **Features can be reordered in the dial builder (2026-12-08, owner).** Each feature row has ↑ and ↓ buttons; the order is where the features sit on the dial, clockwise from 12 o'clock. A culture keeps its angle, so moving features changes which feature it reads.
  - **Food: foraging and farming (2026-12-07, owner):** "foragers per farmer" is gone. It scaled the map's farming potential, so land good for foraging but poor for farming never reached its potential. The Food section now has two sets of settings:
    - **Foraging**, from the map's climate: foraging per km² = **peak forage density** (0.3) × (growing season months ÷ 12) × moisture + **river bonus** (0.1) in hexes a river runs through. Moisture = aridity (rain ÷ evaporation) ÷ **moisture for full forage** (0.65), at most 1. On the 1960 map this gives a median of 0.17 per km², 0.4 at the richest, and about 35 million foragers if every hex were full. (My numbers; real foragers ran about 0.01–1 per km².)
    - **Farming**, from the map's People layer (farmers a km² could feed, from farmland, water, soil, growing season and staples) × **farm yield** (1).
    - ~~Farmed share of land and farming from year~~ (replaced the same day, owner): **no farmed share**. A species that farms gets farming in full, plus foraging on the hex's land that isn't farmland (the map's watered farmland share) so nothing is counted twice. A species that doesn't farm only forages.
    - **Species vs culture (2026-12-07, owner's rule):** a species brings only its **habitat preferences** and its **hearth**. Everything beyond that belongs to **culture**: the dials, the drivers and the settings they change, and discoveries such as farming. For now each species' birth rolls one culture and its people hold it, so they look the same, but they will be split: a species may hold several cultures, and a culture may span several species. The run keeps cultures as their own records (`CU`, `cuOf`). The summary shows a Species table (born, where, people, culture) and a Cultures table (born, from which culture, farming, driver multipliers).
    - **Farming is a discovery of cultures (owner; first built per species, corrected the same day):** a species farms once it **discovers farming** or the **forced year** comes. **Force farming from year** (10,000, my default) makes every species farm from that year.
    - Before the forced year, a culture discovers farming once its people live in a hex whose farming (the map's farmers per km² × farm yield) reaches the **farming discovery threshold**. The default, 75 farmers per km², is the richest 3% of land on the 1960 map (my number). It is checked each century and can be linked to drivers.
    - A culture rolled at a sub-species' birth keeps its parent culture's discoveries, so farming carries over (my choice).
    - With auto-picked hearths and the default threshold, origin species found farming within 100–700 years of their birth. Raise the threshold to make farming rarer (150 is about the richest 0.2%).
    - The Cultures table shows each culture's farming year and where it was discovered, forced or kept from its parent culture.
    - The **coast bonus** (0.15, doubled with upwelling) goes to everyone, and the **least food** (0.01) is the floor. The coast bonus sits under **Everywhere** in the Food section, beside least food (owner, 2026-12-07): it is fishing, and farming cultures get it too.
    - Every food setting except "farming from year" can be linked to drivers.
  - **Gathering, hunting and fishing (2026-12-07, owner), replacing peak forage density, the river bonus and the coast bonus.** "Farming" means crops and herds; fishing is its own set. Food per km² has four wild parts (defaults are mine):
    - **Gathering**, wild plants: peak gathering (0.2) × (growing season months ÷ 12) × moisture.
    - **Hunting**, land game: peak game (0.1) × √(growing season ÷ 12) × moisture. The square root lets short-season land such as tundra still feed herds.
    - Moisture = aridity ÷ moisture for full yield (0.65), at most 1, shared by gathering and hunting.
    - **Fishing**, by the water in or beside the hex: stream 0.05, river 0.1, great river 0.2 (the hex popup's classes), lake 0.15. **Sea fishing** (0.15) × (1 + upwelling, up to 1) × (1 − sea ice), from the richest sea hex alongside.
    - A foraging culture gets all of it. A farming culture gets farming in full, gathering and hunting on the land that isn't farmland (fields displace wild plants and game), and all the fishing. Least food is still the floor.
    - **Food yield (2026-12-07, owner):** ×1, under Everywhere. It multiplies all the food a hex gives a culture's people, whatever the source, the least food included. It can be linked to drivers; the owner plans to hook it to one.
    - On the 1960 map, wild food is a median of 0.18 per km², 0.4 at the 95th percentile and 0.84 at the richest. About 38 million foragers if every hex were full. All of these settings can be linked to drivers.
    - **Neighbour mixing (2026-12-07, owner), because one species was locking each hex:** the first people to reach a hex filled it, and full land never moved again. Now each step a share of every hex's people moves to its settled neighbours, room or not, and theirs move back. Default 2% a century (my number), under Settlement, at most half a hex per step. It can be linked to drivers. On seed 1234 at year 20,000, hexes where a second species is at least 10%: 3,890 with no mixing, 5,786 at 2%, 8,716 at 10%.
      - **A straight swap (2026-12-07, owner):** mixing never changes how many people live in a hex, only who. Each side of a pair of settled neighbours offers its people × the mix rate ÷ its settled neighbours; the pair swaps the smaller of the two offers, each side sending its own mix of species. (The first version moved people regardless of room, so a full hex could briefly go over and then shrink back, a small hidden decline.) With the swap, hexes where a second species is at least 10%: 5,347 at 2%, 7,985 at 10%.
    - **Crowding curve (2026-12-07, owner):** there was never a 90% rule. Growth is logistic: each step adds growth × people × (1 − (people ÷ room)^crowding curve). At 1 growth slows evenly as the hex fills. Below 1 it slows sooner, so hexes keep room longer; above 1 they fill fast and stop near the top. Default 1, under Growth, linkable to drivers.
    - **Run summary on its own page (2026-12-07, owner):** after a run the panel shows a **Run summary** button; the summary opens as its own page over the app (Close or Escape to leave; a place link closes it and centres the map).
    - **Place auto hearths (2026-12-07, owner):** a button beside the last hearth setting picks a hearth now for every origin species set to Auto, by the same rule the run uses, and keeps them, so they can be seen and moved before running. It doesn't change the seed. The **New seed each run** checkbox sits beside the seed number.
    - **Picked hearths are random among the best (2026-12-07, owner):** a picked hearth is chosen at random from the best 100 hexes for the species (food × its habitat preferences) that pass the landmass and distance rules (**Picked hearth: candidates**, 100, under Hearths; 1 always takes the best). Hearths the run or Place auto hearths picked are marked Auto: clicking Place auto hearths again re-picks them with fresh randomness, and a run keeps them. Setting a hearth on the map makes it the owner's, which neither touches.
    - **Ruling culture (2026-12-07, owner), because cultures were crowding each other out:** each species filled a shared hex toward its own limit, set partly by its culture's food yield, so a culture whose dial drifted low (seed 656456: elves and humans at growth ×1.00, gnomes ×1.3–1.5) shrank wherever it shared land. Now the culture with the most people in a hex **rules** it (a tie keeps the ruler), and everyone there lives by the ruler's settings:
      - **Food:** its food yield, and farming if it farms. Each species' limit is still the ruler's food × that species' habitat preference, so food still favours the species that prefers the land.
      - **Growth:** its growth rate and crowding curve.
      - **Mixing:** its rate, taken evenly from everyone in the hex (the straight swap).
      - **Settlers (owner):** its settler pressure (against what the hex feeds its people, on average), share and appeal falloff; the band is a cross-section of the hex. A band's room in an empty hex is judged under its own ruler's food.
      - Divergence still uses the origin species' own culture (minimum population, divide share).
      - The hex popup shows the ruler, the cultures there and the species there; the run summary shows how many hexes each culture rules at the end.
      - On seed 656456 with the owner's settings: elves 444M at the end (were 145M), humans 388M (were 2M). Gnomes are outnumbered from year 1,000 by the Hune who split off them, so the Hune culture rules every gnome hex and gnomes fade where the land suits Hune better.
    - **Farming spreads by contact (2026-12-07, owner):** besides discovering it on rich farmland, a culture gains farming worldwide as soon as any of its people live in a hex a farming culture rules. The summary says whom it learned from.
    - **Scout distance (2026-12-07, owner), the overland counterpart of Water crossing:** settlers saw only their six neighbours over land but up to the water crossing across the sea, so they raced along coasts (icy ones included) and crept inland a hex at a time, leaving rich land behind cold coastal mountains empty. Now a band also looks at every land hex within the scout distance, counted in hexes walked over land, with Hex appeal falloff for each hex past the first. Default 75 miles (3 hexes; my number), under Time and the world beside Water crossing; static, not linked to drivers. On the owner's settings it settled 120,913 hexes against 111,591 without it, 5,253M people against 4,498M. To keep runs fast, settlers skip any hex whose most possible room can't beat the best they've already found; the results are the same (a run took 37 s, against 38 s before scouting).
    - **Water crossing and Scout distance are culture settings (2026-12-08, owner).** Both moved from Time and the world to the top of Outward expansion, set by the hex's ruling culture and linkable to dials. Sea crossings are charted once, out to the widest crossing any dial could allow (the setting × each driving dial's largest multiplier); each band takes only land within its ruler's crossing. Land scouting is now worked out per band, ring by ring out to its ruler's Scout distance, instead of a list built before the run. Seed 950832 on the owner's settings with no dial driving them: 5,669M people at the end, as before, in 9.4 s.
    - **Distance preference and Good enough appeal (2026-12-08, owner), how a culture uses its reach.** Both under Outward expansion, set by the hex's ruling culture and linkable to drivers.
      - **Distance preference** (%, default 0) turns Hex appeal falloff around. A hex d hexes away is weighed by (1 − falloff)^((1 − p)(d − 1) + p(D − d)), where D is the edge of reach (the farthest hex any band can scout or cross to, in hexes). At 0 it is the old falloff, favouring near land; at 100 it counts from the edge, favouring the farthest; at 50 distance doesn't matter, only room.
      - **Good enough appeal** (× the band, default 0 = off): scouts search nearest first (neighbours, then land and sea crossings merged by distance) and stop at the first hex whose appeal (room after falloff and distance preference) reaches this many times the band; the band settles there. Off, they search all of reach for the best, as before.
      - Tested on seed 1234 over 5,000 years with the owner's settings: at the second snapshot (500 years), hex-species entries were 8,357 at 0, 38,456 at Distance preference 100, and 38,755 at 100 with Good enough appeal 3. Runs took 94 s, 139 s and 140 s; preferring far land can't skip near hexes early, so it runs slower.
      - **Reworked the same day (owner):** scouts no longer check every hex on the way. **Distance preference** is now where they start, as a share of reach: 0 at home, otherwise at a random hex that many hexes away, round(preference × the edge of reach) (the farthest hex short of it if none lies exactly that far), drawn from its own random stream. From there they search as from home: the start hex, its neighbours, then its own scouting and sea reach, nearest first, with falloff counted from the start; they never settle back into their own hex.
      - **Scout limit** (hexes, default 0 = none; ruling culture, linkable): the most hexes scouts look at before choosing; they take the best they found even if it isn't good enough. Good enough appeal stops them sooner only if they find such a hex first.
      - Same test (seed 1234, 5,000 years; the owner's test settings cross 750 miles of water, about 30 hexes): defaults gave exactly the earlier result (8,357 entries at 500 years, 96 s). Preference 100: 85,433 entries, 189 s. Preference 100 with Scout limit 20: 73,433, 132 s. Preference 50, limit 20, Good enough appeal 2: 39,590, 109 s. Runs with a preference stay slower mostly because far more land is settled, and every other step works on it.
    - **Speed (2026-12-08, owner: "not precious about realism", aiming under 10 s).** Profiled a full run on the owner's settings (20,000 years, 50-year steps, 123,378 land hexes, 750-mile water crossing): 94 s, of which settler search 69 s, neighbour mixing 13 s, growth 6.5 s. Changes:
      - **Settlers go only to unsettled land** (owner's rule). Scouts check the ring of unsettled hexes at the culture's Distance preference (now % of Scout distance; 0 = the neighbours), from a random place in the ring, and take the one with the most room for the band; if none there has room, one ring closer, down to the neighbours. Good enough appeal and Scout limit still stop them sooner. **Water** only when no unsettled land in reach over land has room, and then the nearest unsettled land across it that feeds them at all, however poor (my reading of "regardless of how good": land that feeds nothing would only starve them). Bands no longer move into settled hexes; only mixing carries people into settled land.
      - **Hex appeal falloff is removed**: every hex in a ring is the same distance away. The owner's "Outward expansion" driver divided it; that link now does nothing (its other links stay).
      - A crowded hex that finds nowhere to settle waits **500 years** before looking again (`HG_IDLE`; mine).
      - The crowding check reuses the food figure growth worked out this step instead of recomputing it.
      - **Blending interval** (Time and the world, years, default 200; mine): Neighbour mixing, Species normalization and Assimilation run once per interval at the rate for that span instead of every step. Static.
        - **Fixed the same day** (owner noticed the map flickering every 1,000 years at Step 100, Blending 400, snapshots every 1,000 years): snapshots alternated between just after a blend and 200 years after one, and at the owner's rates (mixing 50%, normalization 45% a century) each blend overshot and was capped (normalization 180% → 100%). Now the rates compound over the interval, 1 − (1 − rate)^(centuries) (45% a century over 400 years is 91%), and the interval is rounded to the nearest whole number of steps that divides the snapshot interval (400 becomes 500 on those settings), so every snapshot is taken just after a blend. Code only; the inputs keep their meaning. On seed 1234 with the owner's settings, hexes whose dominant species changed between consecutive late snapshots fell from 34–41% to 3–5%; the run took 8.8 s.
      - **Growth made stable** (2026-12-08, owner noticed Shelvets appearing, dying off and returning in one hex). The old update, people + g × people × (1 − crowding), overshoots when g is large: at the owner's Step 100 and culture growth rates g was 3.4–4 per step, so hexes swung between near-empty and overfull every century, and a species fed less than the hex's total could be pushed below zero (Goblins 35,046 → −27,658 in one step) and wiped out, then revived by mixing and normalization. Growth is now Beverton–Holt: people × (1 + g) ÷ (1 + g × crowding), with the same g and crowding term. An empty hex grows at the full rate, a full one holds, and nothing overshoots or goes negative at any step length. Same seed and settings: the traced hex holds about 54,000 people with six species in steady shares; hexes changing dominant species between snapshots fell to 1.6–2.5%; the run took 9.4 s.
      - Code-only speedups with identical results: mixing and culture rescaling loop over who is present without per-call functions; growth lists a hex's species once.
      - Results on seed 1234: settler rule alone 94 → 34 s. Step 50, Blending 200: 13.8 s (289,105 hex-species entries, 6,399M people at the end, against 291,185 and 6,448M blending every step). **Step 100, Blending 400: 8.3 s** (349,539 entries, 5,145M people). What remains is mostly growth and mixing, which scale with steps × settled hexes.
    - **Culture names (2026-12-07, owner):** a culture born in a run gets a random name (from syllables, on its own random stream so names don't change the run) instead of being named after its species. The summary lists each culture with the species holding it.
    - **Species normalization (2026-12-07, owner):** each century every hex's species move this share of the way toward an even split, the hex's total unchanged (intermarriage). Default 5% a century (my number), under Outward expansion after Neighbour mixing, set by the hex's ruling culture and linkable to drivers.
      - **Normalization minimum** (my addition, default 10% of the hex, linkable): a species below it in a hex takes no part. Without it, the few people neighbour mixing leaks everywhere were lifted to an equal share: on the owner's settings every hex ended up holding 18 species on average and a run took four times as long. With it, about 2 species per hex, and hexes with a second species at 10% or more rose from 31,891 to 73,272.
    - **Birth rate (2026-12-07, owner):** a value on each lineage and sub-species (blank inherits the lineage, else 1), set in the Species table and the species pages. It weighs the species' share in its hex's even split (2 against 1 settles at two thirds and one third); it doesn't change growth from food. With the Human lineage at 2, its share in hexes shared with another lineage went from 52% to 60% at year 20,000. This adds a third thing a species brings, beside its habitat preferences and its hearth.
    - **Culture kept apart from species (2026-12-07, owner):** the run now counts each hex's people by culture as well as by species. Before, each species' people always held the culture it founded, so species normalization changed culture numbers with them and the two always matched.
      - Species normalization changes only which species people are; culture numbers stay put. Cultures grow and shrink with their hex's total, under the ruling culture's rules.
      - **Settlers take the ruling culture (owner):** a band leaves every culture in its hex in proportion and settles as the hex's ruling culture, whatever its species.
      - Neighbour mixing carries both counts in proportion. A sub-species' birth takes its people from every culture there in proportion and founds its new culture. The ruling culture is now the culture with the most people (by culture count). A culture discovers farming wherever its own people live.
      - **Assimilation (owner):** each century this share of every other culture's people in a hex take up the ruling culture, their species unchanged. Default 5% a century (my number), under Outward expansion, set by the ruler and linkable to drivers. On the owner's settings, 13 of 22 cultures are absorbed entirely by year 20,000: mostly those founded by sub-species, which are born as minorities in their parent's hex.
      - The hex popup lists the cultures there by their own counts; the summary gives each culture's people at the end, and the species table names the culture each species founded.
      - Species spread barely changed on its own (2.75 species per hex on average against 2.74), since tracking cultures moves no one; species spread comes from settlers, mixing, Species normalization and the Normalization minimum. With the owner's Species normalization of 20%, lowering the minimum from 10% to 2% raised it to 4.09 species per hex, and the median species from 11,659 hexes to 21,451.
      - Runs got faster: food is now worked out once per hex rather than once per species (167 s → 96 s on the owner's settings in a hidden test browser; same results).
    - **Panel order (2026-12-07, owner):** Hearths is always the last section of the generator settings, whatever is added later, with Place auto hearths below its table, just above Run and the map. The closing Culture note is gone.
    - Results stay in the browser tab until the next run. A **Year** slider under the map steps through 21 snapshots. Hexes are coloured by their largest species, stronger when fuller. The hex popup lists each species' numbers then.
- **Rivers blend in (2026-12-07, owner):** the bright blue river lines looked uncanny on the satellite image; they are now a muted water colour, partly see-through and thinner.
- **Species and monsters (2026-12-06, owner's decision, replacing the plan for species-level monster rules such as Sektin colonies):** anything listed as a **Species** is a sentient person who can carry culture. **Monsters** are a separate category, kept in the **Bestiary** (Anthropology → Bestiary; `monsters` in `magic-library.json`). They will get their own migration simulation on the map but take no part in culture and never assimilate. A monster has a name, a size (Tiny, Small, Medium, Large, Huge, Gargantuan, Colossal: my list), a tier (F … SSS, as for spells) and notes (my addition); more settings will come as the simulations need them. **Sektin stays a species** (owner, 2026-12-06): a sentient people with culture, not a monster.

Next steps: the present day (settlements named in their local language, map views for language and orthography, "Where it's spoken" on library pages, and the app's labels renamed to History generator).

Order of work: first settle the grid size (grid lab), then the Map tab (layers, pan and zoom, cell pages with places, links to the map from other pages), then pathing (on foot, mounted, as the crow flies), then the settlement simulation (food, growth, way of life, trade routes), then the History generator on the map.

## Spell power (proposed)

- **Study and proposal (2026-12-06):** a level-based system's 574 spells were studied for how power scales. The findings, and a proposed power budget for Adjuration, are in `docs/spell-power.md`. The budget is effect, magnitude, targets, range (steep, doubled for mind or body at a distance), duration and certainty, minus costs, with one point roughly one tier. It also proposes one point per tier when leveling, and language requirements by tier. Nothing in it is decided yet; a spell crafter comes after the owner decides the rules.
- **Owner's direction for it (2026-12-06):** the source is inspiration only, valued for how it scales, not for specific spells. Range is a massively powerful feature, as is affecting another person's biochemistry or agency from a distance. Casting is verbal, and somatic components may be added. Reagents are needed only to cast above the level a spell is known at, and the reagent needed doesn't drop with higher attainment. Language complexity rises with spell complexity: simple phrases in any language; then more than one language; then more, with at least one dead language; the most complex need an ancient language.
- **Decided (2026-12-06):**
  - **Language by tier:** a spell's tier sets what it demands. F–D: one simple phrase in any language. C–B: two languages. A–S: three, one of them dead. SS–SSS: must include an ancient language.
  - **Gestures are sign language,** part of the language requirement: a signed language fills a language slot like a spoken one. Speaking and signing at once halves casting time; that is a caster's technique and doesn't change a spell's tier.
  - **Strain:** every spell has a base strain set by its tier, multiplied by other factors, chief among them casting above your level. The numbers are still proposed (doubling per tier, ×2 per tier cast above the known level).
  - **The power budget** mostly feels right and will be adjusted as we go.
  - **Languages are part of a spell's construction** (2026-12-06). The tier's language requirement is the standard; casters can craft a spell with more languages to lower its difficulty, or fewer to raise it. Proposed weighting: one point per language level, up to two levels either way; see `docs/spell-power.md`.
- **Proposed (2026-12-06):** range (how far away an effect is centred) and targets (how big it is) add. District is now 4 and region 7, checked against the reference's one region-sized spell. Effects on minds or bodies pay targets twice beyond a room, as they do range.
- **Spell crafter (built 2026-12-06):** each spell's editor in Library → Spells has a crafter that scores the spell on this budget and estimates its tier. It is a tool for judging tiers, not a rule. It applies the proposed numbers: the magnitude step is the damage, healing or protection tier; precision is the wound-model step; mind and body effects pay range twice and targets twice beyond a room. It shows the language requirement and base strain for the spell's base tier, and drafts an effect for each higher tier: one more point per tier on the axis the spell grows by. The crafter's choices are stored on the spell as `craft`. **Decided (2026-12-06): no fixed "grows by" axis.** The spell's designer chooses, tier by tier, what each tier above the base improves (one or more steps of magnitude, precision, targets, range, duration or certainty), and the crafter checks each tier against its band (fits, needs more, or too strong). Older spells crafted with one axis keep it as the choice at every tier. **Proposed (2026-12-06):** effects matched to the schools' realms (dispel, telekinesis, illusion, senses, foresight, restoring an earlier state, aging, raising and speaking with the dead, weather, messages, reading intent, writing to a mind, storing magic), a binding cost (+1 to an object or place, +2 to a person), and which schools commonly use each effect: a guide, never a restriction. See "Effects by school" in `docs/spell-power.md`. **Decided (2026-12-06): damage counts as a body effect,** so harm at a distance pays range twice and targets twice beyond a room: a fireball (damage over a crowd at a distance) should be hard to cast. Change the numbers in `docs/spell-power.md` and in `CRAFT_*` in `index.html` together.

- **Decided (2026-12-06), schools' realms:**
  - **Primordials:** rendering intent is translation between sentient beings (turning an unknown language into understandable expression); telegraphing is sending a message or signal; system clarity is knowledge of latents, tiers and the system in general. Teleportation belongs to Primordials, using the same methods as messaging. Primordials also holds void magic, which creates storage spaces.
  - **All healing magic is necromancy.**
  - **The absolute effects:** ending a life outright is Necromancy, stopping time is Primordials, unmaking is Adjuration.
  - **Void spaces scale by size** as well as duration; the crafter treats size as the spell's magnitude. **Revised again (2026-12-06):** storage space should be incredibly difficult: it is effectively unmaking matter with the power to bring it back. It caps at a wardrobe's worth at SSS, with F a pocket. Proposed: a 4-point effect, with steps F pocket, D purse, C satchel, B backpack, A duffel bag, S chest, SS trunk, SSS wardrobe. Unmaking keeps the larger volume scale (pocket to warehouse, proposed).

## Spellbooks

- **Decided (2026-12-07):** each character keeps a spellbook of the spells they know, and can personalize any of them. A personal variation is stored on that character only and keeps a link to the original. It may change the wording (name, description, names and effects by tier) and make **trade-offs within the same tier**: crafter settings can change, but the variation is constrained to within a certain number of points of the original at every tier. Its base tier is the original's. A personalized spell shows an asterisk on the character's page. Links elsewhere on the site go to the original; from the character's page they go to the variation, which links to the original.
- **Proposed (2026-12-07):** the limit is **1 point either way at every tier, and never a stronger tier than the original's at that tier.** A variation outside it is flagged, not blocked, so a trade-off can be made in either order.

## Health

- **Health doesn't grow with level** (2026-12-06). A sword to the vitals is as deadly to a beginner as to an SSS warrior.
- **Two kinds of health:**
  - **Vitals:** each vital has a maximum of 100.
  - **Limbs:** each limb has a maximum of 20. Taking 20 damage obliterates a limb, and it can only be healed by magic.
- **More than 100 damage in total kills, however it is spread out.**
- This sets how spell damage and healing are graded: amounts are measured against these fixed numbers, not against a pool that grows. The spell-power proposal is updated to match.
- **Details (2026-12-06):**
  - **Vitals:** the head and the torso. Advanced spells can target single organs.
    - In the torso: heart, lungs, liver, stomach, bladder, intestines.
    - In the head: tongue, eyes, nose, ears, throat, brain.
    - Or a single limb.

    This gives a nuanced system for protecting or damaging specific targets.
  - **Limb damage counts toward the 100 total.** Losing all four limbs (80) doesn't kill, but is devastating.
  - **Death is always the 100 total.** It isn't instantaneous, but it is imminent.
  - **Armour, wards and endurance reduce damage taken.**
  - **People heal naturally**, at a natural rate. Obliterated limbs don't grow back (except, perhaps, for goblins).
  - **The aim:** be as physically accurate as possible while simplifying into game mechanics. Death should be scarily realistic, so characters take their skills and self-protection seriously; this keeps storylines from becoming overpowered.
- **Proposed (2026-12-06):** a wound model and a precision step for spells. See "Wounds and precision" in `docs/spell-power.md`.
- **Decided (2026-12-06, replacing the numbers above):**
  - **No health points to track for characters.** The 100-total and 20-per-limb numbers are dropped as bookkeeping; the wound model replaces them.
  - **Dying is a clock, not a switch.**
  - **Protection subtracts per hit and scales with tier.** Items will have tiers too, once they exist.
- **Proposed (2026-12-06, from the owner's idea):** damage, protection and each body part's fail point are all graded F–SSS, and a hit's result is damage minus protection, compared with the part's fail point. See "Wounds in tiers" in `docs/spell-power.md`.

