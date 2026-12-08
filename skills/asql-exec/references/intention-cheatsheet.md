# Intention cheatsheet — stakeholder lens

Start with the analytical question. `trend` is the default only when the question is
change over time. `comparison`, `ranking`, and `deviation` show values with
`labels: true`; `funnel` and `waterfall` reject `labels`. Column naming and override
syntax: see the `asql` skill's `reference.md`.

| Question | Intent | Stakeholder default | Catch |
|---|---|---|---|
| How has this changed over time? | `trend` | Rate/percentage: explicit `y-zero: false`, units, comparison context; intervals/reference lines when material. Count/volume: zero-based. | Spaghetti; zero-based rate hides movement; tight scale lacks context |
| How big across categories? | `comparison` | Sort in SQL; `labels: true` | Non-zero bar baseline; no order |
| Who is top/bottom? | `ranking` | Sort in SQL; `labels: true` | Ranking when simple comparison is meant |
| How far from plan/prior? | `deviation` | Pass signed gap; sort; `labels: true` | Showing two raw bars instead of gap |
| Parts of a whole? | stacked bar (`comparison` + a `series` column) | `labels: true`; `show-total: true` | Pie (`composition` emits one for ≤3 parts); too many parts |
| How is one value spread? | `distribution` | One numeric column | Category present; use boxplot |
| Spread by group? | `boxplot` | Enough observations per group | Tiny n |
| Do two values move together? | `relationship` | Scatter; describe association | Implied causation |
| Magnitude across two dimensions? | `heatmap` | Sequential scale; diverging only for signed change | Diverging scale for pure magnitude |
| Contributions bridge start to end? | `waterfall` | Short ordered categories; no unsupported `labels` | Too many components |
| Single-path stage drop-off? | `funnel` | No `labels` (rejected); state the stage definitions | Branching process; use `flow` |
| Two measures, different units? | `combo` | Index both to 100 at a shared start first; `combo` only when the raw units matter | Dual axis implying causation |
| Headline tile? | `kpi` | Only when requested; delta or target | Bare number |
| Repeated status? | `table` | value, target, spark, status/delta | Full chart per metric |

## Choose for the cognitive job

- **Decision call or estimate distance?** If the reader needs ship/no-ship/inconclusive,
  show the call directly and move interval detail to supporting evidence. Use intervals
  when the estimate and uncertainty are themselves the decision input.
- **Trajectory or snapshot?** Use a trend for timing, persistence, and inflections; use a
  comparison for a small number of current categories.
- **Contribution or raw levels?** Use deviation/waterfall for signed contribution to a
  reference; use comparison bars when the task is simply comparing levels. Always name
  zero/start/end and the reference.
- **Association or causation?** A relationship chart supports co-movement only. State the
  unresolved causal uncertainty unless the design identifies an effect.

Useful context:

- `target:` — fixed quantitative reference.
- `event:` — dated reference line.
- `series-color:` — pin only meaningful residual/reference series (multi-series `trend`/`area`).
- `show-points: false` — dense trends.
- `delta-neutral: true` — when up is not automatically good.
