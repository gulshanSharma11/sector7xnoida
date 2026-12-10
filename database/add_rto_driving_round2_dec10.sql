-- Run ONCE on production phpMyAdmin.
-- Second batch of RTO Agent / Driving School data (city-wide, same pattern
-- as add_rto_driving_citywide_data.sql). Checked against existing phone
-- numbers first: Shivam Motor School and Anu Car Driving were already
-- added earlier this round and are SKIPPED here (exact phone match); Anu
-- Car Driving's address was missing, so it is backfilled below.
SET NAMES utf8mb4;

SET @rto           := (SELECT id FROM categories WHERE slug = 'rto-driving-license');
SET @driving_school := (SELECT id FROM categories WHERE slug = 'driving-school');

-- 1) Bittu RTO Agent
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('citywide-10dec2-1-bittu-rto', 'Bittu (RTO Agent)', '', 'RTO Agent', '', '', '', 5);
SET @bittu := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@bittu, '80775 71760', '+918077571760', '918077571760', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id)
  SELECT id, @rto, @bittu FROM societies;

-- 2) Ankit (RTO for Driving License)
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('citywide-10dec2-2-ankit-rto-dl', 'Ankit (RTO for DL)', '', 'RTO Agent', '', '', '', 5);
SET @ankit := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@ankit, '86870 24140', '+918687024140', '918687024140', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id)
  SELECT id, @rto, @ankit FROM societies;

-- 3) Rawat Ji Driving
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('citywide-10dec2-3-rawat-ji-driving', 'Rawat Ji Driving', '', 'Driving School', '', '', '', 5);
SET @rawat := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@rawat, '98991 79797', '+919899179797', '919899179797', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id)
  SELECT id, @driving_school, @rawat FROM societies;

-- 4) Mahagun Car (driving instructor) -- the forwarded note about charges
--    ("4-5k for 10 hours in own vehicle... never in a hurry") is attached
--    here as a description since it immediately followed this entry;
--    flagged to the user as a best guess, easy to move if it was meant
--    for someone else.
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('citywide-10dec2-4-mahagun-car', 'Mahagun Car', '', 'Driving School',
  'Charges (as of mid-2025): approx. Rs 4-5k for 10 hours in your own vehicle. Known for a relaxed, unhurried teaching style.',
  '', '', 5);
SET @mahagun_car := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@mahagun_car, '93668 67840', '+919366867840', '919366867840', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id)
  SELECT id, @driving_school, @mahagun_car FROM societies;

-- 5) Chauhan Driving Instructor
INSERT INTO providers (ext_id, name, address, specialization, description, website, email, priority)
VALUES ('citywide-10dec2-5-chauhan-driving', 'Chauhan Driving Instructor', '', 'Driving School', '', '', '', 5);
SET @chauhan := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id, display, tel, whatsapp, is_mobile, sort)
  VALUES (@chauhan, '98054 19928', '+919805419928', '919805419928', 1, 0);
INSERT INTO society_providers (society_id, category_id, provider_id)
  SELECT id, @driving_school, @chauhan FROM societies;

-- 6) Backfill Anu Car Driving's address (already exists, phone matched
--    exactly against +919810343811) -- address only, nothing else touched.
UPDATE providers p
JOIN provider_phones pp ON pp.provider_id = p.id
SET p.address = 'Near Orange Pie Hotel, Mamura, Street 6, Sector 66, Noida'
WHERE REPLACE(REPLACE(REPLACE(pp.tel,'+91',''),'-',''),' ','') = '9810343811'
  AND p.address = '';
