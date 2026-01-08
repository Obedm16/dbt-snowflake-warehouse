SELECT
  city_code,
  city,
  month,
  avg_temp_fahrenheit,
  {{ to_celsius('avg_temp_fahrenheit') }}
  as avg_temp_celsius
FROM (
  SELECT
    1 AS city_code,
    'Unknown' AS city,
    '2020-01' AS month,
    32.0 AS avg_temp_fahrenheit
) AS city_temperature