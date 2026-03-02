-- ============================================================
-- STORAGE BUCKETS
-- ============================================================

-- Note: Run these in the Supabase dashboard SQL editor
-- or via the Supabase CLI. Storage bucket creation via SQL
-- requires the storage schema.

insert into storage.buckets (id, name, public)
values ('problem-photos', 'problem-photos', true)
on conflict do nothing;

insert into storage.buckets (id, name, public)
values ('area-photos', 'area-photos', true)
on conflict do nothing;

insert into storage.buckets (id, name, public)
values ('avatars', 'avatars', true)
on conflict do nothing;

-- Storage policies
create policy "Public can view problem photos"
  on storage.objects for select
  using (bucket_id = 'problem-photos');

create policy "Authenticated users can upload problem photos"
  on storage.objects for insert
  with check (bucket_id = 'problem-photos' and auth.role() = 'authenticated');

create policy "Public can view area photos"
  on storage.objects for select
  using (bucket_id = 'area-photos');

create policy "Public can view avatars"
  on storage.objects for select
  using (bucket_id = 'avatars');

create policy "Users can upload own avatar"
  on storage.objects for insert
  with check (bucket_id = 'avatars' and auth.uid()::text = (storage.foldername(name))[1]);
