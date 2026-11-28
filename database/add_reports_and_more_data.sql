-- Run ONCE on production phpMyAdmin, after add_catalogue_and_subcategories.sql.
--
-- 1) Adds an email field to providers (e.g. a drycleaner's email).
-- 2) Adds a "reports" table + /report page: visitors can report a wrong
--    number or ask for a new contact/society to be added - this is what the
--    footer's "Found a wrong number?" text now actually links to.
-- 3) Two new categories: "Internet & Broadband Service", and "Music Classes"
--    (a subcategory of Home Tuition & Tutors).
-- 4) Moves Yoga/Dance out of the Home Tuition catch-all into Fitness, Yoga,
--    Dance & Coaching (where they actually belong), and the Keyboard class
--    into the new Music Classes subcategory.
-- 5) Adds new Mahagun Moderne contacts the user sent on 28 Nov (duplicates
--    already checked against the live data and skipped).

SET NAMES utf8mb4;

-- 1) Email field ----------------------------------------------------------
ALTER TABLE providers ADD COLUMN email VARCHAR(255) NOT NULL DEFAULT '' AFTER website;

-- 2) Reports table ----------------------------------------------------------
CREATE TABLE IF NOT EXISTS reports (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  type ENUM('wrong_number','add_listing','other') NOT NULL DEFAULT 'other',
  name VARCHAR(150) NOT NULL DEFAULT '',
  phone VARCHAR(25) NOT NULL DEFAULT '',
  email VARCHAR(255) NOT NULL DEFAULT '',
  society_id INT UNSIGNED NULL,
  provider_id INT UNSIGNED NULL,
  message TEXT NOT NULL,
  status ENUM('new','resolved') NOT NULL DEFAULT 'new',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_status (status),
  CONSTRAINT fk_report_society FOREIGN KEY (society_id) REFERENCES societies(id) ON DELETE SET NULL,
  CONSTRAINT fk_report_provider FOREIGN KEY (provider_id) REFERENCES providers(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3) New categories ---------------------------------------------------------
INSERT IGNORE INTO categories (name, slug, icon, parent_id) VALUES
  ('Internet & Broadband Service', 'internet-broadband', '📶', NULL);

SET @home_tuition := (SELECT id FROM categories WHERE slug = 'home-tuition');
INSERT IGNORE INTO categories (name, slug, icon, parent_id) VALUES
  ('Music Classes', 'music-classes', '🎵', @home_tuition);

-- 4) Move Yoga/Dance/Keyboard out of the General Tuition catch-all --------
SET @general := (SELECT id FROM categories WHERE slug = 'general-tuition');
SET @fitness := (SELECT id FROM categories WHERE slug = 'fitness-yoga-dance-coaching');
SET @music   := (SELECT id FROM categories WHERE slug = 'music-classes');

UPDATE society_providers sp JOIN providers p ON p.id = sp.provider_id
SET sp.category_id = @fitness
WHERE sp.category_id = @general
  AND (p.name LIKE '%yoga%' OR p.name LIKE '%dance%' OR p.specialization LIKE '%yoga%' OR p.specialization LIKE '%dance%');

UPDATE society_providers sp JOIN providers p ON p.id = sp.provider_id
SET sp.category_id = @music
WHERE sp.category_id = @general
  AND (p.name LIKE '%keyboard%' OR p.specialization LIKE '%keyboard%');

-- 5) New Mahagun Moderne contacts (28 Nov) ----------------------------------
SET @mm_society := (SELECT id FROM societies WHERE slug = 'mahagun-moderne');
SET @key_maker := (SELECT id FROM categories WHERE slug = 'key-maker-lock-repair');
SET @internet  := (SELECT id FROM categories WHERE slug = 'internet-broadband');
SET @drycleaner:= (SELECT id FROM categories WHERE slug = 'dry-cleaner-laundry');
SET @important := (SELECT id FROM categories WHERE slug = 'important-numbers');
SET @balloon   := (SELECT id FROM categories WHERE slug = 'balloon-party-decoration');
SET @interior  := (SELECT id FROM categories WHERE slug = 'interior-designers');
SET @carpenter := (SELECT id FROM categories WHERE slug = 'carpenter');
SET @doctors   := (SELECT id FROM categories WHERE slug = 'doctors');
SET @grocery   := (SELECT id FROM categories WHERE slug = 'grocery-bakery-gift-shop');

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-28nov-1-khem-singh','Mahagun Key Maker Khem Singh','','','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'97172 69092','+919717269092','919717269092',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @key_maker, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-28nov-2-manoj-singer','Manoj Singer Crystal','','Music Class','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'98719 97081','+919871997081','919871997081',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @music, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-28nov-3-airtel-sandeep','Airtel Broadband Sandeep','','','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'79 4748 8647','+917947488647','917947488647',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @internet, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-28nov-4-scrubbers','Scrubbers Drycleaners','','','','','scrubbers49@gmail.com',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'70651 16511','+917065116511','917065116511',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @drycleaner, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-28nov-5-hdfc-abha','HDFC Bank Sector 78 Noida Branch - Abha Tripathi','','','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'78976 24469','+917897624469','917897624469',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @important, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-28nov-6-baloon-anuj','Baloon Dec. Anuj','','','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'96432 94460','+919643294460','919643294460',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @balloon, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-28nov-7-balloon-multi','Balloon Decoration (Multi-Activity)','','','Balloon decoration, bride entry, magic show, popat show, tattoo, game corner and so many activities are available.','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'70426 31683','+917042631683','917042631683',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @balloon, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-28nov-8-upvc-lokesh','Lokesh Kumar - UPVC Doors & Kitchen Lock','','UPVC Doors','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'99104 41653','+919910441653','919910441653',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @interior, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-28nov-9-kunjlal-carpenter','Mahagun Kunjlal Carpenter','','','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'98103 19430','+919810319430','919810319430',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @carpenter, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-28nov-10-dr-tanvi','Dr Tanvi','','Dentist','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'88004 79361','+918800479361','918800479361',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @doctors, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-28nov-11-gajak-vijay','Vijay Kumar - Ajay Kumar Garg Gajak','','Gajak, Rewri, Namkeen & Sweets','Provides Gajjacks, Rewri, Namkeen and Sweets since decades.','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'95558 88700','+919555888700','919555888700',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @grocery, @pid);

-- Not added (already in the database as duplicates of the same phone number):
--   Khan Mixer Grinder 7834818658  -> same number as "Mixi Repair MM"
--   Dr Monika Kamboj 7508002434    -> already listed (Dentist, Mahagun Mart)
