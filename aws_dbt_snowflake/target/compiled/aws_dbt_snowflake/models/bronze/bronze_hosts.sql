

select * from AIRBNB.STAGING.hosts

where CREATED_AT>(Select COALESCE(MAX(CREATED_AT),'1900-01-01') 
    from AIRBNB.bronze.bronze_hosts)







-- 
-- 

-- select * from AIRBNB.STAGING.hosts

-- 
--     where CREATED_AT>(Select COALESCE(MAX(CREATED_AT),'1900-01-01') 
--     from AIRBNB.bronze.bronze_hosts)
-- 