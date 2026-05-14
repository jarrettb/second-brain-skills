# Impact Review Sheet Schema

Used by `/research-report Self` for performance reviews, portfolio documentation, and year-end impact summaries.

The impact review sheet is the most compressed artifact in this library. It answers one question per row: **what decision did this research enable, and what was the measurable outcome?** It is designed to be scannable in 60 seconds and defensible in a 30-minute review.

---

## Schema

```markdown
## Impact Review — [Year / Review Period]
Prepared by: [name]   Date: [YYYY-MM-DD]

| Project | Stakeholder | Decision influenced | Evidence used | Measurable outcome |
|---|---|---|---|---|
| [Project name] | [Role/team who decided] | [What they decided, specifically] | [What research or artifact drove the decision] | [What changed — metric, behavior, shipped feature, direction shift] |
| [Project name] | [Role/team] | [Decision] | [Evidence] | [Outcome] |

---

### Notes on unmeasured impact
[Optional. For decisions that changed direction or created IP but don't have a metric yet: describe what would measure success and when that measurement will be available.]
```

---

## Column definitions

**Project:** The initiative or work stream. Short name, no acronyms.

**Stakeholder:** The role or team who made the decision, not who received the research. "Director of Product, Payments" not "the product team."

**Decision influenced:** The specific decision, stated as an action. "Approved split-batch as Q3 priority" not "prioritized the feature." Past tense. Attributed to the stakeholder.

**Evidence used:** What specific artifact or finding drove the decision. "Controlled experiment: 95.94%→97.10% purchase rate at 99% CI" not "user research." If it was a workaround finding that unlocked the decision, name the workaround.

**Measurable outcome:** What actually changed. Metric preferred. If no metric, name a shipped artifact, a direction changed, a team unblocked, a patent filed.

---

## Quality checks

- [ ] Every row has a named stakeholder (not "leadership" or "the team")
- [ ] Every "Decision influenced" starts with a verb and is specific
- [ ] Every "Evidence used" names a specific artifact, experiment, or observation — not a method
- [ ] "Measurable outcome" either has a number or names something concrete that shipped or changed
- [ ] No row is purely activity-based ("I ran 17 interviews" belongs in the STAR story, not here)

---

## Scaling for performance reviews

For a performance review covering a full year, aim for 5–8 rows. More than 8 rows suggests you haven't filtered for impact — add more rows to the STAR story archive instead.

Rows with metrics are more defensible than rows without. If you have a mix, lead with the metric rows.

The "unmeasured impact" section exists for work that created IP (patents, methodology frameworks, skills libraries) or changed strategic direction without a clean metric. Don't leave this blank if it applies — direction changes are often the highest-leverage outcomes.

---

## Relationship to STAR story

The impact review sheet is the summary layer. Each row should correspond to a full STAR story in your archive. If a row can't be traced to a STAR story, either write the STAR story before the review or acknowledge the documentation gap honestly.
