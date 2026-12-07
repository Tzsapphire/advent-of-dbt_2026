# Advent of dbt

Advent of dbt is a December 2026 puzzle calendar for people who already know dbt basics. Each weekday from December 1 to 16 brings a short story and a two-part challenge that teaches one feature of dbt v2, in this one dbt project, which grows a little every day. Everything runs locally on DuckDB.

**The puzzles are on the website: https://dbt-labs.github.io/advent-of-dbt/.** Start with its [Start here](https://dbt-labs.github.io/advent-of-dbt/start-here.html) page.

## Topics Covered

- dbt Information Schema


## 1. dbt Checks

Checks are SQL queries that assert rules and standards about your project metadata. 
Define rules (such as every model must have a description, required tags are set, and so on) 
and dbt enforces them before any warehouse work runs.
also when there is a check that diesnt pass the rquirement, dbt cannot build at all, so its an important feature to ensure 


The dbt Information Schema provides a collection of tables containing metadata about a dbt project. These include models, seeds, sources, data tests, column lineage and other project resources.

It allows developers to explore and analyse project metadata directly using SQL.

### Example Commands

View information about seeds:

```bash
dbt check model
```

Query specific metadata columns:

```bash
dbt show --inline "select count(*) as n from {{ info_schema('models') }} where (meta ->> 'owner') is null"
```
also use:
    (meta ->> 'owner') to read the key-value pairs in JSON formats

"where (meta ->> 'owner') is null": where the 'owner' value in the 'meta' key of the {models} info_schema is null

### Crumb 1 — Count the Models, models_have_an_owner

**Objective:** Write a check called models_have_an_owner that returns every model without an owner. Then run just that check by its name:

**Solution:**
sql:


```bash
select unique_id, name, original_file_path
from {{ info_schema('models') }}
where (meta ->> 'owner') is null
```


```bash
dbt check models_have_an_owner
```

**Result:** `5`

## yet another check

Write a second check, model_names_are_short, that returns every model that breaks the rule. This time you don't need to be told where to look, but the information schema reference lists the columns of each view.


```bash
    select unique_id, name, original_file_path
from {{ info_schema('models') }}
where len(string_split(name, '_')) > 3
```


### Crumb 2 — second check, model_names_are_short

**Objective:** Write a second check, model_names_are_short, that returns every model that breaks the rule. This time you don't need to be told where to look, but the information schema reference lists the columns of each view.

**Solution:**

```bash
    select unique_id, name, original_file_path
from {{ info_schema('models') }}
where len(string_split(name, '_')) > 3
```

**Result:** `5`


### Understanding the Solution



## 3. Challenge Results

| Crumb | Objective | Answer |
|---|---|---:|
| 1 | Total number of models models_have_an_owner | 5 |
| 2 |Total number of models model_names_are_short  | 3 |

## 4. Key Learnings

- 

## 5. Going Further — Optional Exercises

- [ ] Make your owner check advisory: in dbt_project.yml, add checks:, then jaffle_shop:, then models_have_an_owner: with +severity: warn under it. Remove an owner and run dbt build. It now warns and carries on.
- [ ] Write a third rule: every model needs a description. Which columns of the models view would you use?
- [ ] Read Checks and the dbt check reference.


## 6. Resources

- [Advent of dbt](https://dbt-labs.github.io/advent-of-dbt/)
- [Official GitHub Repository](https://github.com/dbt-labs/advent-of-dbt)
- [dbt Documentation](https://docs.getdbt.com/)

