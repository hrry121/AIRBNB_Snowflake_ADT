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