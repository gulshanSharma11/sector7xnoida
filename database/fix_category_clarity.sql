-- Makes the category list easier to understand for ordinary users.
-- Safe to run multiple times (idempotent) and safe to run on production.
--
-- What it does:
-- 1. Adds a dedicated "Painter" category and moves any provider clearly
--    named as a painter out of "Interior Designers & False Ceiling" into it
--    (this fixes the Mahagun Moderne painter contacts that were temporarily
--    filed under Interior Designers because there was no Painter category yet).
-- 2. Merges "Courier" into "Postman, Speed Post & Courier" (renamed to
--    "Postman & Courier Services") - having two separate categories that both
--    mean "courier" was confusing.
-- 3. Splits "Dry Cleaner, Dairy Products & HMart" - the real dry-cleaners in
--    it move to "Dry Cleaner & Laundry Services", everything else (dairy,
--    bakery, mart, gift items) moves to "Grocery, Bakery & Gift Shop".
--    The now-empty category is removed.

SET NAMES utf8mb4;

-- 1) Painter -----------------------------------------------------------
INSERT IGNORE INTO categories (name, slug, icon) VALUES ('Painter', 'painter', '🖌️');

SET @painter_cat   := (SELECT id FROM categories WHERE slug = 'painter');
SET @interior_cat  := (SELECT id FROM categories WHERE slug = 'interior-designers');

UPDATE society_providers sp
JOIN providers p ON p.id = sp.provider_id
SET sp.category_id = @painter_cat
WHERE sp.category_id = @interior_cat
  AND (p.name LIKE '%painter%' OR p.specialization LIKE '%painter%' OR p.ext_id LIKE 'mm-boss-%-painter');

-- 2) Courier -------------------------------------------------------------
SET @postman_cat := (SELECT id FROM categories WHERE slug = 'postman-speedpost-courier');
SET @courier_cat := (SELECT id FROM categories WHERE slug = 'courier');

UPDATE society_providers
SET category_id = @postman_cat
WHERE category_id = @courier_cat AND @courier_cat IS NOT NULL;

UPDATE categories SET name = 'Postman & Courier Services' WHERE id = @postman_cat;

DELETE FROM categories
WHERE id = @courier_cat
  AND @courier_cat IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM society_providers WHERE category_id = @courier_cat);

-- 3) Dry Cleaner / Dairy / HMart split ------------------------------------
SET @mixed_cat    := (SELECT id FROM categories WHERE slug = 'drycleaner-dairy-hmart');
SET @drycleaner_cat := (SELECT id FROM categories WHERE slug = 'dry-cleaner-laundry');
SET @grocery_cat  := (SELECT id FROM categories WHERE slug = 'grocery-bakery-gift-shop');

UPDATE society_providers sp
JOIN providers p ON p.id = sp.provider_id
SET sp.category_id = @drycleaner_cat
WHERE sp.category_id = @mixed_cat
  AND @mixed_cat IS NOT NULL
  AND (p.name LIKE '%dryclean%' OR p.name LIKE '%dry clean%' OR p.name LIKE '%dry-clean%'
       OR p.specialization LIKE '%dryclean%' OR p.specialization LIKE '%dry clean%');

UPDATE society_providers
SET category_id = @grocery_cat
WHERE category_id = @mixed_cat AND @mixed_cat IS NOT NULL AND @grocery_cat IS NOT NULL;

DELETE FROM categories
WHERE id = @mixed_cat
  AND @mixed_cat IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM society_providers WHERE category_id = @mixed_cat);

-- Final check: run this after the above to see the cleaned-up list.
-- SELECT id, name, slug, icon FROM categories ORDER BY name;
