{% macro tz_to_utc(col_expression, tz='Europe/Kyiv') -%}
  to_utc_timestamp({{ col_expression }}, '{{ tz }}')
{%- endmacro %}

{% macro utc_to_tz(col_expression, tz='America/New_York') -%}
  from_utc_timestamp({{ col_expression }}, '{{ tz }}')
{%- endmacro %}
