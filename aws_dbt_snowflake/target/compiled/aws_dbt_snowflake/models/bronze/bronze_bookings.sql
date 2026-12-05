

select * from AIRBNB.STAGING.bookings

where CREATED_AT>(Select COALESCE(MAX(CREATED_AT),'1900-01-01') 
    from AIRBNB.bronze.bronze_bookings)





-- 
-- 

-- select * from AIRBNB.STAGING.bookings

-- 
--     where CREATED_AT>(Select COALESCE(MAX(CREATED_AT),'1900-01-01') 
--     from AIRBNB.bronze.bronze_bookings)
-- 