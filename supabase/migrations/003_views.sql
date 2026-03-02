-- ============================================================
-- USEFUL VIEWS
-- ============================================================

-- Problems with full hierarchy (area -> subarea -> boulder)
create or replace view problems_full as
select
  p.id,
  p.name_en,
  p.name_zh,
  p.description_en,
  p.description_zh,
  p.v_grade,
  p.font_grade,
  p.start_type,
  p.star_rating,
  p.safety_notes_en,
  p.safety_notes_zh,
  p.first_ascent_name,
  p.first_ascent_date,
  p.beta_video_url,
  p.is_curated,
  p.created_at,
  b.id as boulder_id,
  b.name_en as boulder_name_en,
  b.name_zh as boulder_name_zh,
  b.latitude as boulder_lat,
  b.longitude as boulder_lng,
  s.id as subarea_id,
  s.name_en as subarea_name_en,
  s.name_zh as subarea_name_zh,
  a.id as area_id,
  a.name_en as area_name_en,
  a.name_zh as area_name_zh,
  (select photo_url from problem_photos pp where pp.problem_id = p.id and pp.is_hero = true limit 1) as hero_photo_url
from problems p
join boulders b on b.id = p.boulder_id
join subareas s on s.id = b.subarea_id
join areas a on a.id = s.area_id;

-- User stats view
create or replace view user_stats as
select
  t.user_id,
  count(distinct t.problem_id) filter (where t.tick_type in ('flash', 'send')) as unique_sends,
  max(p.v_grade) filter (where t.tick_type in ('flash', 'send')) as hardest_grade,
  count(*) filter (where t.tick_type = 'flash') as flash_count,
  count(*) filter (where t.tick_type = 'send') as send_count,
  count(*) filter (where t.tick_type = 'repeat') as repeat_count
from ticks t
join problems p on p.id = t.problem_id
group by t.user_id;
