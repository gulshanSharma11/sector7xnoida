-- Run ONCE on production phpMyAdmin.
-- Covers: (1) merging the Dr Rajiv Sekhri duplicate, (2) fixing Dr Amit
-- Sachdeva's wrong specialization, (3) moving Dr Sharvani Mishra out of
-- Doctors into Home Tuition (she's a tutor, not a doctor), (4) splitting
-- a dedicated Malish/Massage category out of Beauty Salon & Spa,
-- (5) broadening German Language Classes -> Language Classes,
-- (6) broadening Bathroom & Washroom Cleaner -> include repair work,
-- (7) the new Dec 11 Mahagun Moderne data batch.
SET NAMES utf8mb4;

-- =====================================================================
-- 1) Merge duplicate "Dr Rajiv Sekhri" (id 135 = "D Block Sector 62
--    Noida", id 136 = "Sector 62 Noida" -- same phone, same 40+ society
--    links). Keep 135 (richer address), fold 136's links into it, delete
--    136 (cascades its phone row and society_providers rows).
-- =====================================================================
INSERT IGNORE INTO society_providers (society_id, category_id, provider_id)
  SELECT society_id, category_id, 135 FROM society_providers WHERE provider_id = 136;
DELETE FROM providers WHERE id = 136;

-- =====================================================================
-- 2) Dr Amit Sachdeva is a General Physician, not a Dentist.
-- =====================================================================
UPDATE providers SET specialization = 'Physician' WHERE id = 120;

-- =====================================================================
-- 3) Dr Sharvani Mishra: specialization field actually describes a
--    Class-8 Science & Maths tutor, not a medical specialty. Move her
--    out of Doctors & Physiotherapy into the Home Tuition subcategory
--    "General / All Subjects Tuition" (id 58) everywhere she's listed,
--    and clean up the specialization text.
-- =====================================================================
SET @doctors := (SELECT id FROM categories WHERE slug = 'doctors');
SET @general_tuition := (SELECT id FROM categories WHERE slug = 'general-tuition');
UPDATE society_providers SET category_id = @general_tuition
  WHERE provider_id IN (
    SELECT provider_id FROM provider_phones WHERE REPLACE(REPLACE(REPLACE(tel,'+91',''),'-',''),' ','') LIKE '%7835867519'
  ) AND category_id = @doctors;
UPDATE providers SET specialization = 'Science & Maths (Class 8)'
  WHERE id IN (SELECT provider_id FROM provider_phones WHERE REPLACE(REPLACE(REPLACE(tel,'+91',''),'-',''),' ','') LIKE '%7835867519');

-- =====================================================================
-- 4) Split a dedicated "Malish / Massage Service" category out of
--    Beauty Salon & Spa (boss's explicit instruction). Moves every
--    malish-named provider currently under Beauty Salon & Spa,
--    sitewide (not just Mahagun Moderne).
-- =====================================================================
INSERT IGNORE INTO categories (name, slug, icon, parent_id) VALUES
  ('Malish / Massage Service', 'malish-massage', '💆', NULL);
SET @malish := (SELECT id FROM categories WHERE slug = 'malish-massage');
SET @beauty := (SELECT id FROM categories WHERE slug = 'beauty-salon-spa');
-- Matched by phone number, not raw id, since our test mirror's ids have
-- drifted from production in this range (same lesson as the earlier
-- fix_id_drift_round2_correction.sql).
UPDATE society_providers SET category_id = @malish
  WHERE category_id = @beauty AND provider_id IN (
    SELECT provider_id FROM provider_phones WHERE REPLACE(REPLACE(REPLACE(tel,'+91',''),'-',''),' ','') IN
    ('8882851280','8750696250','9718051972','7042259693','8505861590','7042845090','7838462836','9319613676')
  );

-- =====================================================================
-- 5) Broaden "German Language Classes" -> "Language Classes" (same id/
--    slug, so URLs don't break) to also cover the new Hindi & Sanskrit
--    tutor, consistent with the "broaden, don't duplicate" pattern.
-- =====================================================================
UPDATE categories SET name = 'Language Classes' WHERE slug = 'german-classes';

-- =====================================================================
-- 6) Broaden "Bathroom & Washroom Cleaner" -> include basin/fitting
--    repair (same id/slug) for the new Dec 11 contact.
-- =====================================================================
UPDATE categories SET name = 'Bathroom & Washroom Cleaner / Repair' WHERE slug = 'bathroom-cleaner';

-- =====================================================================
-- 7) New Dec 11 data batch for Mahagun Moderne.
--    Khan Mixer Grinder (7834818658) was SKIPPED: exact phone match to
--    the already-listed "Mixi Repair MM".
-- =====================================================================
SET @mahagun         := (SELECT id FROM societies WHERE slug = 'mahagun-moderne' LIMIT 1);
SET @appliance        := (SELECT id FROM categories WHERE slug = 'appliance-repair');
SET @interior         := (SELECT id FROM categories WHERE slug = 'interior-designers');
SET @language_classes := (SELECT id FROM categories WHERE slug = 'german-classes');
SET @doctors_cat      := (SELECT id FROM categories WHERE slug = 'doctors');
SET @beauty_cat       := (SELECT id FROM categories WHERE slug = 'beauty-salon-spa');
SET @tour_travel      := (SELECT id FROM categories WHERE slug = 'tour-travels-taxi-driver');
SET @bathroom_cat     := (SELECT id FROM categories WHERE slug = 'bathroom-cleaner');
SET @lawyer_cat       := (SELECT id FROM categories WHERE slug = 'lawyer');

-- 7a) Glen Chimney Repair Mahagun Moderne -> Appliance Repair
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('mm-11dec-1-glen-chimney', 'Glen Chimney Repair Mahagun Moderne', '', 'Chimney & Gas Stove Repair', '', '', '', 5);
SET @glen := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@glen, '82857 70601', '+918285770601', '918285770601', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id) VALUES (@mahagun, @appliance, @glen);

-- 7b) Deepak Bajaj (paint, hardware, sanitary, wallpaper, blinds, flooring) -> Interior Designers
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('mm-11dec-2-deepak-bajaj', 'Deepak Bajaj', '', 'Paint, Hardware & Wallpaper',
  'Deals in paint, hardware, sanitary, wallpaper, blinds and flooring.', '', '', 5);
SET @deepak := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@deepak, '92115 50844', '+919211550844', '919211550844', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id) VALUES (@mahagun, @interior, @deepak);

-- 7c) Rita Raj (Hindi & Sanskrit tutor) -> Home Tuition > Language Classes
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('mm-11dec-3-rita-raj', 'Rita Raj Ma''am', '', 'Hindi & Sanskrit', '', '', '', 5);
SET @rita := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@rita, '94027 21020', '+919402721020', '919402721020', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id) VALUES (@mahagun, @language_classes, @rita);

-- 7d) Quality Elder Home Pvt Ltd (medical equipment on rent) -> Doctors & Physiotherapy
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('mm-11dec-4-quality-elder-home', 'Quality Elder Home Pvt Ltd', '', 'Medical Equipment on Rent', '', '', '', 5);
SET @qeh := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@qeh, '83760 23642', '+918376023642', '918376023642', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id) VALUES (@mahagun, @doctors_cat, @qeh);

-- 7e) Saumya Swarna Gulati (makeup artist, home service) -> Beauty Salon & Spa
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('mm-11dec-5-saumya-makeup', 'Saumya Swarna Gulati', '', 'Makeup Artist (Home Service)', '', '', '', 5);
SET @saumya := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@saumya, '98739 25901', '+919873925901', '919873925901', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id) VALUES (@mahagun, @beauty_cat, @saumya);

-- 7f) Subah (makeup artist, home service) -> Beauty Salon & Spa
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('mm-11dec-6-subah-makeup', 'Subah', '', 'Makeup Artist (Home Service)', '', '', '', 5);
SET @subah := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@subah, '98115 94913', '+919811594913', '919811594913', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id) VALUES (@mahagun, @beauty_cat, @subah);

-- 7g) Dharam Raj Singh Baisoya (Cab/Taxi) -> Tour, Travels, Taxi & Driver Services
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('mm-11dec-7-dharam-raj-taxi', 'Dharam Raj Singh Baisoya (Cab/Taxi)', '', 'Taxi Service', '', '', '', 5);
SET @dharam := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@dharam, '98712 52672', '+919871252672', '919871252672', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id) VALUES (@mahagun, @tour_travel, @dharam);

-- 7h) Jitender Kumar Taxi -> Tour, Travels, Taxi & Driver Services
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('mm-11dec-8-jitender-taxi', 'Jitender Kumar Taxi', '', 'Taxi Service', '', '', '', 5);
SET @jitender := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@jitender, '99111 54645', '+919911154645', '919911154645', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id) VALUES (@mahagun, @tour_travel, @jitender);

-- 7i) Dr Pankaj (Orthopedic) -> Doctors & Physiotherapy
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('mm-11dec-9-dr-pankaj', 'Dr Pankaj', '', 'Orthopedic', '', '', '', 5);
SET @pankaj := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@pankaj, '95997 38924', '+919599738924', '919599738924', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id) VALUES (@mahagun, @doctors_cat, @pankaj);

-- 7j) Pushpendra Bathroom Repair Mahagun (basin/fitting repair) -> Bathroom & Washroom Cleaner / Repair
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('mm-11dec-10-pushpendra-bathroom', 'Pushpendra Bathroom Repair Mahagun', '', 'Basin & Fitting Repair', '', '', '', 5);
SET @pushpendra := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@pushpendra, '78198 13575', '+917819813575', '917819813575', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id) VALUES (@mahagun, @bathroom_cat, @pushpendra);

-- 7k) Aditya (The Legal Clinic -- notary & stamp paper) -> Lawyer
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('mm-11dec-11-aditya-legal-clinic', 'Aditya (The Legal Clinic, Hyde Park)', '', 'Notary & Stamp Paper',
  'The Legal Clinic is a digital platform offering legal, accounting & financial services across India, HQ in New Delhi with a Noida regional office.',
  '', '', 5);
SET @aditya := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@aditya, '87429 52847', '+918742952847', '918742952847', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id) VALUES (@mahagun, @lawyer_cat, @aditya);

-- 7l) Arun Bansal (Goonj caretaker -- NGO cloth donation) -> new category
INSERT IGNORE INTO categories (name, slug, icon, parent_id) VALUES
  ('NGO & Donation Collection', 'ngo-donation-collection', '👕', NULL);
SET @ngo := (SELECT id FROM categories WHERE slug = 'ngo-donation-collection');
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('mm-11dec-12-arun-bansal-goonj', 'Arun Bansal (Goonj Caretaker)', '', 'Cloth Donation / NGO', '', '', '', 5);
SET @arun := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@arun, '99713 85632', '+919971385632', '919971385632', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id) VALUES (@mahagun, @ngo, @arun);
