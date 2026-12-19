# Kyle's skills

Skills for [Claude Code](https://claude.com/claude-code).

## wimts: WhatIMeantToSay

Say what you want the messy way, typed or dictated, and get back what a subject-matter expert would actually do. WIMTS:

1. Names the expert you'd hire for the problem, and researches the field on the web when it's unsure.
2. Shows, in one reply, what you meant, what's actually wrong (with expert terms explained in plain words), the plan, how it will prove the plan worked, and anything it parked.
3. Waits. Say **"go"** to build it, **"nah, more like..."** to correct it, or **"teach me"** for the full expert vocabulary and a pattern borrowed from a neighboring field.

Example: `/wimts this site looks terrible the colors are trash and the cancel button looks like the book one`

### Install

```bash
mkdir -p ~/.claude/skills/wimts && curl -fsSL https://raw.githubusercontent.com/Kmaquindang/kyles-skills/main/wimts/SKILL.md -o ~/.claude/skills/wimts/SKILL.md
```

Start a new Claude Code session, then type `/wimts` followed by your request, or say "what I meant to say".

### Credit

The "other readings" step and the "what would prove it" check are adapted from Lauren Tan's ([@poteto](https://github.com/poteto)) `/reframe` and `/sharpen` skills in [pstack](https://github.com/cursor/plugins).

## License

MIT. See [LICENSE](LICENSE).
