-- ============================================================
-- ROW LEVEL SECURITY POLICIES
-- ============================================================

-- Areas, subareas, boulders, problems: public read, admin write
alter table areas enable row level security;
alter table subareas enable row level security;
alter table boulders enable row level security;
alter table problems enable row level security;
alter table problem_photos enable row level security;

create policy "Public can read areas" on areas for select using (true);
create policy "Public can read subareas" on subareas for select using (true);
create policy "Public can read boulders" on boulders for select using (true);
create policy "Public can read problems" on problems for select using (true);
create policy "Public can read problem photos" on problem_photos for select using (true);

-- Profiles: users can read all, write own
alter table profiles enable row level security;
create policy "Public can read profiles" on profiles for select using (true);
create policy "Users can update own profile" on profiles
  for update using (auth.uid() = id);

-- Ticks: users manage their own
alter table ticks enable row level security;
create policy "Users can read own ticks" on ticks
  for select using (auth.uid() = user_id);
create policy "Users can insert own ticks" on ticks
  for insert with check (auth.uid() = user_id);
create policy "Users can update own ticks" on ticks
  for update using (auth.uid() = user_id);
create policy "Users can delete own ticks" on ticks
  for delete using (auth.uid() = user_id);

-- Projects: users manage their own
alter table projects enable row level security;
create policy "Users can read own projects" on projects
  for select using (auth.uid() = user_id);
create policy "Users can insert own projects" on projects
  for insert with check (auth.uid() = user_id);
create policy "Users can update own projects" on projects
  for update using (auth.uid() = user_id);
create policy "Users can delete own projects" on projects
  for delete using (auth.uid() = user_id);

-- Sessions: users manage their own
alter table sessions enable row level security;
create policy "Users can read own sessions" on sessions
  for select using (auth.uid() = user_id);
create policy "Users can insert own sessions" on sessions
  for insert with check (auth.uid() = user_id);
create policy "Users can update own sessions" on sessions
  for update using (auth.uid() = user_id);
create policy "Users can delete own sessions" on sessions
  for delete using (auth.uid() = user_id);
