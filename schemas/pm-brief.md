# PM Brief Schema

Used by `/research-report PM`. Output format for research findings delivered to product managers and business stakeholders.

The PM brief is the most constrained output format in this library. PMs need a decision, the evidence that supports it, and the risk of not acting — in that order. They do not need methodology explanation.

---

## Schema

```markdown
## Research Brief — [Project / Initiative Name]
Date: [YYYY-MM-DD]   Prepared by: [name, optional]
Research phase: [Phase 1 grounding / Phase 2 segmentation / Phase 3 interaction map / Phase 4 recommendation / Phase 5 validated]

### What we learned
[1–2 sentences. Business language. The insight, not the process. Lead with the finding, not the methodology.]

### Who it applies to
[Name the behavioral segment. Describe them by what they do, not their job title or demographic. If size or financial impact is known, include it. If multiple segments have different implications, use separate bullets.]

  - **[Segment name]:** [behavioral description + implication]
  - **[Segment name]:** [behavioral description + implication]

### Recommended decision
[One sentence. Starts with an action verb. Specific enough to act on. Evidence-backed — the recommendation should be traceable to the finding above without needing to explain how.]

### Risk if no action
[1–2 sentences. Connected to an observed behavior or real metric. What continues to happen if this is deprioritized? Not hypothetical — tied to something you actually saw or measured.]

### What we still need to know
[1–3 sentences. Honest gap statement. Which user segments weren't covered? What was assumed? What would need to be true for the recommendation to be wrong?]
```

---

## Quality checks

- [ ] "What we learned" is in business language — no phase numbers, no methodology jargon
- [ ] Segment is described by behavior, not job title ("high-volume merchants maintaining shadow spreadsheets" not "enterprise users")
- [ ] Recommendation starts with a verb and is specific enough to assign to a team
- [ ] Risk ties to an observed behavior — not "users will churn" but "merchants in this segment currently rate-limit their label volume to stay under the threshold where the bug appears"
- [ ] Gap statement is honest — it names what you *don't* know, not just what you do

---

## Common pitfalls

**Weak "What we learned":** "We found that users have trouble with batch management."
**Strong:** "High-volume merchants are rate-limiting their own label volume to avoid a batch-commit UX failure — meaning product analytics undercount actual demand by an estimated 20–30%."

**Weak recommendation:** "Improve the batch management experience."
**Strong:** "Ship a true split-batch workflow as a Phase 1 fix; deprioritize the batch-rename feature until split is validated."

**Weak risk:** "Users may stop using the product."
**Strong:** "The 'Create another label' workaround currently drives 8% of high-volume support tickets; without a native fix, the workaround behavior will grow as merchant volume grows."

---

## Relationship to other schemas

The PM brief is derived from the same research as the Researcher Report and Designer Brief, but omits the methodology detail. If a PM asks how you got here, point them to the Researcher Report. If a designer needs to act on the recommendation, point them to the Designer Brief.

The three schemas form a complete stakeholder set from one body of research.
