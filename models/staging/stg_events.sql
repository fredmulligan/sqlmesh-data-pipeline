MODEL (
  name demo.stg_events,
  kind FULL,
  grain (event_id)
);

select
    event_id,
    url,
    cast(timestamp as timestamp) as event_timestamp,
    geo as country_code,
    device as device_type,
    CASE WHEN device = 'mobile' THEN TRUE ELSE FALSE END AS is_mobile,
    CASE WHEN geo IN ('UK', 'GB') THEN 'UK'
         WHEN geo IN ('ZA', 'ZAF') THEN 'ZA'
         WHEN geo IN ('US', 'USA') THEN 'US'
         WHEN geo IN ('AU', 'AUS') THEN 'AU'
         ELSE 'Other' END AS country_group
from demo.'raw_events'