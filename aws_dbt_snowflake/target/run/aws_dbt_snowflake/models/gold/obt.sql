
  
    

create or replace transient table AIRBNB.gold.obt
    
    
    
    
    

    as (



-- SQL using Jinja

Select 
    
        silver_bookings.*,
    
        silver_listings.HOST_ID,silver_listings.PROPERTY_TYPE,silver_listings.ROOM_TYPE,silver_listings.City,silver_listings.COUNTRY,silver_listings.accommodates,silver_listings.BEDROOMS,silver_listings.BATHROOMS,silver_listings.PRICE_PER_NIGHT,silver_listings.TAG_PRICE_PER_NIGHT,silver_listings.CREATED_AT as LISTINGS_CREATED_AT,
    
        silver_hosts.HOST_NAME,silver_hosts.HOST_SINCE,silver_hosts.IS_SUPERHOST,silver_hosts.RESPONSE_RATE,silver_hosts.RESPONSE_RATE_QUALITY as RESPONSE_RATE_QUALITY,silver_hosts.CREATED_AT as HOST_CREATED_AT
    

From 
    
    
        AIRBNB.silver.silver_BOOKINGS as silver_bookings
    
    
    
        LEFT JOIN AIRBNB.silver.silver_LISTINGS as silver_listings
        ON silver_bookings.listing_id = silver_listings.listing_id
    
    
    
        LEFT JOIN AIRBNB.silver.silver_HOSTS as silver_hosts
        ON silver_listings.host_id = silver_hosts.host_id
    
    
    )
;


  