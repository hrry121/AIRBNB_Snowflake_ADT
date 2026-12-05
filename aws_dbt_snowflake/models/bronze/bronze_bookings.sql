
{{ config(materialized='incremental')}}

select * from {{ source('staging','bookings')}}
{% if is_incremental() %}
where CREATED_AT>(Select COALESCE(MAX(CREATED_AT),'1900-01-01') 
    from {{ this }})
{% endif %}




-- {% set incremental_flag=1 %}
-- {% set incremental_col='CREATED_AT' %}

-- select * from {{source('staging','bookings')}}

-- {% if incremental_flag==1%}
--     where {{ incremental_col}}>(Select COALESCE(MAX({{incremental_col}}),'1900-01-01') 
--     from {{ this }})
-- {% endif %}  