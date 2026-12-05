

select * from AIRBNB.STAGING.listings

where CREATED_AT>(Select COALESCE(MAX(CREATED_AT),'1900-01-01') 
    from AIRBNB.bronze.bronze_listings)



-- 
-- 

-- select * from AIRBNB.STAGING.listings

-- 
--     where CREATED_AT>(Select COALESCE(MAX(CREATED_AT),'1900-01-01') 
--     from AIRBNB.bronze.bronze_listings)
-- 