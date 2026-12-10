# Advent of dbt

Advent of dbt is a December 2026 puzzle calendar for people who already know dbt basics. Each weekday from December 1 to 16 brings a short story and a two-part challenge that teaches one feature of dbt v2, in this one dbt project, which grows a little every day. Everything runs locally on DuckDB.

**The puzzles are on the website: https://dbt-labs.github.io/advent-of-dbt/.** Start with its [Start here](https://dbt-labs.github.io/advent-of-dbt/start-here.html) page.

## Get started

###metric flow
ask MetricFlow for the shop's revenue on Christmas Day 2025, with mf query. Every metric can be grouped by metric_time, the date each order counts on, at the grain you choose (metric_time__day, metric_time__month...).

use: mf query --metrics revenue --group-by metric_time__day --start-time 2025-12-25 --end-time 2025-12-25

I did: mf query --metrics revenue --group-by metric_time --where "{{ TimeDimension('metric_time', 'day')}} >= '2025-12-25' and metric_time__da
y < '2025-12-26' "

## Crumb 1: a number, the shop's revenue on Christmas Day 2025.
answer = 524


## Crumb 2: a number, how much more revenue the golden day made than the same day one week earlier.
answer: 392


### Go further
- Add --explain to any mf query to see the SQL that MetricFlow wrote. Try it on the saved query: the week offset becomes a second subquery, joined on the date.
- Find the golden week: group by metric_time__week instead. Does your metric still make sense at that grain?
- Write orders_vs_last_week and add it to the saved query. Was the golden day also the day with the most extra orders?
- mf list dimensions --metrics revenue shows everything revenue can be split by. Split Christmas Day by product type.
- Read the MetricFlow commands and the derived metrics reference.

## License

[Apache 2.0](LICENSE)
