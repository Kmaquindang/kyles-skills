# Rules for adding skills

For any AI (Claude, Grok, Muse) or person adding to this repo. Read this before every change.

## This repo is public

Everything pushed here can be read, copied and indexed by anyone, even after it's deleted. Before you push, check that nothing contains:

- names of real people, except in a credit line
- clients, businesses, internal projects, plans or numbers
- emails, phone numbers, addresses, keys, tokens or passwords
- links to anything private (docs, drives, dashboards, private repos)

If a skill came from a private conversation, keep only the general method, not the details.

## Skill format

Follow the [Agent Skills](https://agentskills.io/) format so the skill works in any tool that supports it.

- One folder per skill, named in lowercase with hyphens (`my-skill/`).
- Inside it, a `SKILL.md` starting with frontmatter:
  ```
  ---
  name: my-skill            # must match the folder name
  description: What it does and when to use it, including the phrases that should trigger it.
  ---
  ```
- The skill must work for anyone. Don't refer to Kyle's files, projects or other private skills.
- Keep it to the one `SKILL.md` unless the skill truly needs more files. No tests or scratch files.

## Credit

If you borrowed an idea, credit the person and link the source at the bottom of the skill. Write it in your own words: don't copy someone else's text unless their license allows it.

## Adding or changing a skill

1. `git pull --rebase` first, since other AIs push here too.
2. Add or edit the skill folder.
3. Add or update its row in the Skills table in `README.md`.
4. Commit with a message like `Add my-skill: one-line summary`, and say which AI wrote it (for example `(via Grok)`).
5. Push straight to `main`.

When editing someone else's skill, keep what it's for and change only what you need to.
