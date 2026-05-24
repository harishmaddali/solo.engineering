# Declarative schemas

This directory is the **source of truth** for the database schema.

Files here are concatenated in lexical order (hence the `NN_` prefixes) and
compared against the running database whenever you run `supabase db diff`.
The diff produces a migration in `supabase/migrations/` that, when applied,
brings the database in line with these files.

## Workflow

1. Boot the local stack and apply existing migrations:

   ```bash
   pnpm db:start
   pnpm db:reset
   ```

2. Edit the relevant `NN_*.sql` file (or add a new one).

3. Generate a migration capturing the change:

   ```bash
   pnpm db:diff -- -f add_email_to_profiles
   ```

   The CLI writes a timestamped SQL file under `supabase/migrations/`.

4. Review the generated SQL by hand — diff is best-effort and won't catch
   data migrations, renames vs drop+add, or some constraint edge cases.

5. Apply locally and regenerate types:

   ```bash
   pnpm db:reset
   pnpm db:gen:types
   ```

6. Push to a remote project once you're happy:

   ```bash
   pnpm db:push
   ```

## Conventions

- Prefix files numerically to control concatenation order.
  - `00_extensions.sql` — Postgres extensions
  - `10_*.sql`           — tables, RLS policies
  - `20_*.sql`           — views, functions
  - `30_*.sql`           — triggers
  - `90_*.sql`           — seed-ish constants (rare)
- Keep each table (with its policies, indexes, triggers) in one file.
- Never hand-edit anything in `supabase/migrations/` after it's been
  applied to a shared database — write a new migration instead.
