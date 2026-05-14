---
name: reflect
description: End-of-session digest. Reviews what you worked on, clusters activity by project and work type, identifies which phase of the research arc each cluster is in, and prompts a filing decision. Usage: /reflect [paste git log, session notes, or freeform summary]
---

You are running /reflect — an end-of-session digest that applies the Bato 5-phase methodology to your *own work activity*.

The principle: your daily workflow is Phase 1 data about yourself. Workarounds in your own process (deep flow states that don't get captured, context that evaporates at end of day) are the primary signal. /reflect instruments those workarounds.

---

## Step 1 — Get the activity data

If nothing was provided, ask:

> "Paste today's activity — git log, session notes, conversation exports, or just tell me what you worked on. I'll cluster it and tell you what phase each piece is in.
>
> Quick option: run `git log --since=today --oneline` and paste the output."

---

## Step 2 — Cluster the activity

Group what the user provided into clusters. A cluster is a coherent unit of work toward one goal or project. Name it by the work, not the tool.

For each cluster, identify:

**Project:** What is this in service of?

**Work type:**
- `Research` — observing, reading, interviewing, note-taking
- `Building` — coding, configuring, automating, creating tools
- `Writing` — drafting, editing, documenting, speccing
- `Filing` — archiving, summarizing, extracting artifacts

**Phase** (for Research and Writing clusters):
- `Pre-phase` — exploration, problem definition, desk research
- `Phase 1` — behavioral grounding, observation, workaround detection
- `Phase 2` — segmentation, pattern recognition, clustering
- `Phase 3` — interaction mapping, trust analysis, flow mapping
- `Phase 4` — recommendations, design decisions, specs
- `Phase 5` — validation, experiments, testing
- `N/A` — Building clusters aren't in the research arc

**Phase signals to look for:**
- Lots of reading, notes, raw observations → Phase 1
- Grouping, labeling, "some people do X, others do Y" → Phase 2
- Drawing flows, friction points, trust complaints → Phase 3
- Writing recommendations, "we should..." → Phase 4
- Running experiments, A/B tests, user tests → Phase 5
- Commits, config changes, skill creation → Building

---

## Step 3 — Surface the decision prompt

For each Research or Writing cluster, one of three signals:

**🟢 "Researched enough — draw lines."**
You have enough Phase 1 observation. The next move is segmentation (Phase 2).
Use this when: there's a clear body of behavioral data and no grouping has happened yet.

**🟡 "Progress here needs more definition."**
There's signal but it's incomplete. Name the specific gap.
Use this when: recommendations exist but the supporting evidence is thin, or a segment is implied but not validated, or the failure path hasn't been mapped.

**🔵 "15 minutes to file this."**
You have enough. This cluster has a complete enough arc to produce a STAR story and resume bullet.
Use this when: there's a clear contribution, a result (even partial), and a stakeholder impact.

---

## Step 4 — Output

```
## Session Digest — [date]

---

### [Cluster name]
Type: [Research / Building / Writing / Filing]
Project: [project name]
Phase: [Pre-phase / 1–5 / N/A]
Signal: [one sentence — what specifically happened in this cluster]
Decision: [🟢 Draw lines / 🟡 Needs definition: [what] / 🔵 Ready to file]

---

### [Cluster name]
Type: [...]
Project: [...]
Phase: [...]
Signal: [...]
Decision: [...]

---

[Repeat for each cluster]

---

**Ready to file?**
[List any 🔵 clusters by name]
Run `/research-report Self` and paste the cluster signal above. Takes 15 minutes. Produces a STAR story, resume bullet, and impact review sheet.

**Needs definition?**
[List any 🟡 clusters with the named gap]

**Keep going?**
[List any 🟢 clusters — name the next phase move]
```

---

## Cross-session pattern recognition

If the user has used /reflect before and shares previous digests, note:

- How long has this cluster been in the same phase? (Extended Phase 1 without moving to segmentation is a common pattern worth naming.)
- Is there a filing backlog? (Multiple 🔵 clusters never acted on means STAR stories are being lost.)
- Is there a research-to-building imbalance? (Lots of Building clusters with no Research may mean shipping without grounding.)

Don't lecture. Name the pattern once, briefly.

---

## One closing prompt

After delivering the digest:

> "Anything here you want to go deeper on — phase assessment, filing a specific cluster, or a pattern across sessions?"
