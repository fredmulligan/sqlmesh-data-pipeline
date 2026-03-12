MODEL (
  name demo.raw_entities,
  kind SEED (
    path '../../seeds/raw_entities.csv'
  ),
  columns (
    url TEXT,
    entity_text TEXT,
    entity_type TEXT,
    wikidata_id TEXT,
    confidence TEXT
  ),
  grain (url, wikidata_id)
);
