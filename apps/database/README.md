# @app/database

Supabase project for local development.

## Requirements

- Docker (used by the Supabase CLI to run Postgres locally)
- The `supabase` CLI is installed as a dev dependency of this package

## Common commands

From the monorepo root:

```bash
pnpm db:start    # boots local Supabase stack (postgres, studio, auth, storage, ...)
pnpm db:stop     # shuts the stack down
pnpm db:reset    # rebuilds the db from migrations + seed.sql
```

Or directly inside this package:

```bash
pnpm start
pnpm migration:new add_some_table
pnpm gen:types
```

Local URLs (defaults in `supabase/config.toml`):

- API:    http://127.0.0.1:54321
- DB:     postgresql://postgres:postgres@127.0.0.1:54322/postgres
- Studio: http://127.0.0.1:54323
- Mail:   http://127.0.0.1:54324
