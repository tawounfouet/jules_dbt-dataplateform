{% macro get_source_path(source_name, table_name) %}

  {% if target.name == 'prod' %}
      {# In production, we assume data is loaded in Postgres in a 'raw' schema (or a schema named after the source). #}
      {{ source(source_name, table_name) }}
  {% else %}
      {# In local dev (DuckDB), we read directly from the JSON files in the datalake. #}
      {% if source_name == 'books_toscrape' %}
          {% set file_path = "'./data/datalake/raw/books_toscrape/" ~ table_name ~ "/*/*.json'" %}
          read_json_auto({{ file_path }})
      {% elif source_name == 'imf' %}
          {% set file_path = "'./data/datalake/raw/imf/" ~ table_name ~ "/*/*.json'" %}
          read_json_auto({{ file_path }})
      {% else %}
          {{ exceptions.raise_compiler_error("Unknown source name for DuckDB read: " ~ source_name) }}
      {% endif %}
  {% endif %}

{% endmacro %}
