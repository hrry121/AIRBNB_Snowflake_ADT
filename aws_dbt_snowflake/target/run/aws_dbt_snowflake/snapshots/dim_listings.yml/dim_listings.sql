
      
  
    

create or replace transient table AIRBNB.gold.dim_listings
    
    
    
    
    

    as (
    

    select *,
        md5(coalesce(cast(LISTING_ID as varchar ), '')
         || '|' || coalesce(cast(LISTINGS_CREATED_AT as varchar ), '')
        ) as dbt_scd_id,
        LISTINGS_CREATED_AT as dbt_updated_at,
        LISTINGS_CREATED_AT as dbt_valid_from,
        
  
  coalesce(nullif(LISTINGS_CREATED_AT, LISTINGS_CREATED_AT), to_date('9999-12-31', 'YYYY-MM-DD'))
  as dbt_valid_to
from (
        with __dbt__cte__listings as (


WITH listings AS 
(
    SELECT 
        LISTING_ID,
        PROPERTY_TYPE,
        ROOM_TYPE,
        CITY,
        COUNTRY,
        TAG_PRICE_PER_NIGHT,
        LISTINGS_CREATED_AT
    FROM 
        AIRBNB.gold.obt
)
SELECT * FROM listings
) select * from __dbt__cte__listings
    ) sbq



    )
;


  
  