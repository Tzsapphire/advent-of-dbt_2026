# Advent of dbt

Advent of dbt is a December 2026 puzzle calendar for people who already know dbt basics. Each weekday from December 1 to 16 brings a short story and a two-part challenge that teaches one feature of dbt v2, in this one dbt project, which grows a little every day. Everything runs locally on DuckDB.

**The puzzles are on the website: https://dbt-labs.github.io/advent-of-dbt/.** Start with its [Start here](https://dbt-labs.github.io/advent-of-dbt/start-here.html) page.

## Get started
# Advent of dbt 2026 — Day 11

## Overview

Advent of dbt is a December 2026 puzzle calendar designed for people who already understand dbt fundamentals. Each weekday from December 1 to 16 introduces a two-part challenge exploring a feature of dbt v2 within an evolving dbt project running locally on DuckDB.

## Topics Covered

- groups, model access, contracts, versions

## 1. Information Schema

A model in a group has an access level, which says who may ref it:

private: only models in its own group.
protected, the default: any model in the project.
public: other dbt projects too.
dbt requires you to enforce contracts on public models to protect downstream consumers from accidental breaking changes.

### Example Commands

In models/marseille/recipe_dahtah.yml, make recipe_dahtah public, and run dbt check: the Guild's rulebook now asks for a contract on it.
Add an enforced contract: contract: {enforced: true} in its config, a data_type for each column, and a not_null constraint on both. dbt then checks, before it builds the table, that the model's SQL gives exactly those columns and types, and the database refuses any empty value.
dbt build again. Something on the stick doesn't keep the promise. Find what and fix it in recipe_dahtah.sql, so the contract holds.


dbt show --inline "select * from {{ ref('golden_card') }} order by line_number"
### Crumb 1 — Count the Models

**Objective:** how many minutes the card says it takes from the iron to the plate: toasting, then resting..

**Solution:**

**Result:** `6`

## 2. Versions

Model versions enables better governance and data model management by allowing you to track changes and updates to models over time.



### ..



### Crumb 2 — Count Upstream Columns

**Objective:** Determine the number of distinct upstream columns contributing to `filling_origin`, excluding `scan` relationships.

**Solution:**



### Understanding the Solution



## 3. Challenge Results

| Crumb | Objective | Answer |
|---|---|---:|
| 1 | Total number of models in the project | 30 |
| 2 |  how many minutes from the iron to the plate on the card built from version 2. | 6.5 |

## 4. Key Learnings

changed a public model without breaking the model that used it: version 2 was published next to version 1, and the card moved to it when you chose to. With dbt Mesh, the same contracts, versions and public access work across projects, not only between groups of one project.

## 5. Going Further — Optional Exercises

- [ ] Make the card read "2 slices" again, not "2.0", on version 2.
- [ ] Make version 2 the latest (latest_version: 2), and give version 1 a deprecation_date. What does dbt build say about the models still using it?
- [ ] Select by version: dbt ls --select recipe_dahtah lists both versions, --select recipe_dahtah.v2 only one, and --select version:latest the latest.
- [ ] Change a column's data_type in the contract to something the SQL doesn't give (say, varchar for amount) and build: read how dbt reports a contract that the model breaks.

## 6. Resources

- [Advent of dbt](https://dbt-labs.github.io/advent-of-dbt/)
- [Official GitHub Repository](https://github.com/dbt-labs/advent-of-dbt)
- [dbt Documentation](https://docs.getdbt.com/)

## Challenge Status

- [x] Crumb 1
- [x] Crumb 2
- [ ] Optional exercises

**Status:** Core challenge completed — optional exercises pending.