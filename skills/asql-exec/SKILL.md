---
name: asql-exec
description: Use when building or reviewing an asql report for an executive or stakeholder audience — decision reports, diagnostics, recurring monitors, board/QBR material, "present these numbers to leadership", "make this dashboard exec-ready", or reviewing an existing .sql report before it goes to a decision-maker. Adds an artifact-class workflow, reader contract, and a review gate that challenges buried leads, unsupported or untraceable numbers, inconsistencies, metric traps, and bad charts. Layers on top of the `asql` skill, which handles all asql syntax and mechanics.
---

# Executive & Stakeholder Reports with asql

## Purpose

The base `asql` skill owns syntax and rendering mechanics. This skill matches the
artifact to the stakeholder job: decide, diagnose, or monitor. The class-specific outcome
comes first, numbers agree everywhere and trace to a query, and every visual changes what
the reader understands, decides, or notices.

**Load the `asql` skill too.** This skill never restates `-- @` block syntax, chart-intent
names, column-naming conventions, build/preview commands, or error triage — get those from
`asql`'s `SKILL.md` and `reference.md`.

## Workflow

1. **Classify first** — decision report, diagnostic, or monitor. Audience alone does not
   make every artifact a decision memo.
2. **Clarify** — the class-specific questions and the analysis gates below.
3. **Structure** — use the matching contract below; default to a dashboard.
4. **Draft** — keep warehouse-backed reports on live SQL against the canonical source.
5. **Review** — run `references/review-checklist.md`; state problems before changing
   another person's SQL.
6. **Verify** — build, inspect the rendered output, and accept zero diagnostic cards.

## Classify and clarify

- **Decision report:** supports a choice or action now.
- **Diagnostic:** establishes what happened or where it is concentrated; evidence may
  not support an action yet.
- **Monitor:** repeatedly shows status, thresholds, and exceptions.

Ask one question at a time:

1. Who is the audience and what job will they do with the artifact?
2. What is the class-specific outcome?
   - Decision: recommendation or routing call and rationale. Ask cost/expected impact
     only for an intervention or investment; never invent ROI for investigation routing.
   - Diagnostic: question and evidence threshold. Explicit "no recommendation yet" is
     valid.
   - Monitor: signals, comparison/threshold, alert condition, and response owner.
3. What is the reading time?
4. What objections do they expect? Address named objections in the relevant evidence
   section; do not create a generic objection section.
5. What are the canonical source, metric definitions, grain, and primary contrast?

**Analysis gates** — settle these before production SQL (exploration queries are fine):

- **Grain:** what one row of each important query represents. Joins that change it are
  the most common source of wrong numbers.
- **Metric definitions before calculating:** numerator, denominator, population, window,
  unit. For a rate, say whether it is a ratio of totals or an average of ratios.
- **Canonical source:** query it directly when one exists — no CSV extracts or Python glue
  merely to assemble the report.
- **One primary contrast:** the single comparison that answers the question. Other
  windows or baselines are labelled as sensitivities, not competing headlines.

Before drafting, write down the reader contract: one takeaway/status, intended response,
population, denominator, window, primary contrast, and unresolved uncertainty. A reader
should not need to decode an acronym or infer any of these from methodology.

Defaults: `format: dashboard`; no KPI grid unless requested; exactly one appendix. A
monitor may use a single status KPI when it is the smallest useful status signal.

## Hard rules

- **Never fabricate a number.** Every figure in a title, subtitle, or prose traces to a
  query in the report. If a draft needs a number you don't have, write `[X]` and ask —
  never an "illustrative" value. Put calculated values in a one-row `@narrative`, so the
  number is a query result rather than typed text.
- **Every rate shows its denominator** — n in the subtitle, a volume column in the table,
  or a volume series beside the rate. A rate can "improve" because its denominator shrank.
- **Causal verbs need a causal design.** "Drove", "caused", "lifted" require an experiment
  or a stated identification strategy; otherwise write "coincided with" or "is associated
  with", and say what remains unresolved.
- **Freshness is visible.** Set `date-range:` and a `refreshed-at: = MAX(<date col>) FROM
  <setup view>` expression on the `@report`, so the data-through date is a query result.

## Structure contracts

| Class | Lead | Body | End |
|---|---|---|---|
| Decision report | What · why · decision/recommendation | 2–4 claims; one primary visual each | One appendix |
| Diagnostic | Strongest supported insight · why it matters · unresolved question | 2–4 claims; one primary visual each; no recommendation required | One appendix |
| Monitor | Current status · comparison/threshold · exceptions | Trajectory, exceptions, and data health; optimize for repeated scanning | One appendix |

For decision reports and diagnostics, the lead is ≤120 words and each claim body is ≤2
sentences. Each claim gets one primary visual; add another only when it answers a distinct
sub-question. Adjacent prose interprets the evidence rather than transcribing its labels.
Use `@narrative` when prose contains calculated values, dates, statuses, or conclusions
that must stay synchronized with SQL; its query returns one row and every template key
resolves. Use `@markdown` for static prose. The first prose block is the lead.

Write the title last. It must match the actual population and grain; do not call an
account-created-to-submit page a full prospect funnel. Decision and diagnostic titles
state the supported takeaway; monitor titles state the monitored metric and scope (a
recurring page should not manufacture a new finding each week). Across the title,
subtitle, axes, legend, and one short footnote, every card identifies its population,
measure, denominator, unit, window, and comparison/reference when applicable. Expand
reader-facing acronyms.

The appendix is one `@section`, `collapsible: true`; dashboard appendices use
`layout: tabs`. Put the complete glossary, methodology, as-of dates, backup tables, and
limitations there. Put interpretation-critical definitions—zero/reference meaning,
denominator, comparison roles, maturity rule, counterfactual assumption, and non-causal
limit—beside the visual where they are needed. Start decision reports and diagnostics from
`references/report-template.sql`; monitors use status → trajectory → exceptions → data
health → appendix.

## Chart defaults

Use `references/intention-cheatsheet.md`.

- `trend` when the question is change over time; switch intent when it is not.
- Rate/percentage trends explicitly use `y-zero: false` so movement remains visible.
  State units and comparison context; add `ci:` intervals or `target:` lines when
  material. Counts, volumes, and bars remain zero-based.
- `comparison`, `ranking`, and `deviation` use `labels: true`; stacked bars also use
  `show-total: true`. `funnel` and `waterfall` reject `labels`.
- Avoid pie charts; use a sorted bar.
- Two series on very different scales: index both to 100 at a shared start before reaching
  for a dual-axis `combo`, and never use `combo` to imply one causes the other.
- KPI grids are optional and requested. A single monitor status KPI is allowed when
  useful; every KPI has a delta or target.

## Review gate

For each hit: state it, locate it, propose the fix, and tag its severity. Report the most
severe first. If the user keeps it, note the risk once.

- **Critical** — an untraceable or invented number; missing class outcome; a misleading
  axis; the same term defined two ways; a metric trap driving the main claim.
- **Major** — buried lead, unsupported claim, inconsistency, rate without denominator,
  causal language on correlational evidence, bare KPI, missing units, no freshness stamp.
- **Minor** — formatting drift, unlabeled bars, clutter, over-length.

Checks:

- **Buried lead:** class outcome is not in the first prose block.
- **Missing class outcome:** decision has no recommendation; diagnostic has no supported
  insight/unresolved question; monitor has no status/threshold/exception context.
- **Unsupported claim:** adjacent data does not show the stated direction or magnitude.
- **Untraceable number:** a figure in prose or a title that no query in the report produces.
- **Inconsistency:** the same quantity differs across prose, chart, KPI, or table.
- **Metric trap:** see `references/analysis-quality.md` (cumulative totals, moving
  denominators, means of skewed data, mix shift, immature cohorts, partial periods, small n).
- **No point:** deleting the visual changes neither a decision/evidence nor a monitor
  response.
- **Duplicate evidence:** multiple primary visuals answer the same claim or a caption
  merely restates displayed values.
- **Bad chart:** unsupported option, unlabeled supported bars, exaggerated scale,
  spaghetti line, missing units, or bare KPI.
- **Over-length:** decision/diagnostic exceeds about seven total non-appendix visuals
  (including context visuals) or prose limits; monitor includes visuals outside status,
  trajectory, exceptions, or data health.
- **Structure drift:** wrong class contract, unrequested KPI grid, multiple appendices,
  unrequested narrative format, or invented objection section.

## Verify

Run `asql build <file>.sql`, then inspect the rendered output per the `asql` skill's Verify
steps. Exit code 0 is not acceptance: query and chart errors render as diagnostic cards
without failing the process. Verify every `@narrative` substitution, re-check each claim
against the query result (not the chart title), and rerun the review gate on the rendered
page — layout problems that were invisible in the SQL often show up there.

When the user wants a Google Doc, Word file, or wiki page, run
`asql export-markdown <file>.sql` (needs `vl-convert`; see the `asql` reference). Filters
and sliders export at All, so make sure the default view carries the takeaway. An error
line in the Markdown is the same failure as a diagnostic card.

## References

- `references/executive-communication.md` — class-aware framework and its sources.
- `references/intention-cheatsheet.md` — question → intent → stakeholder default → catch.
- `references/analysis-quality.md` — metric traps, comparison discipline, statistical
  honesty, and pre-ship validation.
- `references/report-template.sql` — decision/diagnostic skeleton to start from.
- `references/review-checklist.md` — the review gate, expanded.
