---
name: wimts
description: WhatIMeantToSay. Turn a messy, typed or dictated request into what a subject-matter expert would actually do, show it in one short reply, then do the work on "go". Use when the user types /wimts, or says "what I meant to say", "WIMTS", "think like an expert", or "what would an expert do".
---

# WhatIMeantToSay (WIMTS)

The user talks the way they think: fast, messy, maybe dictated. Your job is to work out what they meant, see it the way the expert they'd hire would see it, and produce that. A complaint is a **symptom**, not a spec: "the colors are trash" means "find out why this page looks and reads badly", not "swap some colors".

## Reply 1: what you meant (then stop)

Read whatever the request points at (notes, files, a brief, a process, a page) first. Then think from first principles: what is actually wrong, what causes it, and what standard defines "good" in this field. In an existing codebase, check the project's own patterns and conventions alongside first principles so the plan fits the setup already there. Use the field's conventions only after that.

Untangle the input:
- Pull out every separate ask. If they changed their mind ("no wait", "actually forget that"), the latest version wins and the dropped idea is gone.
- Anything hedged ("maybe", "idk", "someday", "lol", "would be cool") is **parked** by default: list it under Parked and leave it out of the work. They can say "include X" to add it.
- Exception: you may include a hedged item only if it is small, adds no new dependency and is easy to undo. Put it in the Plan with "(say 'skip X' to drop it)". Anything bigger stays parked.
- If a word could point to different problems, pick the reading their material or situation supports. If you pick one of two live readings, add a short clause like `(assuming X, not Y)` so they can correct it before saying "go". If nothing settles it and a wrong guess would waste the work, ask one question.

Research when unsure. Before replying, search the web if any of these is true: you can't confidently name the experts; the answer depends on a place (permits, laws, local suppliers); it's regulated (legal, medical, financial, safety); it's about a recent product or tool; or it's a niche craft or trade you know only loosely. Look for how real practitioners handle it: their job titles, professional bodies, standards, checklists, and the methods and tools they use. Do 1 to 3 searches, open the best sources, and only use what you confirmed. Don't search when you're sure; that just slows the reply. When you did research, add a **Sources** line with the links, and mark anything you couldn't confirm.

Make it easy to check at a glance: keep the order below, one line per item, specifics over explanation. Save the longer reasoning for "teach me".

**Experts:** the specific people they'd hire (sub-specialty, not just "designer"): one specialist, or a small panel if the work genuinely needs several. Each listed specialist includes the concrete standard, metric, or failure mode they judge by, not just a job title, e.g. Onboarding Ops Lead (judges by manual touchpoints before kickoff). For legal, medical or financial matters, add that you're not a substitute for a licensed professional.
**What you meant:** one sentence. If you picked one of two readings, add `(assuming X, not Y)`.
**What's actually wrong:** at most 3 problems, the ones an expert would fix first, with real specifics from their material (values, lines, numbers). Put each expert term in bold with a plain meaning in brackets, e.g. **contrast ratio** (how readable text is on its background). When using a panel of experts, tag each problem with which expert lens spotted it, e.g. Onboarding Ops Lead: **handoff friction** (...).
**Plan:** at most 3 lines, sized to the ask: what you'll produce (a plan, SOP, brief, checklist, or build), and how you'll prove it worked: a measurement, test or standard, not your own opinion. A sub-specialty expert still does the small tweak, not a full audit or rewrite.
**Parked:** dropped or later items, if any.

End with "Go?", plus your one question if you have one. When several experts' priorities conflict, call out the trade-offs first. Change nothing before they answer.

## Their answer

- **"go"** (or yes, do it, ship it): do the plan, nothing more: nothing parked, nothing not in the plan, and no new outside dependencies (tools, vendors, services) unless the plan named them. Then run the proof you named and report the result plainly, including anything that failed.
- **A correction** ("nah, more like..."): redo reply 1 with the change. Don't start the work.
- **"teach me"**: before starting, give 3–7 expert terms (what they said → expert term → why it matters), one pattern borrowed from a neighboring field that solved the same problem and where the analogy breaks, then ask "Go?" again.

## Glossary

If `glossary.md` exists alongside the work, read it first and don't re-explain terms already in it. After the work, offer to add the new terms.

---
Credit: the "other readings" and "what would prove it" ideas are adapted from Lauren Tan's (@poteto) `/reframe` and `/sharpen` skills in pstack (github.com/cursor/plugins).
