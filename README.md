# Second Brain Skills

**A methodology runtime for human factors–grounded product research.**

Built by [Jarrett Bato](https://github.com/jarrettb) — MS Human Factors (UW), BS IEOR (UC Berkeley). Principal-level product researcher across Amazon, Shippo, and Compass.

These skills encode a [five-phase HF/UX research methodology](./METHODOLOGY.md) extracted from sixteen years of work. They run inside [Claude Code](https://claude.ai/code) and [Claude Cowork](https://claude.ai) as slash commands.

---

## What this is

Most research toolkits are templates. This is a **methodology runtime** — skills that apply a consistent analytical lens to raw material and produce the right artifact for the right audience.

The methodology: ground in behavioral reality → segment the population → map interaction points → anchor recommendations in evidence → validate against the full population. Every skill runs this arc.

The key principle: **workarounds are the primary diagnostic signal.** Shadow spreadsheets, manual hacks, and "create another label" workarounds reveal what the system can't do that users need. Every skill surfaces them.

---

## Skills

| Skill | Input | Output |
|---|---|---|
| [`/research-report`](./skills/research-report.md) | Raw research material | PM brief, Researcher report, Designer brief, or STAR story + resume bullet + impact review (Self) |
| [`/wireframe-flow`](./skills/wireframe-flow.md) | User story or scenario | Self-contained HTML wireframe storyboard (happy path + failure flows) |
| [`/reflect`](./skills/reflect.md) | Git log, session notes, or freeform | Session digest — clusters activity by phase, prompts filing decisions |

---

## Interaction protocol

Each skill accepts an **audience** parameter that adapts the output format without changing the underlying methodology.

| Audience | They need | Output format |
|---|---|---|
| **PM** | A decision, evidence-backed, business-framed | What we learned · Who it applies to · Recommended decision · Risk · Gaps |
| **Researcher** | Methodology, segments, interaction map, validation gaps | Phase-by-phase report with trust bottleneck analysis |
| **Designer** | Archetypes, trust bottlenecks, graceful degradation surfaces | Behavioral archetypes · Trust map · Exception handler · Interaction recs |
| **Self** | Archive-ready artifacts | STAR story · Resume bullet · Impact review sheet · Filing recommendation |

Full schema definitions are in [`/schemas`](./schemas/).

---

## Installation

Skills are Claude Code [slash commands](https://docs.anthropic.com/en/docs/claude-code/slash-commands). Copy them to your commands directory and they become available as `/research-report`, `/wireframe-flow`, and `/reflect`.

**One-line install (all skills):**
```bash
curl -fsSL https://raw.githubusercontent.com/jarrettb/second-brain-skills/main/install.sh | bash
```

**Manual install:**
```bash
# Global (available in all projects)
cp skills/*.md ~/.claude/commands/

# Project-only
mkdir -p .claude/commands
cp skills/*.md .claude/commands/
```

**Verify:**
```
/research-report
```
You should be prompted to paste raw material and select an audience.

---

## Quick start

**Turn a research session into a PM brief:**
```
/research-report PM

[paste session notes, observations, or conversation export]
```

**Generate a wireframe from a user story:**
```
/wireframe-flow

As a high-volume merchant, I need to split a batch into two separate shipments
because my carrier changes after I've already scanned labels.
```

**End-of-day digest:**
```
/reflect

[paste: git log --since=today --oneline]
```

---

## Output examples

### `/research-report Self` → STAR story
> **Situation:** High-volume merchants at Shippo were using "Create another label" as a workaround to split batches — a behavior invisible in product analytics.
> **Task:** Identify the root cause and design a solution that eliminated the workaround without disrupting existing batch workflows.
> **Action:** Ran 17 screen-share sessions with account impersonation to observe actual behavior; identified 6 workflow archetypes via affinity mapping; designed and validated a true split-batch workflow in a controlled between-subjects experiment.
> **Result:** Purchase rate increased 95.94% → 97.10% (99% confidence interval); NPS 6.4 → 8.8.

### `/wireframe-flow` → HTML storyboard
A self-contained HTML file with numbered screens, happy path, failure/recovery path, and trust bottleneck annotations. Open directly in a browser, share with stakeholders, or hand to an engineering agent as a spec.

---

## Methodology

The full five-phase framework is in [`METHODOLOGY.md`](./METHODOLOGY.md). The interaction protocol and output schemas are in [`PROTOCOL.md`](./PROTOCOL.md) and [`/schemas`](./schemas/).

---

## The vision

These skills are the public interface of [Second Brain](https://github.com/jarrettb/second-brain) — a private, local AI knowledge system. The skills are shareable because they encode the *approach*, not the *data*. Anyone can use `/research-report` without accessing Jarrett's private knowledge base.

The goal: **Design.MD for research methodology** — a spec complete enough that any collaborator or AI agent can engage with your work without needing to ask how you think.

---

## Contributing

Skills follow the [Claude Code command format](https://docs.anthropic.com/en/docs/claude-code/slash-commands): a Markdown file with YAML frontmatter (`name`, `description`) and a prompt body.

To contribute a skill:
1. Fork and create a `skills/your-skill-name.md` file
2. Add an entry to the skills table above
3. Open a PR with a one-paragraph description of what problem it solves

Skills that add new methodology phases, output formats, or audience types are most welcome.

---

## License

MIT — use freely, no warranty. If you build on this methodology, a reference back is appreciated but not required.
