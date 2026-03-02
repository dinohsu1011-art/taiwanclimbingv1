-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- ============================================================
-- AREAS
-- ============================================================
create table areas (
  id            uuid primary key default uuid_generate_v4(),
  name_en       text not null,
  name_zh       text not null,
  description_en text,
  description_zh text,
  latitude      float not null,
  longitude     float not null,
  photo_url     text,
  is_curated    boolean default false,
  created_at    timestamptz default now()
);

-- ============================================================
-- SUBAREAS
-- ============================================================
create table subareas (
  id            uuid primary key default uuid_generate_v4(),
  area_id       uuid not null references areas(id) on delete cascade,
  name_en       text not null,
  name_zh       text not null,
  description_en text,
  description_zh text,
  latitude      float not null,
  longitude     float not null,
  photo_url     text,
  created_at    timestamptz default now()
);

create index idx_subareas_area_id on subareas(area_id);

-- ============================================================
-- BOULDERS
-- ============================================================
create table boulders (
  id              uuid primary key default uuid_generate_v4(),
  subarea_id      uuid not null references subareas(id) on delete cascade,
  name_en         text not null,
  name_zh         text not null,
  description_en  text,
  description_zh  text,
  latitude        float not null,
  longitude       float not null,
  photo_url       text,
  landing_quality text check (landing_quality in ('flat', 'rocky', 'uneven', 'poor')),
  landing_notes_en text,
  landing_notes_zh text,
  created_at      timestamptz default now()
);

create index idx_boulders_subarea_id on boulders(subarea_id);

-- ============================================================
-- PROBLEMS
-- ============================================================
create table problems (
  id                uuid primary key default uuid_generate_v4(),
  boulder_id        uuid not null references boulders(id) on delete cascade,
  name_en           text not null,
  name_zh           text not null,
  description_en    text,
  description_zh    text,
  v_grade           int not null check (v_grade >= 0 and v_grade <= 17),
  font_grade        text,
  start_type        text check (start_type in ('sit', 'stand')),
  star_rating       float check (star_rating >= 0 and star_rating <= 4),
  safety_notes_en   text,
  safety_notes_zh   text,
  first_ascent_name text,
  first_ascent_date date,
  beta_video_url    text,
  is_curated        boolean default false,
  created_at        timestamptz default now()
);

create index idx_problems_boulder_id on problems(boulder_id);
create index idx_problems_v_grade on problems(v_grade);

-- ============================================================
-- PROBLEM PHOTOS
-- ============================================================
create table problem_photos (
  id          uuid primary key default uuid_generate_v4(),
  problem_id  uuid not null references problems(id) on delete cascade,
  photo_url   text not null,
  is_hero     boolean default false,
  sort_order  int default 0,
  created_at  timestamptz default now()
);

create index idx_problem_photos_problem_id on problem_photos(problem_id);

-- ============================================================
-- PROFILES
-- ============================================================
create table profiles (
  id             uuid primary key references auth.users(id) on delete cascade,
  username       text unique,
  display_name   text,
  avatar_url     text,
  preferred_lang text default 'en' check (preferred_lang in ('en', 'zh')),
  created_at     timestamptz default now()
);

-- Auto-create profile on user signup
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  insert into public.profiles (id, display_name, avatar_url)
  values (
    new.id,
    new.raw_user_meta_data->>'full_name',
    new.raw_user_meta_data->>'avatar_url'
  );
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- ============================================================
-- SESSIONS
-- ============================================================
create table sessions (
  id          uuid primary key default uuid_generate_v4(),
  user_id     uuid not null references profiles(id) on delete cascade,
  area_id     uuid references areas(id) on delete set null,
  date        date not null,
  weather     text,
  temperature int,
  notes       text,
  created_at  timestamptz default now()
);

create index idx_sessions_user_id on sessions(user_id);
create index idx_sessions_date on sessions(date desc);

-- ============================================================
-- TICKS
-- ============================================================
create table ticks (
  id          uuid primary key default uuid_generate_v4(),
  user_id     uuid not null references profiles(id) on delete cascade,
  problem_id  uuid not null references problems(id) on delete cascade,
  tick_type   text not null check (tick_type in ('flash', 'send', 'repeat')),
  session_id  uuid references sessions(id) on delete set null,
  notes       text,
  rating      float check (rating >= 0 and rating <= 5),
  ticked_at   timestamptz not null default now(),
  created_at  timestamptz default now()
);

create index idx_ticks_user_id on ticks(user_id);
create index idx_ticks_problem_id on ticks(problem_id);
create index idx_ticks_ticked_at on ticks(ticked_at desc);
create unique index idx_ticks_unique_send on ticks(user_id, problem_id)
  where tick_type in ('flash', 'send');

-- ============================================================
-- PROJECTS
-- ============================================================
create table projects (
  id          uuid primary key default uuid_generate_v4(),
  user_id     uuid not null references profiles(id) on delete cascade,
  problem_id  uuid not null references problems(id) on delete cascade,
  status      text default 'wishlist' check (status in ('wishlist', 'projecting')),
  notes       text,
  created_at  timestamptz default now(),
  unique(user_id, problem_id)
);

create index idx_projects_user_id on projects(user_id);
