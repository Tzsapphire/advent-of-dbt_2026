
-- with mod as (
select unique_id, name, original_file_path
from {{ info_schema('models') }}
where (meta ->> 'owner') is null
-- )
-- select count(*) 
-- from mod
