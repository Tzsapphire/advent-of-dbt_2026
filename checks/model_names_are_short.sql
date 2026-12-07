-- with mod_name_count as (

    select unique_id, name, original_file_path
from {{ info_schema('models') }}
where len(string_split(name, '_')) > 3

-- )

-- select count(*) from mod_name_count
