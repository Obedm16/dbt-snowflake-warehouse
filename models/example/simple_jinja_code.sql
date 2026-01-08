{# This is a sample jinja code that SELECT to print ount numbers from 1 - 9 #}
{% set max_num = 10 %}
{% for i in range(max_num) %}
  SELECT {{ i }} num
  {% if not loop.last %}
    UNION
  {% endif %}
{% endfor %}