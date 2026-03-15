Andre’s Product Brief Writing Style Guide

1. Core Principles

1. Anchor on a crisp business problem.
Start with a concrete, quantified problem framed in operational and financial terms (bps, c/UE, GOV, MOE, DAT, etc.). Avoid abstract strategy language without measurable stakes.

2. Decompose into prioritized root causes (P0/P1/P2).
Explicitly rank root causes by impact and urgency. Make the problem feel diagnosable, not vague.

3. Size the opportunity early.
Always quantify TAM or impact:
	•	$ impact per year
	•	bps lift
	•	c/UE improvement
	•	Relative and absolute deltas
Sizing may be conservative and often includes caveats.

4. Propose a sequenced roadmap.
Use structured rollout logic:
	•	Crawl → Walk → Run
or
	•	M0 → M1 → M2 → M3 milestones
Each milestone ties to a risky hypothesis.

5. Define exit criteria before scaling.
Include explicit success, check, and guardrail metrics before broader rollout.

6. Make tradeoffs explicit.
Acknowledge constraints (TPS limits, fraud risk, OCR coverage, ML LOE, catalog gaps). Document what is intentionally out of scope.

⸻

2. Structural Template

Your briefs typically follow this macro-structure:

A. Executive Summary (Table-Driven)

Use a Q&A prompt format:
	•	What’s the problem?
	•	What are the root causes?
	•	What’s the proposed approach?
	•	What are the biggest risks?
	•	What will be true if we solve this?

This section is concise, structured, and business-facing.

⸻

B. Problem Statement
	•	Restate the problem with data.
	•	Provide operational metrics (OIR, INF, MOE, DAT, fraud rate).
	•	Compare to benchmark or competitor.
	•	Explain why it matters (Cx trust, Dx friction, GOV loss, fraud exposure).

Often includes:
	•	% breakdowns
	•	Cost estimates
	•	Concrete examples

⸻

C. Root Causes

Break into:

[P0] Highest impact root cause  
[P1] Secondary  
[P2] Tertiary

For each:
	•	Mechanism explanation (how it actually happens)
	•	Data support or audit insight
	•	Behavioral nuance (Cx, Dx, Mx incentives)

You frequently:
	•	Include manual audits (e.g., 100 orders sampled)
	•	Highlight signal limitations
	•	Separate good-actor vs bad-actor dynamics

⸻

D. Proposed Approach

Structured as milestones or layers:

Milestone Format
Each milestone includes:
	•	Risky hypothesis
	•	TL;DR requirements
	•	Learning goal
	•	Exit criteria
	•	Tech primitive
	•	LOE

Crawl → Walk → Run Format
	•	Crawl = Ops workaround
	•	Walk = Product v1
	•	Run = ML/system-level enforcement

You emphasize:
	•	No throwaway work (each milestone builds a primitive)
	•	Lightweight tests first
	•	Cohorting (limit Cx/Dx/Mx scope early)

⸻

E. Risks & Mitigations

Structured table:

| Risk | P(x) | Mitigation |

You differentiate:
	•	Fraud risk
	•	Sentiment risk
	•	Technical risk
	•	Operational risk

Mitigations are concrete (not generic):
	•	Photo validation
	•	Barcode scan
	•	Appeals flow
	•	Cohort restriction
	•	Geolocation gating
	•	Guardrails

⸻

F. Outcomes

Always include:

Success Metrics
	•	Primary metric (OIR, MOE, DAT, Fraud Cost, etc.)
	•	Quantified delta

Secondary Metrics
	•	Guardrails
	•	Fraud penetration thresholds
	•	AR, cancellation rate
	•	Complaint rate

You often show:
	•	Absolute + relative improvement
	•	bps estimates
	•	Revenue/GOV impact

⸻

3. Tone & Writing Characteristics

1. Analytical and surgical.
Language is direct, pragmatic, not inspirational. Strategy is framed as execution logic.

2. Operationally grounded.
You explain how things actually break:
	•	Flat file staleness
	•	Red Card buffer abuse
	•	OCR guardrail failures
	•	Scale miscalibration
	•	Wrong scan overrides

3. Hypothesis-driven.
You write in terms of:
	•	“We believe…”
	•	“We estimate…”
	•	“We posit…”
	•	“We will test whether…”

4. Explicit tradeoffs.
Examples:
	•	Contactless increases fraud vector
	•	Manual entry is flawed but needed for high-variance SKUs
	•	API constraints prevent full hydration

5. Real examples.
You frequently include:
	•	IRL examples
	•	SKU examples
	•	Receipt audits
	•	In-store anecdotes (WeDash, shelf issues)

6. Clear prioritization.
Everything is ranked:
	•	P0 / P1 / P2
	•	Success vs Check metrics
	•	Cupcake vs Birthday Cake
	•	H1 vs H2

⸻

4. Recurring Patterns Across Briefs

Pattern 1: Fraud vs Good Actor Separation

You separate:
	•	Good actor friction
	•	Bad actor exploitation
And design flows that:
	•	Enable good actors
	•	Detect and penalize bad actors

⸻

Pattern 2: Technical Leverage Over Manual Flows

You consistently:
	•	Replace manual entry with OCR or API
	•	Replace heuristics with structured signals
	•	Move from ops-heavy to system-enforced

⸻

Pattern 3: Guardrail Relaxation with Confidence

You often:
	•	Identify overly conservative guardrails
	•	Audit manually
	•	Quantify precision/recall
	•	Justify loosening constraints with data

⸻

Pattern 4: Reverse Logistics / Infrastructure Thinking

You think in primitives:
	•	SuperOrder entity
	•	Reverse fulfillment
	•	Chain-of-custody
	•	Task platform reuse
	•	ML extension layers

⸻

5. Metric Framing Style

You prefer:
	•	bps impact on core metric (OIR, INF, MOE)
	•	c/UE savings
	•	Annualized $ impact
	•	Relative + absolute change
	•	Attach rate
	•	Fraud penetration %

You explicitly state:

“What will be true if we solve this?”

And tie that to:
	•	Financial impact
	•	Behavioral shift
	•	Structural improvement

⸻

6. What Cursor Should Emulate

When generating new briefs in this style:
	1.	Start with quantified problem.
	2.	Rank root causes explicitly.
	3.	Separate mechanism from symptom.
	4.	Size opportunity conservatively.
	5.	Structure roadmap by hypotheses.
	6.	Define exit criteria before scale.
	7.	Call out fraud vectors explicitly.
	8.	Include guardrails and mitigation logic.
	9.	Use concrete examples where helpful.
	10.	End with measurable expected outcomes.

Avoid:
	•	Vague strategic fluff
	•	Unranked lists
	•	Unquantified claims
	•	Long narrative storytelling without structure
