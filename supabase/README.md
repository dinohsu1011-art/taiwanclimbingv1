# Supabase Migrations

## How to apply

1. Go to your Supabase project: https://csfcmilrfrhokmhafrvy.supabase.co
2. Navigate to **SQL Editor**
3. Run each migration file in order:
   - `001_initial_schema.sql`
   - `002_rls_policies.sql`
   - `003_views.sql`
   - `004_storage.sql`
4. To seed test data, edit `seed_template.sql` with your real data and run it.

## Notes
- Storage bucket creation (`004_storage.sql`) requires the `storage` schema to be available.
  If it fails, create the buckets manually in Supabase Dashboard → Storage.
- RLS is enabled on all user-data tables. Public tables (areas, boulders, problems) are readable by everyone.
