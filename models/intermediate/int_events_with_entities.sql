MODEL (
  name demo.int_events_with_entities,
  kind FULL,
  grain (event_id, wikidata_id)
);

SELECT
    e.event_id,
    e.url,
    e.event_timestamp,
    e.country_code,
    e.device_type,
    ent.entity_text,
    ent.entity_type,
    ent.wikidata_id,
    ent.confidence_score,
    d.topic,
    d.sentiment
FROM demo.stg_events e
LEFT JOIN demo.stg_entities ent ON e.url = ent.url
LEFT JOIN demo.stg_documents d ON e.url = d.url
