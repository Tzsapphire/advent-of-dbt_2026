# Advent of dbt

Advent of dbt is a December 2026 puzzle calendar for people who already know dbt basics. Each weekday from December 1 to 16 brings a short story and a two-part challenge that teaches one feature of dbt v2, in this one dbt project, which grows a little every day. Everything runs locally on DuckDB.

**The puzzles are on the website: https://dbt-labs.github.io/advent-of-dbt/.** Start with its [Start here](https://dbt-labs.github.io/advent-of-dbt/start-here.html) page.

## Get started


Crumbs: Crumb 1: a number, how many portions of filling Marseille shipped to Philly in December 2025, all fillings together.
dbt show --inline "select sum(portions) from vieux_port.marseille.shipments where shipped_on >= date '2025-12-01' and shipped_on <= date '2025-12-31'"
 ans 960


Crimb 2: a number, over the whole season, how many more items Philly sold than Marseille shipped, counting only the months and fillings where it sold more.

select
    sum(abs(portions_left)) as excess_sales
from your_model
where portions_left < 0

answer = 49


Go further
Open Lakekeeper's web page, http://localhost:8181/ui, and browse the vieux_port warehouse: your table is in the philly namespace, next to El-hayass's marseille, and the page can preview it.
Attach the lake with read_only: true in its duckdb block and run dbt build again. Reading still works, and the model that writes to the lake stops with attached in read-only mode: a good setting for a catalog you only read from.
Try DuckLake, another open lake format, with no server at all: a ducklake catalog in catalogs.yml only needs a metadata_path (a file) and a data_path (a folder). See the DuckLake section of DuckDB and Iceberg.
Read about catalogs for the same catalogs.yml on Snowflake, Databricks and BigQuery.


Take the lake down
When you're done with the lake, crumbs and Go further included, take it down. Tomorrow's starter brings a copy of what you need home:

docker compose -f lake/docker-compose.yml down -v --rmi all
Copy
(With Podman, podman compose instead of docker compose.) It removes the lake's containers, its data (-v) and the images it downloaded (--rmi all). An image that another container on your laptop still uses is kept: Compose says Resource is still in use and moves on. If you'd rather keep the lake for later, docker compose -f lake/docker-compose.yml stop pauses it with its data, and ... up load starts it again.

While catalogs.yml attaches the lake, every dbt command needs it running: with the lake down, even dbt build fails with Could not connect to server for localhost:8181. That's expected today.

When you're done with containers altogether, stop your container tool too: colima stop, podman machine stop, or quit Docker Desktop.

## License

[Apache 2.0](LICENSE)
