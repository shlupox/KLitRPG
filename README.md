# KLitRPG

A worldbuilding workbench for a LitRPG magic system. Roll characters from nine latents, see how their latents shape their magic and skills, and keep a library of spells, skills and casting requirements.

## What's here

| Path | What it is |
| --- | --- |
| `index.html` | The app. One self-contained page, no build step or dependencies. |
| `magic-library.json` | The world data: latent rules, the Adjuration magic system, skills, the requirement library, spells and saved characters. |
| `docs/The System.md` | The setting's source document: latents, experientials, logorrhea, primordial magics. |
| `docs/DECISIONS.md` | Running log of design decisions, with dates and what is still only proposed. |

## Using it

**On this computer:** open `index.html` in Chrome or Edge, then click **Open library file…** and pick `magic-library.json`. From then on every change saves straight into that file. Safari and Firefox can't write files; use **Export library** and save over `magic-library.json` instead.

**On other devices:** the hosted copy (GitHub Pages) loads `magic-library.json` as of the last push. Edits made there stay on that device unless you export them and add the file back to the repo.

## Tabs

- **Character**: latent sheet (current value big, latent potential small), experientials, the magic tier ladder (latent potential, current potential, attained in gold), known skills, roster.
- **Library**: spells, skills and requirements.
- **Population**: how latents and magic tiers spread across thousands of random characters.
- **Rules**: latent value tiers, noise share, magic system rules, skill rules.
