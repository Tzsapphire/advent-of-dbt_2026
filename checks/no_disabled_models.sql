-- A check is a query over the dbt information schema.
-- It returns one row per violation, so no rows means it passes.
select unique_id, name, original_file_path
from {{ info_schema('models') }}
where not enabled
