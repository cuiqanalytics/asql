# Analysis quality — traps that make a correct chart misleading

Each trap here produces a chart that renders cleanly and still tells the reader something
false. Treat a hit as **Major**, or **Critical** when it drives the report's main claim.
Most fixes are SQL, not chart options.

## Metric construction

- **Cumulative totals.** A running total only goes up, so it carries no signal alone.
  Show it only against a `target:` or pace line (burn-up); otherwise plot the
  period-over-period value.
- **Moving denominator.** A rate can improve because the denominator shrank. Keep the
  volume visible: n in the subtitle, a volume column in the table, or a volume series.
- **Mean of a skewed measure.** For latency-like metrics (time to resolve, turnaround),
  the mean describes nobody. Show p50 plus p90/p95 (`quantile_cont(x, 0.9)`).
- **Average of ratios vs ratio of totals.** `AVG(rate)` weights a tiny account like a huge
  one; `SUM(num) / SUM(den)` is usually what's meant. State which in the subtitle.
- **Mix shift (Simpson's paradox).** An aggregate can move opposite to every segment
  because the composition changed. Before attributing an aggregate move to behaviour,
  show a segment cut (`facet:` or a `series`) or state that the mix was held constant.
- **Immature cohorts.** Outcome-by-signup-period always makes recent cohorts look worse.
  Use a fixed observation window (e.g. converted within 7 days) and drop cohorts that
  haven't had that long.
- **Partial periods.** The current week or month reads as a cliff. Exclude it in SQL,
  or mark it with an `event:` line and say so in the subtitle.
- **Small n.** Percentages on tiny groups are noise. Show n, or suppress groups below a
  stated threshold (`HAVING COUNT(*) >= 30`).
- **Unguarded target metric.** A metric presented as a goal needs the counter-metric that
  would catch the shortcut (speed ↔ accuracy, volume ↔ margin, cost ↔ quality).

## Comparison discipline

- **Every number has a stated comparator** — target, prior period, peer segment, or
  control — named in the subtitle, not implied.
- **Calendar shapes match.** Compared periods need the same weekday mix and holiday
  exposure. Watch month-over-month on seasonal metrics, month length, and 4- vs 5-week
  months; prefer same-period-last-year or equal-length windows.
- **Different scales → index.** Comparing growth across series with very different
  levels, index each to 100 at a shared start rather than adding a second axis.

## Statistical honesty

- **Wiggle is not a trend.** Movement inside normal variation must not be narrated as a
  direction. Show a `ci:` band or a stated variation range, or don't claim direction.
- **Many cuts, some will look significant by chance.** Label segment slices as
  exploratory unless they were pre-specified.
- **Trending series correlate.** Two series that both grow will correlate; don't claim a
  relationship from raw time series without differencing or a causal design.
- **Annotate known events only.** Use `event:` / `annotation:` for releases, incidents,
  and definition changes. Labelling every bump with a cause claims more than the data shows.
- **Statistical significance is not business significance.** Report the size of the
  effect and the strength of the evidence, separately.

## Language

- **Percent vs percentage point.** 4.0% → 5.0% is +1.0 pp, or +25%. Say which.
- **Prose interprets, it doesn't transcribe.** If a sentence restates what the chart shows,
  replace it with what it means, or delete it.
- **No false precision.** Money to at most one decimal at a single scale per chart
  (`$3.2M`); rates to one decimal (`4.7%`). Same metric, same format everywhere.

## Pre-ship validation

- Row counts before and after each important join; no duplicate keys at the declared grain.
- Segment totals reconcile to the overall total.
- Filters and exclusions match the population stated in the subtitle.
- Headline numbers spot-checked against an independent query (`asql query` on a scratch
  `.sql`) or a known historical value.
- An empty result is either a bug or a finding — if it's a finding, say so on the card.
