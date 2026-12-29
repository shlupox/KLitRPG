# Spell power: what a level-based system teaches, and a proposal for Adjuration

> **Superseded in part (2026-12-29):** effects, components, costs and tier points are now the owner's, set in the app's Spell Designer. The study stands; the numbers below are only where they started.

Status: **proposed** (2026-12-06). Nothing here is decided until the owner says so; decisions go in `DECISIONS.md`.

## The study

The reference was the full spell list of a well-known level-based tabletop system: 574 spells across 8 schools, at levels 0 (cantrips) to 9.

- **What was read:** for every spell, its level, school, casting time, range, duration, components and costly materials. Its description was read for damage and healing amounts, area size, number of targets, the kind of effect, and how it scales when cast at a higher level.
- **How:** with a script; the numbers below come from it.
- **What isn't kept:** no spell text from the source is kept in this repo. It was a reference for how power scales, not for any particular spell.

The proposed mapping of levels onto our tiers:

| Level | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Tier | F | D | C | C | B | B | A | S | SS | SSS |
| Spells | 49 | 91 | 97 | 83 | 61 | 66 | 51 | 30 | 24 | 22 |

The data supports merging 2 with 3, and 4 with 5. Each pair deals about the same damage (median single-target 9 and 10 at levels 2 and 3, 16 and 18 at 4 and 5), and each pair's mix of effects is similar. The big jumps come at 1, 4, 6 and 9, which line up with D, B, A and SSS.

## What the data shows

1. **Magnitude climbs by one even step per level.**
   - Typical single-target damage runs, by level: 4, 6.5, 9, 10, 16, 18, 33, 24 (only two examples), 38, 35. That is about one extra die per level.
   - Casting a spell higher adds the same amount at every level: a median of +4.5 per level, from level 1 to level 6.
   - **Lesson:** one tier should buy one step of magnitude, the same step at every tier.
2. **Effect kind sets the floor; numbers only add to it.**
   - Harming, protecting and creating are cheap at any tier.
   - Changing bodies, teleporting and reviving the dead start higher, about one tier more for the same numbers.
   - The most powerful spells are powerful because they are absolute, not because of their numbers: outright kills, stopping time, rewriting reality, no chance to resist. A model built on numbers alone misses every one of them.
3. **Range is scarce at every level.**
   - At every level, 83–100% of spells reach no further than about 150 feet. Anything past a mile is rare, and almost all of it is at levels 7–9.
   - Effects on another creature's mind or body (other than damage) never reach past about 150 feet until level 8, and their typical range is 60 feet or less.
   - This supports your view that range, and acting on someone's body or will from afar, is among the most powerful things a spell can do. Our system should charge for it far more openly than the reference does.
4. **Duration grows with tier, but permanence is paid for in time.**
   - At F, 71% of spells are instant or last a moment. From D up, a fifth to a third last hours. Effects lasting days, or permanently, become common from A (about one spell in six).
   - Permanent effects come with long casting or costly materials.
5. **The biggest effects are slow.** Casting time is the clearest cost signal in the data.
   - An hour or more of casting marks a spell about 1.4 tiers higher than one cast in an instant.
   - Half of the mid- and high-level spells need **sustained focus** (concentration). It is a limiter placed on strong ongoing effects.
6. **Not every spell levels up, and fewer do higher up.**
   - About half the spells at levels 0–3 grow when cast higher. A third at level 5 do, a quarter at level 6, and none at level 9.
   - When a spell does grow, it buys exactly one thing per level: a die of damage, one more target, or a longer duration.
7. **Gestures and spoken words don't predict power.**
   - Almost every spell needs both. They decide how a caster can be stopped (silenced or bound), not how strong the spell is.
   - Only expensive consumed materials rise with level, and you have ruled those out as a requirement.

How well these patterns fit: a model built only on what a script can read (effect kind, magnitude, targets, range, duration, focus, casting time) guesses a spell's tier to within one tier about 60% of the time. Guessing the average tier for every spell is off by 1.3 tiers on average; the model is off by 1.0. The rest of the power lives in the specifics a script can't judge, which is why the proposal below makes the effect kind an explicit choice rather than inferring it.

## The proposal: a power budget

A spell's power is a sum of points, and **one point is roughly one tier**.

> **Power = Effect + Magnitude + Targets + Range + Duration + Certainty − Costs**

### Effect: what it does (the floor)

| Points | Effects |
| --- | --- |
| 0 | Sense or learn (detect, find your way, read the land); light, sound and other minor workings; send a message or signal; manifest an element, energy or simple matter; harm or mend a body (damage, healing); ward or shield; move objects (telekinesis) |
| 1 | Hinder or weaken a body (blind, slow, sap strength); stimulate the senses or nerves; create an illusion others perceive; dispel or suppress magic, purify; animate an object or construct; raise a corpse as a servant; shape matter, or change its state, on a large scale; change the weather; store or channel magic (charges, batteries); speak with the dead; render intent (translation); system clarity |
| 2 | Hold or move a body against its will; read or sway a mind (thoughts, calm, fear, charm); alter biochemistry (poison, sleep, cure disease); age or decay a body; foresee what is coming; restore a thing or place to an earlier state; carry yourself somewhere else |
| 3 | Command another's will (dominate, compel); write to a mind (implant or erase memories); transform a body; carry others, or carry anyone far; return the recently dead |
| 6 | Absolute: end a life outright, stop or turn time, unmake, rewrite what is real |

The effects were matched against the schools' stated realms on 2026-12-06 (see "Effects by school" below).

### Volume: unmaking matter

For unmaking matter (Adjuration), magnitude is a volume, about ten times as much per tier:

| Tier | Points | As big as | Roughly |
| --- | --- | --- | --- |
| F | 0 | a pocket | 1 litre |
| D | 1 | a backpack | 10 litres |
| C | 2 | a trunk | 100 litres |
| B | 3 | a wardrobe | 1 m³ |
| A | 4 | a storage unit | 10 m³ |
| S | 5 | a garage | 100 m³ |
| SS | 6 | a barn | 1,000 m³ |
| SSS | 7 | a warehouse | 10,000 m³ |

Unmaking adds this to its 6-point effect, so even a pocket's worth unmade is an A spell. (Proposed, 2026-12-06.)

### Void spaces: storage

A void space (Primordials) is effectively unmaking matter with the power to bring it back, so it is incredibly difficult (owner, 2026-12-06). It is a **4-point effect** with its own, much smaller size scale, topping out at a wardrobe at SSS (owner, 2026-12-06; the steps between are proposed):

| Tier | Points | As big as | Roughly |
| --- | --- | --- | --- |
| F | 0 | a pocket | 1 litre |
| D | 1 | a purse | 3 litres |
| C | 2 | a satchel | 7 litres |
| B | 3 | a backpack | 20 litres |
| A | 4 | a duffel bag | 50 litres |
| S | 5 | a chest | 140 litres |
| SS | 6 | a trunk | 400 litres |
| SSS | 7 | a wardrobe | 1 m³ |

Duration adds as usual. A pocket that stays open for hours is A (4 + 0 + 2), a backpack for days is SS (4 + 3 + 3), and a wardrobe held even for minutes is SSS (4 + 7 + 1). Held for minutes or longer, a void space always costs more than unmaking the same volume.

### Binding

Enchantment binds spells to objects, places or people. Binding a spell so it is used or triggered later costs **+1** (an object or a place) or **+2** (a person). Its duration still says how long the binding holds. (Proposed, 2026-12-06.)

### Magnitude: how much

Six grades, one point per step. A step matches the reference system's one extra die.

In the reference, damage keeps pace with health pools that grow by level. In Adjuration, health is fixed (each limb 20, each vital 100; more than 100 damage in total kills, 2026-12-06), so a spell's damage is graded by what it does to a body. Healing uses the same grades.

| Points | Grade | Damage (or healing) | What it does |
| --- | --- | --- | --- |
| 0 | Slight | up to 5 | a bruise, a burn, a cut |
| 1 | Moderate | about 10 | half a limb; a real wound to a vital |
| 2 | Serious | about 20 | obliterates a limb |
| 3 | Severe | about 40 | a grave wound; two limbs |
| 4 | Grievous | about 70 | near death |
| 5 | Devastating | 100 or more | death, through any vital |

- **Death at Devastating sits next to the absolute "end a life" effect** (6 points), and should. A Devastating blow can still be resisted, dodged or blocked, where the absolute one can't, so certainty is what separates them.
- **Healing:** mending an obliterated limb counts as Serious (20).

### Precision: where on the body (proposed)

Precision is how specific a target is, on the body or in the world.

| Points | Aim |
| --- | --- |
| 0 | The body generally, or the head or torso |
| 1 | One limb |
| 2 | A sense organ or the voice: eyes, ears, nose, tongue, throat |
| 3 | A vital organ: heart, lungs, brain, liver, stomach, intestines, bladder |

**Why precision costs more, not less:**
- In the reference, power follows the consequence of what an effect disables:
  - taking a sense (blinding, deafening) is level 1–2, C;
  - regrowing lost limbs is level 7, S;
  - wiping a mind is level 8, SS;
  - killing outright is level 9, SSS.
- Hitting the body generally spreads damage, and armour, wards and endurance blunt it. A precise strike goes around all of that to the part that matters, so it does more with less.
- In Adjuration a tongue or throat is worth extra: losing either stops spoken casting. Signing still works.

### Targets: how many

| Points | Targets |
| --- | --- |
| 0 | One |
| 1 | A few (up to about 5), or a room |
| 2 | A crowd, or a large area |
| 4 | A district |
| 7 | A region |

Range and targets measure different things, and they add:
- **Range** is how far away the effect can be centred.
- **Targets** is how big it is once it's there.

A region-sized effect centred on the caster needs no range points. Placing one a mile away pays for both. This is how the reference works: an area spell sets its area at a point within its range, and its one region-sized spell (weather over a 5-mile radius, level 8, SS) is centred on the caster.

The district and region steps were raised from 3 and 5 after checking that spell: at 3 and 5 it scored A, where the reference has it at SS.

*(Dropped 2026-12-29: nothing is paid twice.)* **At a distance, for areas:** an effect on minds or bodies pays its targets points twice beyond a room, as it does for range. Swaying a region's people from where you stand affects people miles away. (Proposed, 2026-12-06.)

### Range: how far (deliberately steep)

| Points | Range |
| --- | --- |
| 0 | Self or touch |
| 1 | Near: a few paces |
| 2 | In sight: up to a bowshot |
| 4 | Far: out of earshot, up to about a mile |
| 6 | Beyond sight |
| 8 | Anywhere: a place or person you can't see |

*(Dropped 2026-12-29, owner: a spell costs what it costs; see Moving target in DECISIONS.md.)* **At a distance:** an effect on another person's **mind or body** (agency, biochemistry, transformation, and damage: decided 2026-12-06, so a fireball is hard to cast) pays its range points **twice**.

### Duration: how long

| Points | Duration |
| --- | --- |
| 0 | Instant, or a moment |
| 1 | Minutes |
| 2 | Hours |
| 3 | Days |
| 4 | Permanent |

### Certainty

| Points | Certainty |
| --- | --- |
| 0 | The target can resist it |
| 1 | It works partly even when resisted |
| 3 | It can't be resisted |

### Costs: what the caster gives up

| Points | Cost |
| --- | --- |
| −1 | Needs sustained focus: it ends if the caster is distracted or casts again |
| −1 | Casting takes minutes |
| −2 | Casting takes hours |
| −3 | Casting takes a day or more, as a rite |

### Points to tier

| Tier | F | D | C | B | A | S | SS | SSS |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Points | 0–1 | 2 | 3 | 4–5 | 6–7 | 8–9 | 10–11 | 12+ |

The bands widen toward the top, as the reference levels do. The crafter would let these numbers be adjusted until the results feel right.

### Worked examples (invented spells)

| Spell | Effect | Mag. | Targets | Range | Duration | Cert. | Costs | Points | Tier |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A spark from the fingertip | 0 | 0 | 0 | 0 (touch) | 0 | 0 | 0 | 0 | F |
| A bolt across a field | 0 | 1 | 0 | 2 × 2 (sight) | 0 | 0 | 0 | 5 | B |
| A firestorm over a battle | 0 | 3 | 2 → 3 | 2 × 2 | 0 | 0 | 0 | 10 | SS |
| Charm someone at touch | 2 | 0 | 0 | 0 | 1 | 0 | −1 (focus) | 2 | D |
| Charm someone across a hall | 2 | 0 | 0 | 2 × 2 | 2 | 0 | 0 | 8 | S |
| Step to a place beyond sight | 2 | 0 | 0 | 6 | 0 | 0 | 0 | 8 | S |
| Return the recently dead | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 3 | C |
| Watch someone anywhere | 0 | 0 | 0 | 8 | 1 | 0 | −1 (focus) | 8 | S |
| End a life you can see, unresisted | 6 | 0 | 0 | 2 × 2 | 0 | 3 | 0 | 13 | SSS |

Most of these land where their nearest equivalents sit in the reference. Two deliberately don't, because of your rule that range is very powerful:
- A bolt across a field is C, where a ranged damage cantrip sits at level 0.
- Watching someone anywhere is S, where the reference puts it at level 5 (B).

## Leveling a spell

Our spells have an effect at every tier from their base up. The reference's pattern makes this simple:

- **One point per tier.** A spell names its scaling axis (magnitude, targets, duration or range), and each tier above its base buys one more point on that axis.
- **Range scales slowly.** Range bands cost 2 points apiece above "near", so a spell that scales by range moves one band every two tiers.
- **Some spells don't scale.** A spell can be marked fixed: it works the same at every tier, as absolutes do.
- **The crafter can draft the ladder.** From the base spell and its axis, it can write the per-tier summary, ready to be reworded.

## Adjuration's own rules folded in

- **Language is what a tier demands** (decided 2026-12-06). It is set by the spell's final tier rather than chosen:
  - **F–D:** a simple phrase in any language.
  - **C–B:** phrases in two languages.
  - **A–S:** three languages, one of them dead.
  - **SS–SSS:** these must include an ancient language.

  This ties a caster's linguistics directly to the ceiling of what they can cast.
- **Languages are part of a spell's construction** (owner, 2026-12-06). The tier sets the standard above, and a caster can craft a spell to demand more languages, making it easier, or fewer, making it harder. Proposed: **−1 point for each level more than the standard, +1 for each level less**, up to two levels either way. The levels run: a simple phrase; two languages; three, one of them dead; including an ancient language; four or more, with a dead and an ancient one. The standard is measured from the spell's points before languages, so the choice can move a spell down or up a tier. The offset holds at every tier the spell grows into: a spell crafted one level above standard demands one level more at each tier it is cast at. Growing into a higher tier can also take a language step, which holds from that tier up. "One language level simpler" (+1 point) demands one level less, down to two levels simpler than standard. "One language level harder" (−1 point) demands one level more, up to two levels more than standard, and frees a point for something else at that tier, such as more damage. A step is offered only while it still changes the points, and the two aren't offered together at one tier.
- **Reagents stay as they are.** None is needed to cast at or below the level you know a spell. Casting above it takes a reagent of the tier being cast, however high your attained level.
- **Gestures are sign language** (decided 2026-12-06). They are part of the language requirement, not a separate component: a signed language can fill a language slot like a spoken one. Speaking and signing at the same time halves the casting time. That is a caster's technique, so it doesn't change a spell's tier.
- **Strain** (decided 2026-12-06): every spell has a base strain set by its tier, and casting above your level multiplies it, alongside other factors. Proposed numbers:
  - **Base strain** doubles with each tier: F 1, D 2, C 4, B 8, A 16, S 32, SS 64, SSS 128. The same proportion as the reference's growing costs at the top.
  - **×2 for each tier cast above the level the spell is known at.** An unknown spell counts as known at nothing, so every tier from its base up counts.
  - Other factors to settle as we go, for example casting while still recovering from logorrhea.

## Wounds and precision (proposed)

The goal is death that feels real. Characters take skills and protection seriously because a few well-placed points of damage can end anyone. A bare health total can't do that on its own, so this is a wound model built around your rules:

- **Where a hit lands matters as much as how hard.** General damage is spread over the head and torso, and every point counts toward the 100 total. A limb fails at 20.
- **Organs fail far below 100.** Each organ has a small threshold. Proposed: about 10 for the eyes, ears, nose and tongue; about 20 for the throat and the abdominal organs; about 15 for the heart, lungs and brain. A failed organ gives a condition rather than more damage:
  - eyes: blind; ears: deaf; nose: no smell;
  - tongue or throat: can't speak, so no spoken casting (signing still works); the throat also stops breathing;
  - lungs: suffocating;
  - heart or brain: dying now;
  - liver, stomach, intestines, bladder: dying slowly, over hours, from infection or internal bleeding, unless healed.
- **Dying is a clock, not a switch.** Reaching 100 (or a fatal organ failing) starts a short countdown, in minutes, during which healing can still save someone. Death is imminent, not instant, as you put it.
- **Serious wounds bleed.** A wound of Serious or worse adds a little damage every few minutes until it is treated. An untreated fight can still kill hours later.
- **Protection subtracts per hit.** Armour, wards and endurance take a fixed amount off each hit. Slight hits often do nothing to an armoured fighter. Precise strikes to an unarmoured spot, such as the eyes or throat, are how the weak beat the strong, and how the strong die anyway.
- **Natural healing:** a steady rate per day for ordinary wounds. Failed organs need magic or surgery. Obliterated limbs never return (goblins perhaps excepted).

**How a spell's power reads in this model:** magnitude (how much), precision (where), and certainty (whether it can be resisted, dodged or blocked) together say how lethal a spell is.
- A Moderate blow (about 10) to the torso is a bad day.
- A Moderate blow to the eyes is blindness.
- A Moderate blow to the heart, unresisted, is the absolute effect by another route, and costs about as much.

## Wounds in tiers (proposed, 2026-12-06; supersedes the numbers above)

There is no health to track. Damage, protection and how fragile each body part is are all graded F–SSS, like everything else.

**1. Each tier is twice the one below.** Underneath, F = 1, D = 2, C = 4, B = 8, A = 16, S = 32, SS = 64 and SSS = 128, the same as base strain. So:
- **Protection against damage:**
  - Protection at the damage's tier or higher stops it.
  - Protection one tier below halves it, which drops it one tier.
  - Protection two or more tiers below barely matters.
- **Two wounds of the same tier on the same part make one wound a tier worse.** Two C cuts to an arm make a B wound.

**2. A hit lands on a part.** The result on that part:

| Damage after protection, against the part's fail point | Result |
| --- | --- |
| two or more tiers below | nothing worth noting |
| one tier below | wounded: impaired, and it bleeds |
| at or above | failed: the part's condition (below), or destroyed |

**3. Fail points, and natural cover.** Fail is how fragile a part is once reached. Cover is built-in protection (skull, ribs) that counts like armour.

| Part | Fails at | Cover | When it fails |
| --- | --- | --- | --- |
| Eyes | F | – | blind |
| Ears, nose | D | – | deaf; no smell |
| Tongue | D | +1 (the mouth) | can't speak: no spoken casting; signing still works |
| Throat | D | – | can't speak or breathe: dying |
| Brain | D | +1 (skull) | dying now |
| Heart | D | +1 (ribs) | dying now |
| Lungs | D | +1 (ribs) | suffocating: dying |
| Liver, stomach, intestines, bladder | D | – | dying slowly (hours) unless treated |
| A limb | C wounded, B destroyed | – | destroyed limbs never return (goblins perhaps excepted) |
| Head, generally | C | +1 (skull) | dying |
| Torso, generally | B | – | dying |

Organs are fragile, but most are covered or hard to reach. A sword to the heart stays deadly for anyone, as you wanted: a sword blow is about C, the heart fails at D, and the ribs make it C. General blows spread out, so the torso as a whole takes a B wound to fail.

**4. Dying is a clock.**
- **Starting it:** any "dying" result starts a countdown.
- **Length:** minutes for the brain, heart, throat or lungs; hours for the abdominal organs.
- **Saving someone:** healing of a high enough tier stops the clock.
- **Getting worse:** further wounds shorten it.

**5. Bleeding.** A wounded part (one tier below its fail point) gets a tier worse if it's left untreated for a long time, so an untreated fight can still kill hours later.

**6. Protection is tiered.**
- **Sources:** armour (by item tier), wards (by spell tier) and Endurance (by the character's tier in it).
- **Stacking:** the best source counts in full. Two sources of the same tier make one a tier higher, by the doubling rule.

**7. Spells in these terms.**
- **Damage:** a spell's damage is a tier, and its magnitude points are that tier's index (F 0 … SSS 7).
- **Precision:** a spell aimed at a part pays its precision points (limb 1, sense organ or voice 2, vital organ 3).
- **Healing:** works the same way. A healing tier at or above a wound's tier closes it, or stops a dying clock.

**Mundane benchmarks** (to set when items exist):

| Tier | Source |
| --- | --- |
| F | a punch |
| D | a knife |
| C | a sword or axe |
| B | a heavy weapon, or a crossbow at close range |


## Effects by school

Which schools commonly use each effect. This is a guide for crafting, never a restriction: any school can craft any effect. In the crafter, ★ marks the effects common in the spell's school, and an uncommon pick names the schools where it is common. (Proposed, 2026-12-06; the lists live in `CRAFT_EFFECTS` and `CRAFT_SCHOOL_LEANS` in `index.html`.)

| School | Its realm | Common effects | Leans toward |
| --- | --- | --- | --- |
| Palladium | Dispelling, wards, shields, anti-magic purification | Ward or shield; dispel or suppress magic, purify | Lasting effects, bound to a place or person; certainty against strong magic |
| Animation | Shaping, manipulating objects, telekinesis, automation | Move objects; animate an object or construct; shape matter; hold or move a body | Growing by targets or magnitude; constructs that last hours or days |
| Panosophy | Knowledge, revealing truths, historical state restoration, foresight | Sense or learn; foresee; restore to an earlier state | Long range, long rites; rarely touches a body |
| Enchantment | Binding spells to objects, places or people; charges and batteries | Store or channel magic | Binding, long or permanent durations |
| Adjuration | Manifesting raw elements, states of matter, arcane energy | Manifest an element or energy; minor workings; harm a body; shape matter | Instant; grows by magnitude or targets |
| Neuromancy | The senses and nervous system, illusions, reading and writing to the mind | Stimulate senses or nerves; illusion; hinder; read or sway a mind; command a will; write to a mind; hold a body; minor workings; messages | Minds and senses; sustained focus |
| Necromancy | Body magic, healing (all healing magic is necromancy), decay, aging, speaking with or raising the dead | Mend; harm; hinder; alter biochemistry; age or decay; transform a body; speak with the dead; raise a servant; return the recently dead | Precise (a limb, an organ), often at touch |
| Primordials | Rendering intent (translation), system clarity, telegraphing, terrestrial magic, dead reckoning, weather, teleportation, void magic | Sense or learn (dead reckoning, reading the land); send a message or signal (telegraphing); render intent; system clarity; shape matter (terrestrial); change the weather; carry yourself or others elsewhere; open a void space | Long range, large areas, hours or days |

**The absolute effects (owner, 2026-12-06):** ending a life outright is Necromancy, stopping or turning time is Primordials, unmaking is Adjuration. Every effect now has a school, and any school can still craft any of them.

**Primordials' terms (owner, 2026-12-06):** rendering intent is translation between sentient beings, turning an unknown language into understandable expression. Telegraphing is sending a message or signal. System clarity is knowledge of latents, tiers and the system in general. Teleportation uses the same methods as messaging. Void magic creates storage spaces.
