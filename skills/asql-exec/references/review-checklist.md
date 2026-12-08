# Review gate

Run every item before declaring a report done. For each hit: state the problem, locate it,
propose the fix, and tag it Critical / Major / Minor (definitions in `SKILL.md`). Report
the most severe first. If the user keeps it, note the risk once.

## 1. Lead

- First `@markdown` or `@narrative` block is visible without scrolling.
- Decision: recommendation/routing call + rationale.
- Diagnostic: strongest supported insight + unresolved question; no recommendation
  required.
- Monitor: status + comparison/threshold + exceptions.
- No invented ROI, generic "ask today," or hardcoded calculated prose.

## 2. Evidence

- Decision/diagnostic prose claims have one adjacent primary visual; a second answers a
  distinct sub-question rather than repeating the first.
- Query result supports the claimed direction and magnitude.
- Monitor visuals change what the reader notices or does.
- Named objections are answered in the relevant section; no generic objection section.
- Captions and adjacent prose interpret significance, comparison, uncertainty, or response;
  they do not transcribe labels or values already visible.
- No chart/table pair or two chart forms repeat the same claim in the main body. A
  supporting table may live in the appendix.

## 3. Consistency and provenance

- Same quantity agrees across prose, chart, KPI, and table.
- Shared population, metric, window, and as-of date.
- Material prose values come from a one-row `@narrative`.
- Every number in a title, subtitle, or prose is produced by a query in the report. No
  invented or "illustrative" figures; unknown values are `[X]` placeholders the user fills.
- Each important query's grain is known, and joins didn't silently change it (row counts
  before/after, no duplicate keys at the declared grain).
- Segment totals reconcile to the overall total; filters match the stated population.
- `date-range:` and `refreshed-at:` show what the data runs through.
- Warehouse-backed production reports query the warehouse directly unless an extract is
  an explicit source requirement.

## 4. Analysis quality

Run `references/analysis-quality.md`. In particular:

- Every rate's denominator is visible; ratio-of-totals vs average-of-ratios is stated.
- No cumulative total without a target or pace line; no unmarked partial period; no
  immature cohort compared against mature ones.
- Causal verbs only with a causal design; otherwise association language.
- Percent vs percentage point is unambiguous.

## 5. Reader comprehension

- Across title, subtitle, axes, legend, and one short footnote, each card identifies its
  population, measure, denominator, unit, window, and comparison/reference when applicable.
- Reader-facing acronyms are expanded.
- Decision/diagnostic titles state a supported takeaway; monitor titles state the metric
  and scope without manufacturing a finding.
- Zero/reference meaning, comparison roles, maturity rules, counterfactual assumptions,
  and non-causal limits appear beside the visual where needed—not only in a glossary.

## 6. Chart craft

- `comparison`, `ranking`, and `deviation` use `labels: true`; stacked bars also use
  `show-total: true`.
- `funnel` and `waterfall` do not use unsupported `labels`.
- Bars start at zero.
- Rate/percentage trends explicitly use `y-zero: false`; renderer default includes zero.
  Units and comparison context are visible; intervals/reference lines appear when
  material.
- No pie charts, causal dual-axis implication, spaghetti lines, missing units, or bare
  KPI without delta/target.
- Ordered tables and categorical charts have explicit SQL `ORDER BY`.
- Color is not the only status signal; pair it with position, label, or symbol.
- Use no more than about five categorical colors unless the chart is faceted or filtered.

## 7. Length and structure

- Decision/diagnostic: ≤120-word lead, ≤2-sentence claim bodies, about seven total
  non-appendix visuals max; context visuals count.
- Monitor: only status, trajectory, exceptions, data health, and needed context.
- Dashboard format unless the user requested narrative/static output.
- No unrequested KPI grid; a monitor may use one status KPI when it is the smallest
  useful status signal.
- Exactly one collapsible appendix; dashboard appendix uses tabs.
- Title matches actual population, path, and grain.

## 8. Acceptance

- `asql build` was run and rendered output inspected.
- Zero query, chart, or authentication diagnostic cards even when build exits 0.
- Every `@narrative` key resolves.
- Claims were checked against query results, not titles.
- Filters, sliders, tabs, and collapsed sections were opened and checked, not just the
  default view.
