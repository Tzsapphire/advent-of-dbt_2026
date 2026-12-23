# 🎄 Advent of dbt 2026

This repository documents my participation in the **Advent of dbt 2026**, a 12-day challenge organised by dbt Labs from December 1–16, 2026.

The objective is to explore dbt v2 features, strengthen my analytics engineering skills, and apply new concepts through practical, hands-on challenges.

**Find the puzzles on the dbt Labs website:** [https://dbt-labs.github.io/advent-of-dbt/](https://dbt-labs.github.io/advent-of-dbt/).

## 🛠️ Tech Stack

- dbt v2 (2.0.13 or later)
- DuckDB
- SQL
- Git & GitHub

## 🎯 Learning Objectives

- Explore new features introduced in dbt v2.
- Strengthen my data transformation and modelling skills.
- Apply analytics engineering best practices.
- Document solutions, challenges and key lessons learned.

### Branch Structure

| Branch | Description |
| :--- | :--- |
| `main` | Original, unmodified dbt Labs project. |
| `challenge` | Latest cumulative state of the project, including all completed challenges. |
| `day-XX` | Snapshot of the project upon completion of an individual daily challenge. |

Each daily branch is created directly from its corresponding official dbt Labs starter tag (day-NN-start). 
Daily solutions are developed independently to allow readers explore individual implementations and key learnings from each day. The challenge branch serves as the central navigation point for tracking progress and accessing daily solutions.

## 📅 Challenge Progress

| Day | Date | Topic | Status | solution |
|---|---|---|---|---|
| 01 | December 1 | dbt build, static analysis | completed | [View solution](https://github.com/Tzsapphire/advent-of-dbt_2026/tree/day-1) | 
| 02 | December 2 | dbt format, dbt lint |  completed | [View solution](https://github.com/Tzsapphire/advent-of-dbt_2026/tree/day-02) |
| 03 | December 3 | unit tests, --batch-tests | completed | [View solution](https://github.com/Tzsapphire/advent-of-dbt_2026/tree/day-03) |
| 04 | December 4 | info schema, column lineage, docs v2  | completed | [View solution](https://github.com/Tzsapphire/advent-of-dbt_2026/tree/day-04) |
| 05 | December 7 | dbt check, checks/  | completed | [View solution](https://github.com/Tzsapphire/advent-of-dbt_2026/tree/day-05) |
| 06 | December 8 | dbt project evaluator    | completed | [View solution](https://github.com/Tzsapphire/advent-of-dbt_2026/tree/day-06) |
| 07 | December 9 | semantic layer, MetricFlow  | completed | [View solution](https://github.com/Tzsapphire/advent-of-dbt_2026/tree/day-07) |
| 08 | December 10 | dbt charts, exposures  | completed| [View solution](https://github.com/Tzsapphire/advent-of-dbt_2026/tree/day-08) |
| 09 | December 11 | OpenTelemetry, traces  | completed | [View solution](https://github.com/Tzsapphire/advent-of-dbt_2026/tree/day-09) |
| 10 | December 14 | Iceberg, catalogs.yml  | completed | [View solution](https://github.com/Tzsapphire/advent-of-dbt_2026/tree/day-10) |
| 11 | December 15 | groups, model access, contracts, versions | ⬜ Pending | [View solution](https://github.com/Tzsapphire/advent-of-dbt_2026/tree/day-11) |
| 12 | December 16 |  | ⬜ Pending | [View solution](https://github.com/Tzsapphire/advent-of-dbt_2026/tree/day-12) |

## README to capture:
- What: The concept introduced.
- Why: Why the concept matters in analytics engineering.
- How: How you implemented it.
- Errors: Problems you encountered and how you resolved them.
- Lessons: What you would do differently in a production environment.

## 🔗 Resources

- [Official Advent of dbt Challenge](https://dbt-labs.github.io/advent-of-dbt/)
- [Original GitHub Repository](https://github.com/dbt-labs/advent-of-dbt)
- [dbt Documentation](https://docs.getdbt.com/)
- [DuckDB Documentation](https://duckdb.org/docs/)


## Twelve days of dbt: 
### what we did

| Day |	Story |	What you did |	Feature |
|---|---|---|---|
| 1 |	The Note in the Toastie Iron |	Built the whole project with one command, and caught a typo before any query ran |	dbt build, static analysis |
| 2 |	The Intern's Recipes |	Gave the intern's models the shop's style, and fixed what the style rules found | dbt format, dbt lint |
| 3 |	The Promo That Ended Early | Found an off-by-one bug that every data test missed, then made the tests faster | unit tests, --batch-tests |
| 4 |	Follow the Filling Home |	Asked the project about itself, and followed a column back to where it comes from |	information schema, column lineage |
| 5 |	Greisse Checks the Place |	Turned the shop's rules into checks that stop a build before it starts |	dbt check |
| 6 |	The Guild Rulebook |	Ran a whole rulebook of best practices, ruled out what didn't fit, fixed the rest | dbt-project-evaluator |
| 7 |	Metrics for a Golden Day |	Defined metrics once and queried them by name, including a week-over-week rise |	semantic layer, MetricFlow |
| 8 |	A Chart for the Shop Window |	Built a dashboard as code, and put it in the lineage as an exposure |	dbt charts, exposures |
| 9 |	Tracing the Ovens of Le Panier |	Recorded a build as OpenTelemetry traces, and found the slow model |OpenTelemetry |
| 10 |	An Iceberg Lake by the Vieux-Port |	Read from an Iceberg catalog, and published a table back to it |	Iceberg, catalogs.yml |
| 11 |	A Contract Between Two Halves |	Shared a model between two owners with a promise, then changed it without breaking anyone |	groups, access, contracts, versions |
| 12 |	The Last Crumb: Only What Changed |	Built only what changed, found a change nobody mentioned, and recovered from a failure |	state selection, dbt retry |


## Acknowledgements

Thanks to dbt Labs for organising this challenge and providing an opportunity to learn and experiment with dbt v2.

#AdventOfdbt #AnalyticsEngineering #dbt #DuckDB