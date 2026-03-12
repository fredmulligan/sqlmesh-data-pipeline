MODEL (
  name demo.raw_documents,
  kind SEED (
    path '../../seeds/raw_documents.csv'
  ),
  columns (
    url TEXT,
    topic TEXT,
    sentiment TEXT,
    brand_safety TEXT,
    first_seen TEXT
  ),
  grain (url)
);
