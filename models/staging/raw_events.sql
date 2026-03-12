MODEL (
  name demo.raw_events,
  kind SEED (
    path '../../seeds/raw_events.csv'
  ),
  columns (
    event_id INTEGER,
    url TEXT,
    timestamp TEXT,
    geo TEXT,
    device TEXT
  ),
  grain (event_id)
);
