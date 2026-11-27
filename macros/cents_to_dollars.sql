{# Turns a column of cents into dollars, with two decimals. #}
{# Simplified by Jairko: the shop only runs on DuckDB now, so no more versions per database. #}

{% macro cents_to_dollars(column_name) -%}
    ({{ column_name }} / 100)::numeric(16, 2)
{%- endmacro %}
