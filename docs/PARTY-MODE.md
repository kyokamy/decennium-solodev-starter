# Party Mode — BMAD's multi-agent group discussion

> Party mode is a BMAD workflow that brings all installed BMAD agents into a single conversation. Each agent keeps its persona and expertise; you facilitate (or just listen) as they debate the question.

This starter pre-installs BMAD with party mode available out of the box. No custom council, no extra YAML — what you get is what BMAD ships, and that means you stay in sync with upstream as BMAD evolves.

Source: [bmad-code-org/BMAD-METHOD — party-mode workflow](https://github.com/bmad-code-org/BMAD-METHOD/tree/main/src/modules/core/workflows/party-mode)

---

## Who's in the room

After you run `./setup.sh`, party mode pulls together every BMAD agent installed in your project. With the default install (the `bmm` module + `core`), that's:

- **BMAD Master** — meta-agent, facilitates
- **Analyst** — problem framing, market context
- **PM** — product requirements, scope
- **Architect** — system design, stack choice
- **UX Designer** — flows, interactions
- **Dev** — implementation perspective
- **Tech Writer** — documentation, naming, clarity

Each one keeps its own voice (philosophy, communication style, things it pushes back on) — that's the value of the multi-agent format over a single generalist conversation. Story decomposition and QA in BMAD are handled by skills (`bmad-create-story`, `bmad-qa-generate-e2e-tests`) rather than dedicated agents.

---

## How to convene

In your Claude Code session:

```
> /bmad-master
```

Then, when the BMAD Master menu appears:

```
> PM
```

(or type `party-mode` — the master matches fuzzily.)

You'll see:

```
🎉 PARTY MODE ACTIVATED! 🎉

Welcome [your name]! All BMAD agents are here and ready for a dynamic
group discussion. I've brought together our complete team of experts...
```

From there, ask your question. Agents respond in turn, each from their angle. You arbitrate.

---

## Good convocations

Bad:
```
> What should I build next?
```
(Too vague. Party mode can't help if there's no decision on the table.)

Good:
```
> I'm choosing between two architectures for a side project that tracks
> personal reading habits:
>   (a) Next.js + SQLite on Fly.io — single binary, low ops
>   (b) Astro + Pocketbase on a VPS — even less code
> Constraints: solo, evenings only, < $10/mo, no users yet.
> What are the trade-offs each of you sees?
```

The more concrete the options and the constraints, the better the deliberation.

---

## When to skip party mode

Party mode is great for **multi-angle decisions**. It's overkill for:

- A typo fix
- A clearly-defined story already scoped
- A bug whose fix is a one-liner
- A migration with one obvious answer

For those, just use the relevant single agent (`/dev`, `/architect`, etc.) directly.

---

## Exiting cleanly

Type `DA` (dismiss agent) or `goodbye` to exit party mode. The BMAD Master will produce a short recap before closing — keep it: paste it into your notes or commit it to your project's decision log.

---

## Customizing the agent roster

BMAD's party mode reads from whatever modules you've installed. To change who's in the room:

- **Add an agent** — install another BMAD module via `npx bmad-method install` (industry-specific add-ons exist in the upstream catalog). The new agents appear automatically in the next party-mode session.
- **Remove an agent** — uninstall a module, or trim the manifest BMAD writes during install.
- **Edit an agent's persona** — open the agent's source file in your installed BMAD tree and adjust its persona block. Changes take effect the next time you start a session.

Avoid forking BMAD itself unless you have to — keep customizations in the modules and the manifest, so future BMAD upgrades stay safe.
