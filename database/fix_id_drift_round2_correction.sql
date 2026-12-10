-- Corrects provider-ID drift damage caused by fix_category_clarity_round2.sql
-- on production. That migration used provider_id values taken from our
-- test/dev mirror; in production the ids in the 573-586 range were shifted
-- by one, so several UPDATE statements silently hit the WRONG provider.
--
-- This migration finds each affected provider by phone number instead
-- (immune to id drift) and restores the correct category + specialization
-- for each one. Safe to run once on production phpMyAdmin, after
-- fix_category_clarity_round2.sql.
SET NAMES utf8mb4;

SET @mahagun     := (SELECT id FROM societies WHERE slug = 'mahagun-moderne' LIMIT 1);
SET @electrician := (SELECT id FROM categories WHERE slug = 'electrician');
SET @photo       := (SELECT id FROM categories WHERE slug = 'photo-studio');
SET @grocery     := (SELECT id FROM categories WHERE slug = 'grocery-bakery-gift-shop');
SET @appliance   := (SELECT id FROM categories WHERE slug = 'appliance-repair');
SET @interior    := (SELECT id FROM categories WHERE slug = 'interior-designers');

SET @frame_dashrat := (SELECT provider_id FROM provider_phones WHERE REPLACE(REPLACE(REPLACE(tel,'+91',''),'-',''),' ','') LIKE '%9971747623' LIMIT 1);
SET @hanumant       := (SELECT provider_id FROM provider_phones WHERE REPLACE(REPLACE(REPLACE(tel,'+91',''),'-',''),' ','') LIKE '%9899834999' LIMIT 1);
SET @feroz_mali     := (SELECT provider_id FROM provider_phones WHERE REPLACE(REPLACE(REPLACE(tel,'+91',''),'-',''),' ','') LIKE '%9540916330' LIMIT 1);
SET @nishu          := (SELECT provider_id FROM provider_phones WHERE REPLACE(REPLACE(REPLACE(tel,'+91',''),'-',''),' ','') LIKE '%9748093922' LIMIT 1);
SET @surender       := (SELECT provider_id FROM provider_phones WHERE REPLACE(REPLACE(REPLACE(tel,'+91',''),'-',''),' ','') LIKE '%9205489471' LIMIT 1);
SET @kuldeep        := (SELECT provider_id FROM provider_phones WHERE REPLACE(REPLACE(REPLACE(tel,'+91',''),'-',''),' ','') LIKE '%9311104199' LIMIT 1);
SET @monu           := (SELECT provider_id FROM provider_phones WHERE REPLACE(REPLACE(REPLACE(tel,'+91',''),'-',''),' ','') LIKE '%8527137334' LIMIT 1);

-- 1) Frame Dashrat (Picture Framing): wrongly landed in Electrician with a
--    wrong specialization -> move to Photo Studio, fix specialization.
UPDATE society_providers SET category_id = @photo
  WHERE society_id = @mahagun AND provider_id = @frame_dashrat;
UPDATE providers SET specialization = 'Picture Framing'
  WHERE id = @frame_dashrat;

-- 2) Hanumant Electricals: intended target of #1, never actually got moved
--    -> Electrician.
UPDATE society_providers SET category_id = @electrician
  WHERE society_id = @mahagun AND provider_id = @hanumant;
UPDATE providers SET specialization = 'Electrical Goods Shop'
  WHERE id = @hanumant AND (specialization = '' OR specialization IS NULL);

-- 3) Feroz Mali (gardener): got a wrong specialization applied by mistake
--    -> revert to blank.
UPDATE providers SET specialization = ''
  WHERE id = @feroz_mali AND specialization = 'Tupperware / Kitchenware';

-- 4) Nishu Bansal Tupperware: intended target of #3, never got moved
--    -> Grocery & Gift Shop.
UPDATE society_providers SET category_id = @grocery
  WHERE society_id = @mahagun AND provider_id = @nishu;
UPDATE providers SET specialization = 'Tupperware / Kitchenware'
  WHERE id = @nishu AND (specialization = '' OR specialization IS NULL);

-- 5) Surender Koli Wallpaper: got a wrong specialization applied by mistake
--    -> revert to blank.
UPDATE providers SET specialization = ''
  WHERE id = @surender AND specialization = 'AC Sales & Repair';

-- 6) Kuldeep Hitachi AC Shop: wrongly landed in Interior Designers with a
--    wrong specialization -> move to Appliance Repair, fix specialization.
UPDATE society_providers SET category_id = @appliance
  WHERE society_id = @mahagun AND provider_id = @kuldeep;
UPDATE providers SET specialization = 'AC Sales & Repair'
  WHERE id = @kuldeep;

-- 7) Monu Carpet Seller: intended target of #6, never got moved
--    -> Interior Designers.
UPDATE society_providers SET category_id = @interior
  WHERE society_id = @mahagun AND provider_id = @monu;
UPDATE providers SET specialization = 'Carpet Seller'
  WHERE id = @monu AND (specialization = '' OR specialization IS NULL);
