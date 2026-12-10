-- Run ONCE on production phpMyAdmin, after add_rto_driving_citywide_data.sql.
--
-- Fixes several category-clarity problems the user spotted on the live site:
--
-- 1) RTO Agent & Driving License Services was wrongly made into ONE category
--    for both RTO agent work AND driving schools. Split into two: the
--    existing category keeps only the RTO/license agent, and a new
--    "Driving School" category gets the two driving schools.
-- 2) Cake & Bakery sellers were buried inside the generic "Grocery, Bakery &
--    Gift Shop" category (13 providers found sitewide, several societies).
--    Given their own "Cake & Bakery" category; the grocery category is
--    renamed to "Grocery & Gift Shop" since bakery no longer belongs in its
--    name.
-- 3) "Day Care / Creche" providers were wrongly sitting inside "Fitness,
--    Yoga, Dance & Coaching". Given their own "Day Care & Creche" category.
-- 4) "Other Local Services" was being used as a dumping ground for things
--    that have an obvious real category. Moved out everything that has one:
--    - Fresh Flour & Atta sellers -> Grocery & Gift Shop
--    - Tupperware / Stationery sellers -> Grocery & Gift Shop
--    - AC shop / Battery dealer -> Appliance Repair
--    - Electrical goods shop -> Electrician
--    - Carpet seller / Window blinds & bamboo products -> Interior Designers
--    - Auto repair shop -> "Car Cleaner" broadened to "Car Cleaner & Auto
--      Repair" (same renaming approach used for Photo Studio earlier)
--    - Porter (loading/unloading help) -> Tour, Travels, Taxi & Driver
--      Services (which already has a "Packers & Movers" specialization)
--    - Picture framing -> Photographer & Photo Studio
--    - Painting-on-canvas art studio -> Art & Drawing Classes (a Home
--      Tuition subcategory - it teaches painting, not house painting)
--    - Gas pipeline/LPG connection agent -> new "Gas Agency / LPG &
--      Pipeline Services" category (a distinct, recognizable service)
--    - "Suraj Pigeon Net Wala Noida" -> the Pigeon Net / Balcony Safety Net
--      category created earlier (it was left behind in Other Local Services)
--    Two genuinely one-off items with no real match are deliberately left in
--    Other Local Services: Cloth Hanger RK Agarwal, Surbhi Bhargava
--    (Interview Prep/Resume writing).
--
-- NOT touched: the "Azim Painter" entry that appears twice with phone
-- numbers one digit apart (88002 12426 vs 88002 13426) - user asked to
-- skip this for now until they confirm which number is correct.

SET NAMES utf8mb4;

-- 1) Split RTO Agent & Driving License Services from Driving School --------
INSERT IGNORE INTO categories (name, slug, icon, parent_id) VALUES
  ('Driving School', 'driving-school', '🚦', NULL);

SET @driving_school := (SELECT id FROM categories WHERE slug = 'driving-school');

UPDATE society_providers
SET category_id = @driving_school
WHERE category_id = (SELECT id FROM categories WHERE slug = 'rto-driving-license')
  AND provider_id IN (
    SELECT id FROM providers WHERE ext_id IN ('citywide-10dec-2-shivam-motor','citywide-10dec-3-anu-car-driving')
  );

-- 2) Cake & Bakery, split out of the grocery catch-all ----------------------
INSERT IGNORE INTO categories (name, slug, icon, parent_id) VALUES
  ('Cake & Bakery', 'cake-bakery', '🎂', NULL);

UPDATE categories SET name = 'Grocery & Gift Shop' WHERE slug = 'grocery-bakery-gift-shop';

SET @cake_bakery := (SELECT id FROM categories WHERE slug = 'cake-bakery');
SET @grocery     := (SELECT id FROM categories WHERE slug = 'grocery-bakery-gift-shop');

UPDATE society_providers
SET category_id = @cake_bakery
WHERE category_id = @grocery
  AND provider_id IN (19,99,370,369,275,20,100,393,539,276,540,541,262);

-- Fill in missing specializations for the ones that had none
UPDATE providers SET specialization = 'Bakery / Cakes' WHERE id IN (19,99,20,100) AND specialization = '';
UPDATE providers SET specialization = 'Home Bakery' WHERE id IN (539,540,541) AND specialization = '';

-- 3) Day Care & Creche, split out of Fitness/Yoga/Dance/Coaching ------------
INSERT IGNORE INTO categories (name, slug, icon, parent_id) VALUES
  ('Day Care & Creche', 'day-care-creche', '🧸', NULL);

SET @daycare := (SELECT id FROM categories WHERE slug = 'day-care-creche');

UPDATE society_providers
SET category_id = @daycare
WHERE category_id = (SELECT id FROM categories WHERE slug = 'fitness-yoga-dance-coaching')
  AND provider_id IN (349, 350);

-- 4) New Gas Agency category -------------------------------------------------
INSERT IGNORE INTO categories (name, slug, icon, parent_id) VALUES
  ('Gas Agency / LPG & Pipeline Services', 'gas-agency-lpg-pipeline', '🛢️', NULL);

SET @gas := (SELECT id FROM categories WHERE slug = 'gas-agency-lpg-pipeline');

-- Broaden Car Cleaner to also cover auto repair, same renaming approach as
-- "Passport Size Photo Studio" -> "Photographer & Photo Studio" earlier.
UPDATE categories SET name = 'Car Cleaner & Auto Repair' WHERE slug = 'car-cleaner';

SET @other       := (SELECT id FROM categories WHERE slug = 'other-local-services');
SET @appliance   := (SELECT id FROM categories WHERE slug = 'appliance-repair');
SET @electrician := (SELECT id FROM categories WHERE slug = 'electrician');
SET @interior    := (SELECT id FROM categories WHERE slug = 'interior-designers');
SET @car_cleaner := (SELECT id FROM categories WHERE slug = 'car-cleaner');
SET @tour_travel := (SELECT id FROM categories WHERE slug = 'tour-travels-taxi-driver');
SET @photo       := (SELECT id FROM categories WHERE slug = 'photo-studio');
SET @art_classes := (SELECT id FROM categories WHERE slug = 'art-drawing-classes');
SET @pigeon_net  := (SELECT id FROM categories WHERE slug = 'pigeon-net-safety-net');

-- Fresh Flour & Atta, Tupperware, Stationery -> Grocery & Gift Shop
UPDATE society_providers SET category_id = @grocery WHERE category_id = @other AND provider_id IN (227, 226, 578, 567);
UPDATE providers SET specialization = 'Tupperware / Kitchenware' WHERE id = 578 AND specialization = '';
UPDATE providers SET specialization = 'Stationery & Printouts' WHERE id = 567 AND specialization = '';

-- AC shop, Battery dealer -> Appliance Repair
UPDATE society_providers SET category_id = @appliance WHERE category_id = @other AND provider_id IN (584, 255);
UPDATE providers SET specialization = 'AC Sales & Repair' WHERE id = 584 AND specialization = '';

-- Electrical goods shop -> Electrician
UPDATE society_providers SET category_id = @electrician WHERE category_id = @other AND provider_id = 574;
UPDATE providers SET specialization = 'Electrical Goods Shop' WHERE id = 574 AND specialization = '';

-- Carpet seller, Window blinds/bamboo products -> Interior Designers
UPDATE society_providers SET category_id = @interior WHERE category_id = @other AND provider_id IN (585, 397);
UPDATE providers SET specialization = 'Carpet Seller' WHERE id = 585 AND specialization = '';

-- Auto repair shop -> Car Cleaner & Auto Repair
UPDATE society_providers SET category_id = @car_cleaner WHERE category_id = @other AND provider_id = 564;
UPDATE providers SET specialization = 'Auto Repair / Spare Parts' WHERE id = 564 AND specialization = '';

-- Porter -> Tour, Travels, Taxi & Driver Services
UPDATE society_providers SET category_id = @tour_travel WHERE category_id = @other AND provider_id = 569;
UPDATE providers SET specialization = 'Porter / Loading-Unloading' WHERE id = 569 AND specialization = '';

-- Picture framing -> Photographer & Photo Studio
UPDATE society_providers SET category_id = @photo WHERE category_id = @other AND provider_id = 573;
UPDATE providers SET specialization = 'Picture Framing' WHERE id = 573 AND specialization = '';

-- Painting-on-canvas art studio -> Art & Drawing Classes (Home Tuition subcategory)
UPDATE society_providers SET category_id = @art_classes WHERE category_id = @other AND provider_id = 444;

-- Gas pipeline agent -> new Gas Agency category
UPDATE society_providers SET category_id = @gas WHERE category_id = @other AND provider_id = 224;

-- Suraj Pigeon Net Wala Noida, left behind in Other Local Services -> Pigeon Net
UPDATE society_providers SET category_id = @pigeon_net WHERE category_id = @other AND provider_id = 542;

-- Left in Other Local Services on purpose (no real matching category):
--   575 Cloth Hanger RK Agarwal
--   446 Surbhi Bhargava (Interview Preparation and Resume)
