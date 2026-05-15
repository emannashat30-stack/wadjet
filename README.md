# Wadjet GRC

Governance, Risk, and Compliance platform prototype for banking and regulated environments.

## Current Architecture

This version runs as a production-ready prototype using an in-memory data store in `backend/src/models/dataStore.ts`.

PostgreSQL is not required for the current demo runtime. The repository still keeps shared database/schema packages under `lib/` so the backend can be moved back to a persistent `@workspace/db` implementation later, but all mounted API routes currently use the in-memory store for consistency.

## Project Structure

```text
backend/                 Express API server
frontend/                React + Vite application
lib/api-spec/            OpenAPI specification
lib/api-client-react/    Generated React API client
lib/api-zod/             Generated validation/types package
lib/db/                  Database schema package kept for future persistence
scripts/                 Utility and seed scripts
```

## Prerequisites

- Node.js 18+
- pnpm

## Quick Start

```bash
pnpm install
pnpm --filter @workspace/backend dev
pnpm --filter @workspace/frontend dev
```

## URLs

- Frontend: `http://localhost:5173`
- Backend API: `http://localhost:5000`
- API docs: `http://localhost:5000/api/docs`

## Environment

Backend `.env`:

```env
PORT=5000
API_KEY=dev-api-key-change-in-production
ALLOWED_ORIGINS=http://localhost:5173
NODE_ENV=development
```

Frontend `.env`:

```env
VITE_API_URL=http://localhost:5000
VITE_API_KEY=dev-api-key-change-in-production
```

## API Route Alignment

Mounted routes are aligned with the OpenAPI paths where applicable:

- `/api/frameworks`
- `/api/controls`
- `/api/control-mappings`
- `/api/ai-mapping`
- `/api/risks`
- `/api/evidence`
- `/api/assessments`
- `/api/findings`
- `/api/remediations`
- `/api/automation-rules`
- `/api/activity`
- `/api/data-breaches`
- `/api/pia-records`
- `/api/dashboard`
- `/api/dashboard/report-data`
- `/api/integrations`
- `/api/soc`
- `/api/soc2`

`/api/automation` is kept as a compatibility alias for older frontend calls.

## Development Checks

```bash
pnpm typecheck
pnpm build
```
