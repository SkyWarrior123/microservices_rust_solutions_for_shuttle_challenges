-- Enable the pg_trgm extension for trigram-based text searching.
CREATE EXTENSION IF NOT EXISTS pg_trgm;

-- Create GIN indexes using trigram operations for efficient ILIKE searches.
-- 'gin_trgm_ops' specifies that the index uses trigram operations.
CREATE INDEX IF NOT EXISTS species_name_gin_trgm_idx ON species USING GIN (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS species_scientific_name_gin_trgm_idx ON species USING GIN (scientific_name gin_trgm_ops);
