-- Initial PostgreSQL setup for n8n
-- This file is optional and will be executed when the PostgreSQL container is first created

-- Create extensions if needed
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Set default encoding
SET client_encoding = 'UTF8';

-- Performance tuning for n8n (optional)
ALTER SYSTEM SET shared_buffers = '256MB';
ALTER SYSTEM SET effective_cache_size = '1GB';
ALTER SYSTEM SET maintenance_work_mem = '64MB';
ALTER SYSTEM SET checkpoint_completion_target = 0.9;
ALTER SYSTEM SET wal_buffers = '16MB';
ALTER SYSTEM SET default_statistics_target = 100;
ALTER SYSTEM SET random_page_cost = 1.1;

-- Grant all privileges on database to n8n user
GRANT ALL PRIVILEGES ON DATABASE n8n TO n8n;

-- Log successful initialization
DO $$
BEGIN
    RAISE NOTICE 'PostgreSQL database for n8n has been initialized successfully!';
END
$$;
