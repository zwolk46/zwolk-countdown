# zwolk-countdown

Countdown tracker at `countdowns.zwolk.com`. Static `index.html` +
`api/countdowns.js` Vercel serverless function that reads/writes a
Supabase row.

## Storage

Single Supabase table, single row, key-value shape:

- Table: `app_state (key text pk, value jsonb, updated_at timestamptz)`
- Row: `key='countdowns'`, `value=[{id,title,target,tz}, ...]`

Schema lives at `supabase/schema.sql`. Run it once in the Supabase SQL
editor when setting up the project.

### Required Vercel env vars

Auto-populated if you add the Supabase integration in Vercel:

- `SUPABASE_URL`
- `SUPABASE_SERVICE_ROLE_KEY`

If saves aren't working, check these are present in Vercel → Project
Settings → Environment Variables, and that the Supabase integration is
linked to this project.

## Password gate

Every request passes through `middleware.js` (Vercel Edge). See
`zwolk-main/CLAUDE.md` for the architecture.
