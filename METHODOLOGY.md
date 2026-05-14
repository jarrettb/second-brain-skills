# The Bato Research Methodology

*Extracted from academic and professional work, 2010–2026.*
*MS Human Factors, HCDE – University of Washington | BS IEOR – UC Berkeley*

This document is the canonical reference for all skills in this repository. Skills cite this framework. AI agents running these skills apply it. Human contributors extend it.

---

## Core orientation

A single methodological signature runs across sixteen years of work — from physical ergonomics to vehicle automation to enterprise software to multi-role ecosystems. It is not a rigid protocol but a consistent orientation:

> Begin with the physical or behavioral reality of how people actually interact with a system. Segment that population into meaningful clusters using empirical evidence. Translate those clusters into design recommendations that respect the constraints of the real operating environment.

The methodology has five phases. They are not always sequential, but the logic is always present.

---

## The Five Phases

### Phase 1 — Ground in Behavioral Reality

**Core principle:** Before designing anything, study how people actually interact with the system in situ. Don't start with what the system is supposed to do — start with what the human body and mind are actually doing.

**Methods:** Contextual inquiry, screen-sharing observation, account impersonation walkthroughs, mailed surveys to identified users (e.g., VIN cross-referenced with DOL records), anthropometric measurement, direct behavioral observation.

**Primary signal:** What people *do*, not what they *say*. Workarounds are the most diagnostic data source. Shadow spreadsheets, manual hacks, and feature misuse reveal unmet needs that quantitative dashboards cannot see.

**What to look for:**
- Workarounds and compensatory behaviors
- Discrepancy between stated behavior and observed behavior
- Physical or cognitive constraints the system ignores
- The "exception handler" — users whose entire workflow is organized around system failure

**Applied examples:**
- 17 screen-share sessions with account impersonation to observe actual merchant behavior (Shippo)
- 80+ open-ended free-response answers from ACC vehicle owners describing system problems in their own words
- Contextual inquiry with ML research scientists discovering they cycle within stages rather than march linearly (Amazon Sensai/SAIF)
- Screen-by-screen customer journey mapping through actual authentication flows, annotated for physical device constraints (Teska Deck, Amazon Payments)

---

### Phase 2 — Population Segmentation Through Clustering

**Core principle:** Users are not monolithic. Use quantitative or structured qualitative methods to discover the natural groupings within the population, then describe those groups in terms that drive design decisions.

**Methods:** Hierarchical cluster analysis (Ward's method), affinity mapping, multinomial logistic regression, anthropometric percentile banding, stratified sampling, financial impact modeling by segment.

**Primary signal:** Behavioral differences that predict different design needs. Segmentation is always empirically derived — never assumed from job titles, demographics, or stakeholder assertions.

**What to look for:**
- Users doing the same task with meaningfully different approaches
- Environmental context creating different populations (urban vs. rural; large vs. small brokerage)
- Role labels that don't map to actual behavior (145 brokerage roles → 7 job-to-be-done clusters)
- The "Agency == Orchestra" pattern: similar roles with different skill levels requiring different design surfaces

**Applied examples:**
- Ward's hierarchical cluster analysis yielding 3 ACC driver archetypes: Overzealous, Neutral, Indifferent (ACC thesis)
- 6 shipping workflow archetypes via affinity mapping: one-by-one's, list builders, cross-checkers, exception handlers, bulk editors, multiple-batches operators (Shippo)
- 145 brokerage roles → 11 functional clusters → 7 JTBD (Compass)
- EU customer segments by country, Prime status, subscription type, and payment method with financial impact modeled per segment (Amazon Payments)

---

### Phase 3 — Interface and Interaction Mapping

**Core principle:** Map the specific points where human and system meet — controls, feedback, information flows — and identify where friction, error, or trust breakdown occurs at each point.

**Framework:** Lee & See (2004) Automation Reliance framework is the primary trust lens:
- **Misuse** — user is unaware of system limitations; overtrusts
- **Disuse** — user rejects automation due to prior failures or perceived unpredictability
- **Appropriate Reliance** — user has accurate mental model; predictability + feedback calibrate trust correctly

Trust is not a soft concept. It is a measurable design variable with a theoretical foundation in automation research.

**What to look for:**
- Where users abandon, override, or work around the system (trust breakdown)
- Latency, redirect confusion, or ambiguous feedback (friction)
- The calibration gap: discrepancy between system confidence and user confidence
- Multi-party chains where failure at any node breaks the whole flow
- Physical constraints annotated into digital flows (viewport, device fold, thermal printer ergonomics)

**Applied examples:**
- 7-stage ML lifecycle map (MLL1–MLL7) with cycling bands; trust bottlenecked on calibration feedback (Amazon Sensai/SAIF)
- Multi-party authentication chain mapped with latency identified at 8+ seconds and redirect confusion as primary friction (EU MFA Program, Amazon Payments)
- Search, filter, and batch identity as trust bottlenecks; shadow Google Sheets as the workaround signal (Shippo)
- Millisecond-level animation timing (0ms → 150ms → 650ms) for file tree interaction — biomechanical attention applied to digital mechanics (Vertafore)

---

### Phase 4 — Design Recommendations Anchored in Evidence

**Core principle:** Every design recommendation traces back to a specific finding. Recommendations are constrained by the physical, cognitive, and contextual realities discovered in earlier phases. No best-practice assumptions.

**Structure:** Each recommendation follows a chain:
> *"Because we observed [specific behavior/finding], we recommend [specific design decision] for [specific segment]."*

**What to produce:**
- Cluster-specific recommendations (not one-size solutions)
- Phased implementation where regulatory, technical, or adoption constraints exist
- Graceful degradation design: what happens when the system fails?
- The happy path AND the failure/retry path as first-class design surfaces

**Applied examples:**
- True split-batch workflow replacing the "Create another label" hack — derived directly from 6 workflow archetypes (Shippo)
- Cluster-specific ACC recommendations: Overzealous group needs better system limitations feedback; Indifferent group benefits from graduated onboarding (ACC thesis)
- Phased EU MFA mitigation: grandfathering existing Prime subscribers, mobile phone collection campaign (11% → 75% verified), biometrics as long-term path — four workstreams each tied to financial projections (Amazon Payments)
- Patented confidence-calibration step turning silent scientist behavior into trainable signal (Amazon Sensai/SAIF)

---

### Phase 5 — Validation and Iterative Refinement

**Core principle:** Test recommendations against real users before committing. Use the segmentation from Phase 2 to ensure validation covers the population's diversity. Use the trust framework from Phase 3 to measure whether appropriate reliance improved.

**Methods:** Controlled between-subjects experiments, usability testing (lo/hi-fi), comprehension testing, behavioral analytics, click heatmaps, bootstrap confidence intervals, leadership review as pre-implementation critique artifact.

**What to produce:**
- Evidence of which segments were validated and which weren't
- Honest gap statement: what's still assumed?
- Quantified outcomes where possible

**Applied examples:**
- Controlled between-subjects experiment: 95.94% → 97.10% purchase rate (99% CI); NPS 6.4 → 8.8 (Shippo)
- Bootstrap confidence intervals resolving ambiguous group differences in multinomial logistic regression (ACC thesis)
- Transaction Risk Analysis measuring net effectiveness rates (72–50% across EU); GTM experiments on Prime sign-up page (Amazon Payments)
- Comprehension testing on warning copy; iterative usability testing on lo/hi-fi prototypes (Compass)

---

## Six Signature Characteristics

Beyond the phase structure, these qualities distinguish this methodology from generic UX research:

### 1. Anthropometric and biomechanical thinking applied to digital interfaces
Physical constraints never leave the frame, even when the interface is entirely digital. Finger breadth and wrist ROM in keyboard design. Cognitive load during ACC automation. iPhone 6 device fold annotation in a payment flow. Millisecond-level animation timing. Thermal printer ergonomics in a design system. The body is always in the room.

### 2. The workaround as primary signal
How people actually work is more diagnostic than how they describe their ideal. Workarounds reveal the gap between what the system provides and what users need — a gap that surveys and interviews cannot see. Surface them first; they often drive the entire Phase 4 recommendation.

### 3. Statistical rigor in user segmentation
Segmentation is empirically derived, not assumed. Formal cluster analysis with validation statistics (Ward's method, Pseudo-F, Normalized Gamma). Financial modeling by country, subscription type, and Prime status. Structured qualitative equivalents when quantitative methods aren't available. The average user never exists.

### 4. Context-dependent design — no universal solutions
Iowa and Washington ACC drivers differ because of environmental context. EU countries require different MFA rollout strategies. Brokerages segment by size. Merchants have six workflow archetypes. Design for the operating context, not the average.

### 5. Human-machine trust as a measurable design variable
Trust is traceable to a specific theoretical foundation: Lee & See (2004). Misuse, Disuse, Appropriate Reliance. This framework runs from the ACC thesis (2011) through every subsequent engagement — calibration gaps at Amazon, shadow spreadsheets at Shippo, comprehension testing at Compass. Measure it; don't assume it.

### 6. Design for uncertainty and graceful degradation
Systems fail. The design must accommodate failure, not pretend it doesn't exist. Error states and retry paths are first-class design surfaces. The exception handler archetype — the user whose workflow is organized around system failure — is a required segment, not an edge case.

---

## Methodological evolution

| Era | Balance | Characteristic |
|---|---|---|
| 2010–2011 | Statistical-first | Cluster analysis, logistic regression, anthropometric percentiles. Qualitative data collected but not formally analyzed. |
| 2011–2015 | Practitioner translation | Five-phase compressed into commercial workflow. Multi-role ecosystem thinking emerges. Validation shifts from statistical to conversational. |
| 2015–2021 | Systems scale | Methodology operates at multiple altitudes simultaneously: screen-level, program-level, multi-year strategy. Qualitative signal becomes as important as quantitative. |
| 2021–2026 | Qualitative-led, quantitatively validated | Primary research begins qualitative; quantitative used for validation. Workaround-as-primary-signal explicitly articulated. |

The evolution is not a departure. It is the methodology maturing — the same orientation applied with greater precision about which methods fit which questions.

---

## Reference

Bato, J.A. & Boyle, L.N. (2011). Adaptive cruise control: user differences in urban and rural environments. *Proceedings of the Human Factors and Ergonomics Society Annual Meeting.*

Lee, J.D. & See, K.A. (2004). Trust in automation: designing for appropriate reliance. *Human Factors, 46*(1), 50–80.
