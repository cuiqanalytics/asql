-- Decision-report / diagnostic skeleton. Delete guidance comments after adapting it.
-- A recurring monitor instead uses:
-- status → trajectory → exceptions → data health → appendix.

-- @report
-- title: <takeaway: metric + direction/comparison + supported driver or scope>
-- subtitle: <population/grain + denominator + window + primary contrast>
-- format: dashboard
-- author: <team>
-- date-range: <period>
-- generated-date: <YYYY-MM-DD>
-- refreshed-at: = MAX(<date col>) FROM <setup view>
-- toc: true

-- @setup
-- Define shared population and metric logic once (CREATE OR REPLACE VIEW ...), and note
-- the grain of each view: what one row represents.


-- ---------------------------------------------------------------------------
-- 1. LEAD — first prose block, ≤120 words
-- ---------------------------------------------------------------------------

-- Use @narrative + a one-row SELECT when values/dates/statuses update with the query.
-- Use @markdown only for static prose.
-- @markdown

-- <What this covers.>
-- <Why it matters.>
-- Decision report: **Recommendation.** <action + rationale; cost/impact when material.>
-- Diagnostic: <strongest supported insight + unresolved question.>
-- <Source · period · caveat.>

-- Optional: one overall trend, not a KPI grid.


-- ---------------------------------------------------------------------------
-- 2. CLAIM / EVIDENCE SECTIONS — two to four
-- ---------------------------------------------------------------------------

-- @section: <claim stated as a sentence>
-- label: <short label>
-- layout: single

-- @markdown
-- <≤2 sentences interpreting significance, uncertainty, or response—not chart labels.>

-- @chart: trend
-- title: <what the reader is looking at>
-- subtitle: <population · denominator · window · comparison/reference>
-- y-label: <units>
-- For a rate/percentage trend add: -- y-zero: false
-- Count/volume trends keep the renderer's zero-inclusive default.

-- SELECT <date> AS date, <measure> AS value FROM ... ORDER BY 1;


-- @section: <ranked evidence claim>
-- label: <short label>
-- layout: single

-- @markdown
-- <≤2 sentences interpreting this distinct claim; do not duplicate another visual.>

-- @chart: ranking
-- title: <ranked contributors>
-- subtitle: <population · denominator · window>
-- labels: true

-- SELECT <category> AS dimension, <measure> AS value FROM ... ORDER BY value DESC;


-- ---------------------------------------------------------------------------
-- 3. APPENDIX — the only appendix
-- ---------------------------------------------------------------------------

-- @section: Appendix
-- label: Appendix — supporting detail
-- layout: tabs
-- collapsible: true

-- @markdown
-- Complete glossary, data sources, as-of dates, method, limitations.
-- Keep zero/reference meaning, denominator, comparison roles, maturity rules,
-- counterfactual assumptions, and non-causal limits beside the visual where needed.

-- @chart: table
-- title: <underlying data>
-- SELECT ...;

-- Optional KPI section: include only when requested; every tile needs delta or target.
