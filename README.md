# Advent of dbt

Advent of dbt is a December 2026 puzzle calendar for people who already know dbt basics. Each weekday from December 1 to 16 brings a short story and a two-part challenge that teaches one feature of dbt v2, in this one dbt project, which grows a little every day. Everything runs locally on DuckDB.

**The puzzles are on the website: https://dbt-labs.github.io/advent-of-dbt/.** Start with its [Start here](https://dbt-labs.github.io/advent-of-dbt/start-here.html) page.

## Get started

You need **dbt 2.0.13 or later** ([how to install it](https://docs.getdbt.com/docs/local/install-dbt?version=2)) and git.

```shell
git clone https://github.com/dbt-labs/advent-of-dbt.git
cd advent-of-dbt
git checkout -f day-01-start
dbt deps
dbt build
```

This loads the seeds into a local DuckDB file (`advent_of_dbt.duckdb`) and builds everything. Each day's page on the website says what to do next.

A new day opens every weekday at 8am CET (7am GMT, 2am ET, 6pm AEDT), with a `day-NN-start` tag here.

## Stuck or late?

Every day has a start tag. Get the new tags, check one out and carry on:

```shell
git fetch --tags --force
git checkout -f day-07-start
git clean -fd
```

`git checkout -f` throws away your changes to the project's files, and `git clean -fd` deletes the files you added, so copy anything you want to keep first.

## Where to talk

Join `#advent-of-dbt` in the [dbt Community Slack](https://www.getdbt.com/community/join-the-community), with one thread per day. Please keep answers out of the main channel. Share your progress on LinkedIn with `#AdventOfdbt`.

## Support

This project is provided as-is, without SLAs, and is maintained on a best-effort basis. To report a problem or ask a question, open an issue. To report a security vulnerability, follow the [dbt Labs security policy](https://github.com/dbt-labs/.github/blob/main/SECURITY.md) and do not use a public issue.

## License

[Apache 2.0](LICENSE)
