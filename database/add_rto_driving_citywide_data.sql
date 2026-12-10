-- Run ONCE on production phpMyAdmin, after add_mahagun_moderne_dec10_data.sql.
--
-- User confirmed: these are city-wide services, not specific to one society,
-- so (unlike the Mahagun-Moderne-only rounds before this) they are linked to
-- EVERY society in the directory - the same pattern already used for other
-- shared providers like "Amar (Electrician & AC)" and "SRM Dry Cleaners MM".
--
-- 1) New category: RTO Agent & Driving License Services (didn't exist before)
--    - Wasim Khan RTO Noida Agent          -> specialization "RTO Agent"
--    - Shivam Motor School, Anu Car Driving -> specialization "Driving School"
-- 2) Dr Vipul Aggarwal (Orthopedic) - already in the database (as "Vipul
--    Agarwal", same phone number 9971496639) under almost every society,
--    including Mahagun Moderne and Grand Ajnara Heritage. Not re-added as a
--    duplicate; instead his existing record is enriched with the detailed
--    bio and email the user sent this time (his listed clinic address is
--    left as-is since he is shown in many societies, not just one).

SET NAMES utf8mb4;

-- 1) New category -----------------------------------------------------------
INSERT IGNORE INTO categories (name, slug, icon, parent_id) VALUES
  ('RTO Agent & Driving License Services', 'rto-driving-license', '🪪', NULL);

SET @rto := (SELECT id FROM categories WHERE slug = 'rto-driving-license');

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('citywide-10dec-1-wasim-rto','Wasim Khan (RTO Noida Agent)','','RTO Agent','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'99582 09286','+919958209286','919958209286',1,0);
INSERT INTO society_providers (society_id, category_id, provider_id) SELECT id, @rto, @pid FROM societies;

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('citywide-10dec-2-shivam-motor','Shivam Motor School','','Driving School','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'99689 59078','+919968959078','919968959078',1,0);
INSERT INTO society_providers (society_id, category_id, provider_id) SELECT id, @rto, @pid FROM societies;

INSERT INTO providers (ext_id,name,address,specialization,description,website,email,priority) VALUES ('citywide-10dec-3-anu-car-driving','Anu Car Driving','','Driving School','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'98103 43811','+919810343811','919810343811',1,0);
INSERT INTO society_providers (society_id, category_id, provider_id) SELECT id, @rto, @pid FROM societies;

-- 2) Enrich the already-listed Dr Vipul Aggarwal (Ortho Surgeon) ------------
UPDATE providers
SET description = 'With 16+ years of experience, Dr. Vipul Aggarwal is committed to advanced orthopaedic care with a holistic, patient-centric approach. Associated with Yatharth Hospital, he also consults at his clinic in Sector 74, Noida. His interests include functional medicine, metabolic health, and intermittent fasting. A passionate marathon runner and avid reader, he believes healing begins with movement, mindset, and modern medicine.',
    email = 'drvipulaggarwal@gmail.com'
WHERE specialization = 'Ortho Surgeon'
  AND EXISTS (
    SELECT 1 FROM provider_phones pp
    WHERE pp.provider_id = providers.id AND pp.tel = '+919971496639'
  );

-- Not added as a new contact (already in the database under almost every
-- society with the same phone number, enriched above instead):
--   Dr Vipul Aggarwal 9971496639 -> existing "Vipul Agarwal", Ortho Surgeon
