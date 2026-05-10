{% set inc_load = 1 %}
{% set last_load = 5 %}

{% set cols_list = ['sales_id', 'date_sk', 'gross_amount'] %}

SELECT
    {{ cols_list | join(', ') }}
FROM 
    {{ ref("bronze_sales") }}

{% if inc_load == 1 %}
    
    WHERE date_sk < {{ last_load }}

{% endif %}