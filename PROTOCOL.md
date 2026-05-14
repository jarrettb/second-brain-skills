# Second Brain Skills — Interaction Protocol

This document defines the contract between Second Brain skills and the people who use them. It specifies input formats, audience parameters, output schemas, and how skills chain together.

---

## Universal skill interface

Every skill in this library follows the same invocation pattern:

```
/skill-name [audience?] [raw-material? | --file path]
```

- **audience** (optional) — one of: `PM` | `Researcher` | `Designer` | `Self`
- **raw-material** (optional) — pasted inline or omitted to be prompted
- If either is missing, the skill asks before proceeding

---

## Audience parameters

### PM
**What they need:** A decision they can make, backed by evidence they can cite, in business language.

**They do not need:** Methodology detail, phase language, cluster analysis explanation. They need the *conclusion*, the *evidence*, and the *risk of inaction*.

**Output contract:** [PM Brief Schema](./schemas/pm-brief.md)

```
What we learned        → 1-2 sentences. Business framing. No jargon.
Who it applies to      → Behavioral segment description. Size/impact if known.
Recommended decision   → Specific. Starts with a verb. Evidence-backed.
Risk if no action      → Tied to an observed behavior or real metric. Not hypothetical.
What we still need     → Honest gap statement. One sentence.
```

---

### Researcher
**What they need:** Full methodology transparency — how the data was collected, how segments were derived, what the interaction map shows, what's still unvalidated.

**They do not need:** Business framing. They need to be able to reproduce, critique, or extend the work.

**Output contract:** [Researcher Report Schema](./schemas/researcher-report.md)

```
Phase 1 — Behavioral grounding   → Methods, sample, direct vs. reported observations
Phase 2 — Population segments    → How derived, behavioral descriptors, distinguishing factors
Phase 3 — Interaction/trust map  → Friction points, trust classification (Lee & See), by segment
Phase 4 — Evidence chains        → [Observation] → [Recommendation] with explicit trace
Phase 5 — Validation gaps        → Untested segments, assumed generalizations, next phase
```

---

### Designer
**What they need:** Behavioral archetypes they can design for, the specific interaction point where trust breaks, and the graceful degradation surface — what must work when the system fails.

**They do not need:** Business framing or methodology detail. They need *who* the user is behaviorally and *where* the design must do its hardest work.

**Output contract:** [Designer Brief Schema](./schemas/designer-brief.md)

```
User archetypes           → Behavioral, not demographic. Goal + failure mode per archetype.
Trust bottleneck          → The specific point. Quote or observation if available.
Exception handler         → The user organized around system failure. Required, not edge case.
Graceful degradation      → Specific screens/states/flows that must work under failure conditions.
Interaction recs          → Specific. Each traces to an archetype or observation.
```

---

### Self
**What they need:** Archive-ready artifacts that prove the work happened and what it meant. Usable immediately in a performance review, portfolio, or resume.

**Output contract:** [Self Filing Schema](./schemas/star-story.md)

```
STAR Story         → Situation / Task / Action / Result (with metrics where available)
Resume Bullet      → [Action verb] + [specific outcome or metric] + [context/scale/audience]
Impact Review      → Stakeholder | Decision influenced | Evidence used | Measurable outcome
Filing decision    → DONE / NEEDS MORE DEFINITION (with gap named) / 15-MIN INTERVIEW
```

---

## Input types

Skills accept any of these as raw material:

| Input type | Examples |
|---|---|
| Session notes | Paste from Notion, Apple Notes, a text file |
| Conversation export | Claude/Gemini/ChatGPT conversation paste |
| Observation log | Screen-share notes, interview notes |
| Git log | `git log --since=today --oneline` output |
| Artifact | Research report, slide deck, spec doc |
| Freeform | "Today I did X and found Y" |

If the input is sparse, the skill asks targeted gap questions before generating output.

---

## Phase assessment

Before generating any output, skills assess which phase the material is in:

| Phase signal | What it looks like in raw material |
|---|---|
| **Pre-phase** | Problem statement, hypotheses, desk research |
| **Phase 1** | Observations, quotes, behavioral notes, workaround descriptions |
| **Phase 2** | Groupings, patterns, "some users do X, others do Y" |
| **Phase 3** | Flow maps, friction points, "they abandon here", trust complaints |
| **Phase 4** | Recommendations, design decisions, "we should..." |
| **Phase 5** | Test results, experiment outcomes, validation data |

The skill tells you which phase it detected before asking questions or generating output.

---

## Skill chaining

Skills are designed to chain. Typical flows:

**Research → Report → File:**
```
/reflect              → identifies which cluster is ready to file
/research-report Self → generates STAR story + resume bullet + impact review
```

**Story → Wireframe → Brief:**
```
/wireframe-flow       → generates HTML storyboard from scenario
/research-report Designer → generates designer brief from same material
```

**Raw notes → PM decision:**
```
/research-report PM   → takes session notes, asks 3 gap questions, outputs decision brief
```

---

## Gap questions

When material is insufficient for a target output, skills ask a maximum of five targeted questions. The questions are determined by what's missing for the audience:

**Missing for PM output:**
- What decision does this need to drive?
- What is the business metric at stake?
- Who owns the decision?

**Missing for Researcher output:**
- What methods were used to collect this data?
- What population was covered? What was excluded?
- What hypothesis is being tested or refined?

**Missing for Designer output:**
- What are the primary interaction surfaces?
- What does failure look like from the user's perspective?
- Who are the edge-case users?

**Missing for Self output:**
- What was your specific contribution vs. team contribution?
- What metric moved, or what decision changed, as a result?
- What would you have done differently now?

---

## Output quality checks

Before delivering an output, skills verify:

- [ ] Every recommendation traces to a specific observation (not a best practice)
- [ ] At least one segment is named (not "users" generically)
- [ ] At least one workaround or trust signal is addressed
- [ ] The failure/exception path is represented (not just the happy path)
- [ ] The audience framing is correct (business language for PM, methodology language for Researcher, etc.)

---

## What this protocol is for

This protocol exists so that any collaborator — human or AI agent — can engage with Second Brain skills without needing to ask how the methodology works. The spec is complete enough to drive consistent outputs across different implementations, different skill versions, and different operators.

That is the Design.MD principle applied to research methodology: encode intent completely enough that the downstream agent has no ambiguous inputs.
