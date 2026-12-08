# Executive communication — class-aware framework

Distilled from the practitioner sources below. Use the artifact's job, not the audience,
to choose the opening.

## Core shift

Executives do not need methodology first. They need the artifact's outcome first:

- **Decision report:** recommendation or routing call and rationale.
- **Diagnostic:** strongest supported insight and unresolved question.
- **Monitor:** status, comparison/threshold, and exceptions.

Then show the minimum evidence; keep method in the appendix.

## Lead

Target 30–45 seconds spoken or ≤120 words. The first `@markdown` or `@narrative` block
contains:

1. Takeaway title: `[metric] + [direction/comparison] + [supported driver or scope]`.
2. What the artifact covers.
3. Why it matters now.
4. Class outcome:
   - decision = action + rationale; cost/impact only when material;
   - diagnostic = supported insight + unresolved question;
   - monitor = status + threshold + exceptions.
5. One line: source · period · main caveat.

In a decision report, state the decision rather than adding an "ask today" line. Do not
invent an owner/timeline table for any class.
Use query-backed `@narrative` whenever calculated prose must stay synchronized with SQL.

## Evidence

- Pick only evidence that supports the class outcome.
- Decision reports and diagnostics use one primary visual per claim; another visual must
  answer a distinct sub-question rather than repeat the evidence.
- Captions add interpretation, uncertainty, or response—not a transcription of values.
- Monitors optimize for repeated scanning: status, trajectory, exceptions, data health.
- Address only objections the user expects, inside the relevant evidence section.
- Translate jargon when it changes interpretation.
- Put interpretation-critical definitions beside the visual; keep the complete glossary,
  method, and backup detail in the appendix.
- Connect percentages to money/units only when that translation is decision-relevant.

## Dashboard vs static narrative

Default to `format: dashboard`. Use `format: narrative` only when the user asks for a
memo, static document, or print-style output. Artifact class and rendering format are
independent: a one-time decision can still be a dashboard; a monitor is normally a
dashboard.

## Common mistakes

- Context or method before the class outcome.
- Decision report with no recommendation; diagnostic with no supported insight; monitor
  with no threshold/exception context.
- More than one message per visual.
- Numbers with no reference point.
- Recommendation with invented ROI or no rationale.
- Reader unclear on the intended decision, investigation, or monitor response.

## Sources

- datastorycoach.ai — “Presenting Data to Executives & Stakeholders” and “The Executive Summary Slide”
- visora.co — “How to Present Complex Data to Executives”
- sigmacomputing.com — “Stakeholder Data Communication”
- FT Visual Vocabulary + Flourish / Highcharts chart-choice guides
