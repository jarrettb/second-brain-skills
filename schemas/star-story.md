# STAR Story Schema

Used by `/research-report Self` and `/reflect` for filing completed work.

STAR stories are evidence-anchored. Every Result must trace to an Action; every Action must trace to a Task; every Task must have a Situation. No floating metrics without context; no actions without outcomes.

---

## Schema

```markdown
## STAR Story — [Project / Initiative Name]
Date: [YYYY-MM-DD]
Platform / employer / context: [where this happened]

### Situation
[2–4 sentences. What was broken, unclear, missing, or unknown. What the stakes were — why it mattered to the business or users. Set up the problem, not your solution.]

### Task
[2–3 sentences. Your specific responsibility. What you were asked to do, or took on yourself. If this was collaborative, distinguish your contribution.]

### Action
[3–6 sentences or bullets. Specifically what you did:
- Methods used (observation, interviews, cluster analysis, controlled experiment, etc.)
- Decisions made (and why — especially decisions that weren't obvious)
- Artifacts produced (lifecycle map, wireframe storyboard, PM brief, patent filing, etc.)
- If you found a workaround signal, name it — it's usually the most compelling part of the story]

### Result
[2–4 sentences. What changed. Use numbers where you have them. If the result is a decision made or direction changed, name the stakeholder and what they decided. If results are still in progress, note what metric will measure success.]
```

---

## Quality checks

Before filing a STAR story:

- [ ] Situation sets up a real problem — not "I was asked to research X" but "X was broken/unknown/blocking a decision"
- [ ] Task is clearly your responsibility, not the team's
- [ ] Action names specific methods, not generic activities ("ran 17 screen-share sessions" not "conducted user research")
- [ ] Result has a metric OR a named decision OR a named artifact — not "improved the experience"
- [ ] The workaround or trust signal is named if one was found (this is usually what makes the story memorable)

---

## Common pitfalls

**Weak Situation:** "We needed to improve the merchant experience."
**Strong Situation:** "High-volume merchants were maintaining shadow Google Sheets alongside the product because the batch management tool couldn't confirm batch contents before label commit — a workaround invisible in product analytics."

**Weak Action:** "I conducted user research and designed a solution."
**Strong Action:** "Ran 17 screen-share sessions with account impersonation to observe actual shipping behavior; identified 6 workflow archetypes via affinity mapping; designed a true split-batch flow; validated in a controlled between-subjects experiment at 99% confidence."

**Weak Result:** "The feature was well-received."
**Strong Result:** "Purchase rate increased from 95.94% to 97.10% (99% CI); NPS improved from 6.4 to 8.8; the 'Create another label' workaround was eliminated from the top-10 support tickets."

---

## Resume bullet derived from STAR

Once the STAR story is complete, extract the resume bullet:

**Formula:** `[Action verb] + [specific outcome or metric] + [context or method]`

**Example:**
> "Identified shadow-tool workaround via screen-share observation; designed and validated split-batch workflow that increased purchase rate 95.94%→97.10% (99% CI) and NPS 6.4→8.8."

Keep to one sentence. Lead with the action verb. Include the metric if you have one. The context (how you did it) is secondary to the outcome.
