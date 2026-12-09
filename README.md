# Advent of dbt

Advent of dbt is a December 2026 puzzle calendar for people who already know dbt basics. Each weekday from December 1 to 16 brings a short story and a two-part challenge that teaches one feature of dbt v2, in this one dbt project, which grows a little every day. Everything runs locally on DuckDB.


# TOPIC: INFORMATION SCHEMA

The information schema is a set of tables about your project, one for each kind of thing in it: models, seeds, sources, data_tests, column_lineage and more. dbt can print one for you:

dbt show --info seeds
dbt show --inline "select name from {{ info_schema('seeds') }}"

## Question crumb 1:  a number, the count of models in the project.

#solution
run: dbt show --inline "select count(*) from {{ info_schema('models') }}"

### answer crumb 1: 30

# NEXT : LINEAGE
Lineage is the trail of what feeds what. The old docs site showed it between models only: this model reads from that one. dbt v2 can show it for every column: this column of revenue_by_filling comes from that column of another model, which comes from a column of a seed. That's exactly what you need to find where filling_origin comes from.

to use column lineage: 
Column lineage needs dbt to understand every column of every model, which is what --static-analysis strict makes it do (you used it on day 1). And dbt has to write the information schema to disk, which is what --generate-info-schema does
dbt compile --static-analysis strict --generate-info-schema

## Crumb 2: a number, the count of columns upstream of filling_origin.

solution: dbt show --inline "with recursive up as (select parent_node_unique_id as node, parent_column_name as col from {{ info_schema('column_lineage') }} where child_node_unique_id = 'model.jaffle_shop.revenue_by_filling' and child_column_name = 'filling_origin' and evolution <> 'scan' union select l.parent_node_unique_id, l.parent_column_name from {{ info_schema('column_lineage') }} l join up on l.child_node_unique_id = up.node and l.child_column_name = up.col where l.evolution <> 'scan') select count(*) as n from up"

### Crumb 2 : answer is 3


# To Go further
- Query column_lineage for the links into filling_origin. Each link has an evolution, which is copy, scan or mod. Find an example of each in the results, in this chain or in the rest of the project, and work out what they mean.
- Take the trail of the revenue column of revenue_by_filling without leaving out the scan links. How many more columns show up, and why are they there?
- Add a column to fillings (say, the supplier), compile again with the same command, and check that it shows up in the lineage.
- Read Information Schema tables and the dbt show reference.
