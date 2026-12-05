
  
    

create or replace transient table AIRBNB.silver.silver_listings
    
    
    
    
    

    as (Select      
    LISTING_ID,HOST_ID,
    UPPER(TRIM(PROPERTY_TYPE))
as PROPERTY_TYPE,ROOM_TYPE ,Bedrooms, Bathrooms,city,country,accommodates,
    PRICE_PER_NIGHT,

    CASE
        WHEN PRICE_PER_NIGHT < 100 THEN 'LOW'
        WHEN PRICE_PER_NIGHT < 200 THEN 'MEDIUM'
        ELSE 'HIGH'
    END

 as TAG_PRICE_PER_NIGHT, CREATED_AT from
    AIRBNB.bronze.bronze_listings
    )
;


  