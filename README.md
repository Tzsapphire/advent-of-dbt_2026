# Advent of dbt

Advent of dbt is a December 2026 puzzle calendar for people who already know dbt basics. Each weekday from December 1 to 16 brings a short story and a two-part challenge that teaches one feature of dbt v2, in this one dbt project, which grows a little every day. Everything runs locally on DuckDB.

**The puzzles are on the website: https://dbt-labs.github.io/advent-of-dbt/.** Start with its [Start here](https://dbt-labs.github.io/advent-of-dbt/start-here.html) page.

## Get started

##dbt charts


then write the missing query: one row, with the name of the month that took the most revenue, in a column called month (the KPI's value). Count revenue like the daily chart does, from order_items.

Crumb 1: a word, the month the KPI shows. == January

  best_month:
    sql: |
      select date_trunc('month', ordered_at) as month, sum(product_price) as revenue
      from {{ ref('order_items') }}
      group by 1
      order by 2 desc
      limit 1


##dct exposures
dct exposures writes one exposure for each board that uses ref(), in models/dbt_charts/exposures.yml. Run it, and open the file. Then ask dbt which models the window depends on, all the way up. dbt ls with a + in front of a selector lists a node's ancestors, and an exposure is selected as exposure:<name>.


Crumb 2: a number, how many models the window board depends on.

dbt ls --select "+exposure:window" --resource-type model

jaffle_shop.marts.order_items
jaffle_shop.marts.orders
jaffle_shop.marts.products
jaffle_shop.staging.stg_order_items
jaffle_shop.staging.stg_orders
jaffle_shop.staging.stg_products
jaffle_shop.staging.stg_supplies




## Go further


- Boards are code, so they can go through CI like your models. dct validate charts/ checks every board's YAML, query names and ref()s without running a query (it warns that it can't check the columns of models written with select *, which the jaffle-shop models are). dct exposures --check fails when a board changed and the exposures file wasn't regenerated. dct init ci writes a GitHub Actions workflow that runs the checks on every pull request.
- Follow the lineage the other way: dbt ls --select "stg_products+" now ends with the window.
- Make one of the board's models public (access: public in its config:) and switch the rule back on. Read what the rulebook asks for next.
- dct examples lists complete example boards, and the quick guide covers every chart type.

## License

[Apache 2.0](LICENSE)
