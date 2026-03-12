MODEL (
  name demo.stg_documents,
  kind FULL,
  grain (url)
);

select
    url,
    topic,
    sentiment,
    brand_safety,
    cast(first_seen as date) as first_seen_date
from demo.'raw_documents'
