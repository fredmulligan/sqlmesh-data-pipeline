MODEL (
  name demo.mart_entity_daily,
  kind FULL,
  grain (wikidata_id, event_date)
);

SELECT
    wikidata_id,
    entity_text,
    entity_type,
    CAST(event_timestamp AS DATE) AS event_date,
    COUNT(*) AS total_events,
    COUNT(DISTINCT url) AS distinct_documents,
    COUNT(CASE WHEN country_code = 'UK' THEN 1 END) AS events_uk,
    COUNT(CASE WHEN country_code = 'ZA' THEN 1 END) AS events_za,
    COUNT(CASE WHEN country_code = 'US' THEN 1 END) AS events_us,
    COUNT(CASE WHEN country_code = 'AU' THEN 1 END) AS events_au,
    COUNT(CASE WHEN device_type = 'mobile' THEN 1 END) AS events_mobile,
    COUNT(CASE WHEN device_type = 'desktop' THEN 1 END) AS events_desktop,
    COUNT(CASE WHEN sentiment = 'positive' THEN 1 END) AS events_positive,
    COUNT(CASE WHEN sentiment = 'negative' THEN 1 END) AS events_negative
FROM demo.int_events_with_entities
WHERE wikidata_id IS NOT NULL
GROUP BY 1, 2, 3, 4
