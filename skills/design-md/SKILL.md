---
name: design-md
description: 134 brand design systems as DESIGN.md (Apple, Airbnb, Stripe, Linear ...). Use when the user wants a UI in the style of a brand or a ready-made DESIGN.md.
---
# design-md
Brand design systems live in `systems/<brand>/DESIGN.md` next to this file. List them with `ls ~/.claude/skills/design-md/systems`.
1. Pick the brand the user named, or suggest 2-3 that fit the product.
2. Read only that brand's `DESIGN.md`.
3. Copy it to the project root as `DESIGN.md` if the user wants it kept, then build the UI from it.
Use it as style direction: tokens, type scale, spacing, tone. Never copy logos, brand names or trademarked assets into the user's product, and never make a page that could pass as the real brand.
