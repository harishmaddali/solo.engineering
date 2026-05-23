# solo.engineering

The complete platform for one person engineering teams.

This repository is a [pnpm workspace](https://pnpm.io/workspaces) monorepo.

## Layout

```
.
├── apps/
│   ├── landing/    # Marketing site (Next.js 15 + React 19)
│   ├── web/        # Product SPA (React 19 + Vite)
│   ├── database/   # Supabase project (CLI + migrations)
│   └── backend/    # API server (Node + Fastify + TypeScript)
├── package.json
├── pnpm-workspace.yaml
└── tsconfig.base.json
```

## Requirements

- Node.js >= 20
- pnpm >= 10 (`corepack enable` or `npm i -g pnpm`)
- Docker (for `apps/database` / Supabase local dev)

## Getting started

```bash
pnpm install
```

### Run everything in parallel

```bash
pnpm dev
```

### Run a single app

```bash
pnpm dev:landing   # http://localhost:3000
pnpm dev:web       # http://localhost:5173
pnpm dev:backend   # http://localhost:4000
pnpm db:start      # Supabase: 54321 (api), 54322 (db), 54323 (studio)
```

### Build / lint / test

```bash
pnpm build
pnpm lint
pnpm test
```

## Apps

| Package         | Stack                       | Default port |
| --------------- | --------------------------- | ------------ |
| `@app/landing`  | Next.js 15, React 19, TS    | 3000         |
| `@app/web`      | React 19, Vite, TS          | 5173         |
| `@app/backend`  | Node 20, Fastify 5, TS      | 4000         |
| `@app/database` | Supabase CLI (Postgres 15)  | 54321/54322/54323 |

See each app's `README` (where present) and `package.json` for details.
