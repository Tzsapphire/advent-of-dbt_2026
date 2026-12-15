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


# Advent of dbt – Day [10]: [Apache Icebergs, catalogs.yml]

## 🎯 Challenge Overview
We explore working with Apache Iceberg and catalogs in dbt v2.

The challenge focuses on connecting an external Iceberg lake to the jaffle project using catalogs.yml, reading data from the catalog, and publishing a dbt model back into the lake.

Through this exercise, I worked with an Iceberg REST catalog using DuckDB and Lakekeeper, explored how to query external tables using 'dbt show', and built a model to compare the portions shipped from Marseille with the items sold in Philly.
In summary: 
1. Connect: Attach an Iceberg catalog using catalogs.yml.
2. Read: Query existing Iceberg tables from dbt.
3. Write: Publish a dbt model into the catalog using catalog_name.

Iceberg is an open table format: each table is a set of data files plus metadata files, in object storage. A catalog keeps the list of tables and points to each table's latest metadata, so every engine reading the catalog (DuckDB, Snowflake, Databricks, Spark...) sees the same tables.

## 🧩 Part 1
**Task:** Create catalogs.yml with one catalog called vieux_port: an Iceberg REST catalog (Lakekeeper speaks the Iceberg REST protocol) whose DuckDB settings point at the lake. The catalog's address is http://localhost:8181/catalog, and the warehouse is vieux_port. The pop-up lake has no login, so tell DuckDB not to send one.

Hint was already given for the yml file 

**Approach:** How I approached the problem.
Start up the lakehouse warehouse container : docker compose -f lake/docker-compose.yml up load
create catalog yml
use to look around whats contained: dbt show --inline "select table_schema, table_name from information_schema.tables where table_catalog = 'vieux_port'"
![vieux_port_catalog](image1.png)

**Crumb:** how many portions of filling Marseille shipped to Philly in December 2025, all fillings together.

**Solution:** 
Using dbt show --inline command to query the catalog (we need to find the sum of all the portions sent in the month december)
```
dbt show --inline "select sum(portions) from vieux_port.marseille.shipments where shipped_on >= date '2025-12-01' and shipped_on <= date '2025-12-31'"
```
## new files changed/created
- 'advent-of-dbt/catalogs.yml' – configuration to point to the lakekeeper warehouse catalog


## 🧩 Part 2
**Task:** What was I required to solve?
We write a table/model back to the lake. Create a new model containing one row per month and filling, that shows the - portions shipped, - the items sold and - the portions left, and publish it into the lake, next to other tables. 


**Approach:** How I approached the problem.
To get the portions shipped, you would need the source table shipments from the Iceberg lake join with the oven_fillings (which counts the fillings per month) table already present in our duckdb
and write the model into our lakehouse. 
We need to creaate  the source definition and staging model for the shipments data to ensure lineage clarity. Then create a marts models to join the two dataset and calculate the remaining portions.

new models created : 
- models/staging/_marseille__sources.yml
- models/staging/stg_shipments.sql ; models/staging/stg_shipments.yml.yml
- models/marts/filling_balance.sql ; models/marts/filling_balance.yml : shipped to te catalog

**Crumb:** [Found result]
 over the whole season, how many more items Philly sold than Marseille shipped, counting only the months and fillings where it sold more.

**solution:** 
The filling_balance model uses the catalog_name configuration to publish the resulting table into the vieux_port catalog, under the philly namespace.

To inspect the resulting table:
```
dbt show --inline "select * from vieux_port.philly.filling_balance order by portions_left"
```
To calculate the excess sales across the season:
 ```
dbt show --inline "select sum(abs(portions_left)) as excess_sales from vieux
_port.philly.filling_balance where portions_left < 0"
```
Total = 49
## 💡 Key Learnings
- Learned how to connect an external Apache Iceberg catalog to dbt using catalogs.yml.
- Understood how dbt can read external Iceberg tables using DuckDB and dbt show.
- Learned how to publish dbt models directly into an external catalog using catalog_name.
- Understood how Iceberg catalogs enable different data platforms and engines to access shared tables without copying data between them.


## ▶️ Running the Solution

```bash
### install dependencies
dbt deps
### start the local iceberg lake
docker compose -f lake/docker-compose.yml up load
### build the models
dbt build
```

**Status:** ✅ Completed

