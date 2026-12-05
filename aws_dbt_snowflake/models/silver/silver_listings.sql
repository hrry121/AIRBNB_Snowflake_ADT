

Select      
    LISTING_ID,HOST_ID,{{trimmer('PROPERTY_TYPE')}}as PROPERTY_TYPE,ROOM_TYPE ,Bedrooms, Bathrooms,city,country,accommodates,
    PRICE_PER_NIGHT,{{ tag('PRICE_PER_NIGHT') }} as TAG_PRICE_PER_NIGHT, CREATED_AT from
    {{ ref("bronze_listings")}}