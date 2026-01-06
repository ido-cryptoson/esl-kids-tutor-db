# ESL Kids Tutor - Database

Supabase database schemas, migrations, and configuration for the ESL Kids Tutor platform.

## Setup

1. Create a new Supabase project at https://supabase.com
2. Run the migrations in order:
   ```bash
   # Run each SQL file in the supabase SQL editor
   migrations/01_initial_schema.sql
   migrations/02_rls_policies.sql
   migrations/03_seed_data.sql
   ```

## Database Schema

### Tables

- **profiles** - Parent user profiles (extends Supabase auth.users)
- **children** - Child profiles linked to parents
- **lessons** - Lesson content and curriculum
- **lesson_sessions** - Tracking of completed lesson sessions
- **progress** - Overall learning progress tracking
- **gamification** - XP, streaks, and achievements
- **subscriptions** - Payment and subscription data

## Environment Variables

Add these to your Next.js app:

```env
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_anon_key
SUPABASE_SERVICE_ROLE_KEY=your_service_role_key
```
