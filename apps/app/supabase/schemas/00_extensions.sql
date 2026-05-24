-- Declarative schema: Postgres extensions used across the database.
-- Edit this file, then run `pnpm db:diff -- -f <name>` to generate a migration.

create extension if not exists "uuid-ossp";
