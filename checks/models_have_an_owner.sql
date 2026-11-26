-- Every model in this project must have an owner, set with `meta: {owner: ...}`.
select unique_id, name, original_file_path
from {{ info_schema('models') }}
where enabled
  and package_name = '{{ project_name }}'
  and coalesce(meta ->> 'owner', '') = ''
