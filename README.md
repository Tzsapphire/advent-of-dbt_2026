# Advent of dbt

Advent of dbt is a December 2026 puzzle calendar for people who already know dbt basics. Each weekday from December 1 to 16 brings a short story and a two-part challenge that teaches one feature of dbt v2, in this one dbt project, which grows a little every day. Everything runs locally on DuckDB.

**The puzzles are on the website: https://dbt-labs.github.io/advent-of-dbt/.** Start with its [Start here](https://dbt-labs.github.io/advent-of-dbt/start-here.html) page.

## Get started

# Day 9 of 12 · Fri Dec 11 · OpenTelemetry, traces


Like the loaves in El-hayass's kitchen, every node goes through stations, called phases: its recipe is written out (render: the Jinja becomes SQL), checked (analyze: the static analysis from day

```
dbt show --inline "select count(*) from 'target/metadata/otel.parquet' where record_type = 'SpanEnd' and event_type like '%NodeEvaluated' and attributes.phase = 'EXECUTION_PHASE_ANALYZE'"
```

Crumb 1: a number, how many nodes went through the analyze phase.
88




Each node also has one NodeProcessed span, which covers all its phases. Its attributes.duration_ms is the time dbt spent actually working on the node. Don't use the span's own length (end_time_unix_nano - start_time_unix_nano) for this: it includes the time the node spent waiting for a free thread, which can make a fast model look slow.

Find the model that took the longest. Your times won't match anyone else's, because every laptop is different, but the slow oven is slow on all of them.

dbt show --inline "select attributes.name, attributes.duration_ms from 'target/metadata/otel.parquet' where record_type = 'SpanEnd' and event_type like '%NodeProcessed' and attributes.node_type = 'NODE_TYPE_MODEL' order by attributes.duration_ms desc"
2484, OVEN_TALLY







Go further
Fix the slow oven. It works out a running count by joining every item to every earlier item, so its work grows with the square of the rows. A window function does it in one pass: count(*) over (order by ordered_at) counts every row up to the current one's time, ties included, so it gives the same numbers. Build again with telemetry on and compare duration_ms.
Add up the database time per node: sum the length of the QueryExecuted spans, grouped by attributes.unique_id. Measure each span with date_diff('millisecond', start_time_unix_nano, end_time_unix_nano). How much of the slow oven's processing time is its query? The queries with no unique_id are dbt's own, such as listing what's already in the database.
Add --log-level-file trace to the build: the parquet then also gets the most detailed log records.
Give the parquet file to an AI agent and ask it where the build spends its time. It's ordinary data that SQL can read, with every node, phase and query of the run, so an agent with dbt show or DuckDB can sort it, compare runs and point you at the slow models on your own projects, much faster than reading logs.
Read the telemetry and observability page for the node outcomes and test outcomes the telemetry records, and how to get the same parquet file from a job on the dbt platform.

## License

[Apache 2.0](LICENSE)
