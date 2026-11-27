{% macro generate_schema_name(custom_schema_name, node) %}

    {# no custom schema: the target's schema (main) #}
    {% if custom_schema_name is none %}
        {{ target.schema }}

    {# a custom schema is used as it is: `raw` for the seeds, a namespace in a catalog... #}
    {% else %}
        {{ custom_schema_name | trim }}
    {% endif %}

{% endmacro %}
