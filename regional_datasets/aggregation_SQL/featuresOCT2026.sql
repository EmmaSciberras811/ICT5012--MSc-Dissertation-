
SELECT 
    -- Listing identification and location
    d.id_mgwr,
     d.log_price,
    d.latitude,
    d.longitude,

    -- Host characteristics
    d.host_experience_years,
    d.host_is_superhost,
    d.host_total_listings_count,

    -- Listing characteristics
    d.minimum_nights,
    d.maximum_nights,
    d.availability_30,
    d.number_of_reviews_ltm,
    d.review_scores_rating,
    d.instant_bookable,


    -- Neighbourhood price (matched using listing ID)
    np.log_avg_price_12,
    admin.density_class,

    -- Airport distance to listing
    ((ST_Distance(
        ST_SetSRID(ST_MakePoint(d.longitude, d.latitude), 4326)::geography,
        ST_SetSRID(ST_MakePoint(b.lon, b.lat), 4326)::geography
    ) / 1000)::numeric(10,2)) AS distance_to_airport_km,

    -- Tourist attractions within 500m
    (
        SELECT COUNT(*)
        FROM public.tourist_attractions_locations t
        WHERE ST_DWithin(
            ST_SetSRID(ST_MakePoint(d.longitude, d.latitude), 4326)::geography,
            ST_SetSRID(ST_MakePoint(t.lon, t.lat), 4326)::geography,
            500
        )
    ) AS attractions_within_500m,

    -- nearest beach
    (
        SELECT (ST_Distance(
            ST_SetSRID(ST_MakePoint(d.longitude, d.latitude), 4326)::geography,
            mb.geom::geography
        ) / 1000)::numeric(10,2)
        FROM malta_beaches_onshorenew mb
        ORDER BY ST_Distance(
            ST_SetSRID(ST_MakePoint(d.longitude, d.latitude), 4326)::geography,
            mb.geom::geography
        ) ASC
        LIMIT 1
    ) AS distance_to_nearest_beach_km,

    -- bus stops within 500m
    (
        SELECT COUNT(*)
        FROM public.bus_stops_locations bs
        WHERE ST_DWithin(
            ST_SetSRID(ST_MakePoint(d.longitude, d.latitude), 4326)::geography,
            ST_SetSRID(ST_MakePoint(bs.lon, bs.lat), 4326)::geography,
            500
        )
    ) AS bus_stops_within_500m,

    -- nearest hospital

(
    SELECT (
        ST_Distance(
            ST_SetSRID(ST_MakePoint(d.longitude, d.latitude), 4326)::geography,
            ST_SetSRID(ST_MakePoint(h.lon, h.lat), 4326)::geography
        ) / 1000
    )::numeric(10,2)
    FROM malta_hospitals h
    ORDER BY ST_Distance(
        ST_SetSRID(ST_MakePoint(d.longitude, d.latitude), 4326)::geography,
        ST_SetSRID(ST_MakePoint(h.lon, h.lat), 4326)::geography
    )
    LIMIT 1
) AS distance_to_nearest_hospital_km,

	    -- max distance among 5 nearest restaurants
    (SELECT MAX(ST_Distance(
                ST_SetSRID(ST_MakePoint(d.longitude, d.latitude), 4326)::geography,
                ST_SetSRID(ST_MakePoint(r.lon, r.lat), 4326)::geography
           )/1000)  -- in km
     FROM (
         SELECT lon, lat
         FROM restaurants_locations r
         ORDER BY ST_Distance(
                     ST_SetSRID(ST_MakePoint(d.longitude, d.latitude), 4326)::geography,
                     ST_SetSRID(ST_MakePoint(r.lon, r.lat), 4326)::geography
                 )
         LIMIT 5
     ) AS r
    ) AS max_distance_to_5_nearest_restaurants_km

FROM all_dqii_aggregated d

LEFT JOIN public."AdministrativeUnitsAndBoundaries — AdministrativeUnit" admin
    ON LOWER(d.region_name) = LOWER(admin.text) --matching town name 

-- Airport
CROSS JOIN (
    SELECT lon, lat
    FROM public.bus_stops_locations
    WHERE place_id = 'ChIJ9yL4B15aDhMRHuEkxplqDFE'
) b

LEFT JOIN public.neighbour_price np
    ON d.id = np.id

WHERE d.region = 'Gozo and Comino'
ORDER BY d.id;