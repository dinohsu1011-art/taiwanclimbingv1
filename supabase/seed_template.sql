-- ============================================================
-- SEED DATA TEMPLATE
-- Taiwan Climbing -- replace with real data
-- ============================================================

-- Insert Areas
insert into areas (id, name_en, name_zh, description_en, description_zh, latitude, longitude, is_curated)
values
  (uuid_generate_v4(), 'Longdong', '龍洞', 'Premier sea cliff bouldering area in northeast Taiwan', '台灣東北部頂級海蝕洞抱石岩區', 25.1069, 121.9239, true),
  (uuid_generate_v4(), 'Jiufen', '九份', 'Bouldering area near Jiufen old street', '九份老街附近的抱石岩區', 25.1092, 121.8441, false);

-- Insert Subareas (replace area_id with actual UUIDs after inserting areas)
-- insert into subareas (area_id, name_en, name_zh, latitude, longitude)
-- values (...);

-- Insert Boulders
-- insert into boulders (subarea_id, name_en, name_zh, latitude, longitude, landing_quality)
-- values (...);

-- Insert Problems
-- insert into problems (boulder_id, name_en, name_zh, v_grade, font_grade, start_type, star_rating)
-- values (...);
