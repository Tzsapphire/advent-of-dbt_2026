-- A model's name may have at most three words, counting the parts between underscores.
select unique_id, name, len(string_split(name, '_')) as words
from {{ info_schema('models') }}
where enabled
  and package_name = '{{ project_name }}'
  and len(string_split(name, '_')) > 3
