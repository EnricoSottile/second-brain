
Good question — but I want to flag upfront that "skills" as a Cursor feature isn't something I'm certain about. Cursor has **Rules** (`.cursorrules`, `.mdc` files in `.cursor/rules/`), and Anthropic's Claude has a **Skills** system, but a Cursor-native "skills" concept with that name isn't something I can confirm from memory. Let me check what's actually current.

Cercato sul web

Cercato sul web

OK, so Cursor does have a Skills feature now — and interestingly, it can also load skills from `~/.claude/{skills,agents}`. Let me dig into the official docs for how Cursor scopes and loads them, since that's what determines whether overriding is possible.

Cercato sul web

Cercato sul web

Cursor agent skills folder location global project precedence

8 risultati

[

![](https://www.google.com/s2/favicons?sz=64&domain=cursor.com)

Why agents can not see my skills in .cursor/skills folder? - Help - Cursor - Community Forum

forum.cursor.com

](https://forum.cursor.com/t/why-agents-can-not-see-my-skills-in-cursor-skills-folder/158131)[

![](https://www.google.com/s2/favicons?sz=64&domain=medium.com)

Confused About Where to Put Your Agent Skills? | by Dazbo (Darren Lester) | Google Cloud - Community | Medium

medium.com

](https://medium.com/google-cloud/confused-about-where-to-put-your-agent-skills-ea778f3c64f3)[

![](https://www.google.com/s2/favicons?sz=64&domain=warp.dev)

Skills for agents | Warp

docs.warp.dev

](https://docs.warp.dev/agent-platform/capabilities/skills/)[

![](https://www.google.com/s2/favicons?sz=64&domain=agensi.io)

Where Are Cursor Skills Stored? Paths & Structure (2026)

www.agensi.io

](https://www.agensi.io/learn/where-are-cursor-skills-stored)[

![](https://www.google.com/s2/favicons?sz=64&domain=github.com)

[Bug]: The default installation directory for Cursor global skills is incorrect. · Issue #421 · vercel-labs/skills

github.com

](https://github.com/vercel-labs/skills/issues/421)[

![](https://www.google.com/s2/favicons?sz=64&domain=agenticthinking.ai)

How Cursor Finds Skills | Agentic Thinking

agenticthinking.ai

](https://agenticthinking.ai/blog/skill-discovery/)[

![](https://www.google.com/s2/favicons?sz=64&domain=github.com)

.cursor/docs/cursor-skills.md at main · hutchic/.cursor

github.com

](https://github.com/hutchic/.cursor/blob/main/docs/cursor-skills.md)[

![](https://www.google.com/s2/favicons?sz=64&domain=agentpedia.codes)

AGENTS.md Guide: Cross-Tool Rules for Antigravity (2026)

agentpedia.codes

](https://agentpedia.codes/blog/antigravity-agents-md-guide)

Fatto

Good — now I have a clear picture. Let me confirm the priority/override behavior specifically.

Fetched: How Cursor Finds Skills

Fetched: How Cursor Finds Skills

I have everything I need. Here's the honest answer:

### Short answer

Sort of — but not in a clean "inherit and override" sense. Cursor doesn't merge skills the way a config system would. It just looks in several folders and loads whatever `SKILL.md` files it finds. Layering works via folder _priority_ and skill _name_, not field-level overrides.

### How it actually works

Cursor auto-loads skills from these directories:

- `.cursor/skills/` — project
- `.claude/skills/` — project (Claude-compat)
- `.codex/skills/` — project (Claude-compat)
- `~/.cursor/skills/` — global
- `~/.claude/skills/` — global
- `~/.codex/skills/` — global

Project-level takes priority over global. Each skill is a folder; the folder name must match the `name` field in the `SKILL.md` frontmatter.

### What you _can_ do

**1. Shadow a global skill with a project-specific one.** Put your "foundation" skill in `~/.cursor/skills/deploy-app/SKILL.md`, then in a specific repo create `.cursor/skills/deploy-app/SKILL.md` with the same `name`. The project version wins for that repo. This is the closest thing to "override," but it's whole-file replacement, not config merging.

**2. Compose by reference.** Have the project skill `SKILL.md` reference the foundation — e.g., "follow the standard deploy procedure, but use staging-east-2 instead of us-west-1." The agent reads both as separate skills and reconciles them in context. Less brittle than copy-paste, but you're trusting the model to combine them.

**3. Split foundation vs. variant into different skill names.** `deploy-base` globally, `deploy-acme-corp` per project, where the project one says "extends deploy-base with these changes." Clearer than shadowing, but the agent picks based on description matching, so descriptions must steer it correctly.

### What you _can't_ do

- No frontmatter-level merging — you can't define `description` globally and only override `compatibility` locally.
- No explicit `extends:` field in the spec.
- Same-name collisions: behavior across the six directories isn't crisply documented for what happens if both `~/.cursor/skills/foo` and `.cursor/skills/foo` exist. Project should win, but I'd test it in your setup rather than trust it blindly.

### Practical recommendation

For "foundation + custom" patterns, the cleanest approach is composition by reference, not shadowing — keep foundation skills in `~/.cursor/skills/` with stable names, and have project skills in `.cursor/skills/` that explicitly call them out ("Use the `api-design-standards` skill, with these project-specific exceptions: ..."). That way you avoid silent divergence when the foundation skill changes.

If you want, share what your foundation skills are doing and I can sketch a concrete structure.