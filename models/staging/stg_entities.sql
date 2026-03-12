MODEL (
  name demo.stg_entities,
  kind FULL,
  grain (url, wikidata_id)
);

select
    url,
    entity_text,
    entity_type,
    wikidata_id,
    cast(confidence as double) as confidence_score
from demo.'raw_entities'
