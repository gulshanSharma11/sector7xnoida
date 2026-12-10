-- Run ONCE on production phpMyAdmin, after add_reports_and_more_data.sql.
--
-- Adds the Mahagun Moderne contacts the user sent on 10 Dec:
--   - Taxi Service, Train Ticket Agent -> existing "Tour, Travels, Taxi &
--     Driver Services" category (it already has a "Taxi & Travel Agency"
--     specialization, so these fit there instead of a confusing new
--     almost-identical category).
--   - Pigeon Net (3 contacts) -> new "Pigeon Net / Balcony Safety Net"
--     category (a real, distinct service with no existing home).
--   - Tailor, Key Maker, Electrician, Grocery(Fruits&Veg/DryFruit),
--     Beauty Salon (Nails) -> existing categories, as new specializations
--     where the existing category didn't have that exact one yet.
--   - "Passport Size Photo Studio" renamed to "Photographer & Photo Studio"
--     (it only had one listing sitewide, with no specialization set, so
--     broadening it avoids creating a second near-duplicate "Photographer"
--     category the user would again have trouble telling apart).
--
-- Duplicates checked and skipped (already in the database under Mahagun
-- Moderne with the exact same phone number):
--   Dry Cleaner MM 9717153137        -> already listed (SRM Dry Cleaners MM / Society Drycleaners)
--   Aapka Saathi Travels (Sakshi/Vishal) -> already listed as "Sakshi & Vishal Agarwal Tour and Travel (Travel Sathi)"
--   Electrician Amar Mm 9457379063   -> already listed as "Amar (Electrician & AC)"
--   Sundara Malish 7838462836        -> already listed, same name, under Beauty Salon & Spa

SET NAMES utf8mb4;

-- 1) Broaden the Photo Studio category name (same id/slug, so no links break)
UPDATE categories SET name = 'Photographer & Photo Studio' WHERE slug = 'photo-studio';

-- 2) New category: Pigeon Net / Balcony Safety Net
INSERT IGNORE INTO categories (name, slug, icon, parent_id) VALUES
  ('Pigeon Net / Balcony Safety Net', 'pigeon-net-safety-net', '🕊️', NULL);

-- 3) New Mahagun Moderne contacts (10 Dec) ----------------------------------
SET @mm_society  := (SELECT id FROM societies WHERE slug = 'mahagun-moderne');
SET @tour_travel := (SELECT id FROM categories WHERE slug = 'tour-travels-taxi-driver');
SET @pigeon_net  := (SELECT id FROM categories WHERE slug = 'pigeon-net-safety-net');
SET @tailors     := (SELECT id FROM categories WHERE slug = 'tailors');
SET @key_maker   := (SELECT id FROM categories WHERE slug = 'key-maker-lock-repair');
SET @photo       := (SELECT id FROM categories WHERE slug = 'photo-studio');
SET @grocery     := (SELECT id FROM categories WHERE slug = 'grocery-bakery-gift-shop');
SET @electrician := (SELECT id FROM categories WHERE slug = 'electrician');
SET @beauty      := (SELECT id FROM categories WHERE slug = 'beauty-salon-spa');

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-1-jaimatadi-taxi','JaiMata Di Taxi Service','Sec 62 Noida','Taxi Service','Ertiga / Dzire','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'99279 82646','+919927982646','919927982646',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @tour_travel, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-2-babu-ram-pigeon','Babu Ram Pigeon Net','','','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'98188 05071','+919818805071','919818805071',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @pigeon_net, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-3-gaurav-pigeon','Gaurav Pigeon Net','','','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'84487 75882','+918448775882','918448775882',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @pigeon_net, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-4-jitender-pigeon','Jitender Pigeon Net','','','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'85868 13330','+918586813330','918586813330',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @pigeon_net, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-5-parul-tailor','Kanha Custom Tailor - Parul','1469 Valencia MM / Niki n Litchi Boutique, Sethi Max Royal','','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'96708 88822','+919670888822','919670888822',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @tailors, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-6-narsingh-keymaker','Keymaker Sardar Nar Singh','','','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'99586 48872','+919958648872','919958648872',1,0);
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'92895 64583','+919289564583','919289564583',1,1);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @key_maker, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-7-ticket-vinod','Ticket Agent Vinod','','Train Ticket Agent','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'95070 39541','+919507039541','919507039541',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @tour_travel, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-8-aradhana-travels','Aradhana Travels (Train Tickets)','','Train Ticket Agent','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'97163 45254','+919716345254','919716345254',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @tour_travel, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-9-anand-photo','ANAND Photo Photography','','Event & Photography','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'99104 38795','+919910438795','919910438795',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @photo, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-10-jasim-veg','Jasim Vegetables','74 Market','Fruits & Vegetables','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'82952 84564','+918295284564','918295284564',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @grocery, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-11-srikanta-electrician','Srikanta Das (Electrician)','','','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'81306 64085','+918130664085','918130664085',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @electrician, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-12-shalini-nails','Shalini (Nail Art)','Mahagun Moderne','Nail Art','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'97179 75626','+919717975626','919717975626',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @beauty, @pid);

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('mm-10dec-13-shubhra-dryfruit','Shubhra (Dry Fruit Seller)','','Dry Fruits','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'96546 63311','+919654663311','919654663311',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, @grocery, @pid);

-- Not added (already in the database as duplicates of the same phone number, under Mahagun Moderne):
--   Dry Cleaner MM 9717153137                  -> SRM Dry Cleaners MM / Society Drycleaners
--   Aapka Saathi Travels Sakshi/Vishal Aggarwal -> "Sakshi & Vishal Agarwal Tour and Travel (Travel Sathi)"
--   Electrician Amar Mm 9457379063              -> "Amar (Electrician & AC)"
--   Sundara Malish 7838462836                   -> already listed, same name, under Beauty Salon & Spa
