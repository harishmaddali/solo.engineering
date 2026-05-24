# @app/app

Unified Next.js application combining:

- **UI** — React Server Components + client components under `src/app/`
- **API** — Route Handlers under `src/app/api/` (the former Fastify backend)
- **Database** — Supabase project under `supabase/` with `@supabase/ssr` clients in `src/lib/supabase/`. Schema is **declarative** — edit `supabase/schemas/*.sql` and let the CLI generate migrations.

## Dev

```bash
pnpm install                 # at repo root, once

pnpm --filter @app/app db:start   # boots local Supabase (Docker required)
pnpm --filter @app/app dev        # Next.js on http://localhost:3001
```

Or from the root:

```bash
pnpm db:start
pnpm dev:app
```

## Useful endpoints

- `GET /` — landing
- `GET /api/health` — liveness probe
- `GET /api/profiles` — list profiles via Supabase
- `POST /api/profiles` — create profile (`{ "username": "..." }`)

## Supabase

Local stack defaults (see `supabase/config.toml`):

- API:    http://127.0.0.1:54321
- DB:     postgresql://postgres:postgres@127.0.0.1:54322/postgres
- Studio: http://127.0.0.1:54323
- Mail:   http://127.0.0.1:54324

### Declarative schemas

The schema lives in `supabase/schemas/*.sql` — those files are the source
of truth. The CLI is configured (via `[db.migrations].schema_paths` in
`supabase/config.toml`) to read them when computing diffs.

Typical change flow:

```bash
# 1. Edit a file under supabase/schemas/, e.g. 10_profiles.sql

# 2. Generate a migration from the diff between schemas and the live DB
pnpm db:diff -- -f add_email_to_profiles

# 3. Review the generated SQL under supabase/migrations/

# 4. Apply locally + regenerate types
pnpm db:reset
pnpm db:gen:types

# 5. Push to a remote project
pnpm db:push
```

See `supabase/schemas/README.md` for conventions.
