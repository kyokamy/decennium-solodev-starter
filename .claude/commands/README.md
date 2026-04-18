# `.claude/commands/`

This directory is **populated by the BMAD installer** when you run `./setup.sh`. It is intentionally empty in the starter so we don't ship a snapshot that drifts from upstream BMAD.

After `./setup.sh` runs, you will see slash-commands here for:

- `/analyst` — problem framing, market context
- `/pm` — product requirements, scope
- `/architect` — system design, stack, ADRs
- `/ux-designer` — flows, wireframes
- `/dev` — implementation, story-by-story
- `/tech-writer` — documentation, naming, clarity
- `/bmad-master` — meta-agent; runs party-mode and other multi-agent workflows

Plus the BMAD utility commands (`/bmad-help`, `/bmad-brainstorming`, `/bmad-party-mode`, etc.).

The exact list and command names track upstream BMAD — see [bmad-code-org/BMAD-METHOD](https://github.com/bmad-code-org/BMAD-METHOD) for the canonical reference.

If you want to **add custom slash-commands** specific to your project (not BMAD), put them here as `.md` files. They live alongside the BMAD-installed ones without conflict.
