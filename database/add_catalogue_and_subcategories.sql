-- Adds two new features. Run ONCE on production phpMyAdmin.
--
-- 1) "Catalogue" for each provider: a long description field + a photo
--    gallery (provider_images table), shown on the provider's own page when
--    someone taps/clicks their contact card.
-- 2) Subcategories for categories that cover several distinct trades under
--    one name - starting with "Home Tuition & Tutors", which gets: Chess,
--    Art & Drawing, German, Maths, Economics & Accounts, and a catch-all
--    "General / All Subjects Tuition" for everything else already there.
--
-- Safe to run only once. If a column/table already exists this will error
-- partway through - that's fine, it just means this was already applied.

SET NAMES utf8mb4;

-- 1) Catalogue -----------------------------------------------------------
ALTER TABLE providers ADD COLUMN description TEXT NULL AFTER specialization;

CREATE TABLE IF NOT EXISTS provider_images (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  provider_id INT UNSIGNED NOT NULL,
  filename VARCHAR(255) NOT NULL,
  sort SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_provider (provider_id),
  CONSTRAINT fk_image_provider FOREIGN KEY (provider_id) REFERENCES providers(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2) Subcategories ---------------------------------------------------------
ALTER TABLE categories ADD COLUMN parent_id SMALLINT UNSIGNED NULL AFTER icon;
ALTER TABLE categories ADD KEY idx_parent (parent_id);
ALTER TABLE categories ADD CONSTRAINT fk_category_parent FOREIGN KEY (parent_id) REFERENCES categories(id) ON DELETE SET NULL;

SET @home_tuition := (SELECT id FROM categories WHERE slug = 'home-tuition');

INSERT IGNORE INTO categories (name, slug, icon, parent_id) VALUES
  ('Chess Classes', 'chess-classes', '♟️', @home_tuition),
  ('Art & Drawing Classes', 'art-drawing-classes', '🎨', @home_tuition),
  ('German Language Classes', 'german-classes', '🇩🇪', @home_tuition),
  ('Maths Tuition', 'maths-tuition', '➗', @home_tuition),
  ('Economics & Accounts Tuition', 'economics-accounts-tuition', '📊', @home_tuition),
  ('General / All Subjects Tuition', 'general-tuition', '📚', @home_tuition);

SET @chess  := (SELECT id FROM categories WHERE slug = 'chess-classes');
SET @art    := (SELECT id FROM categories WHERE slug = 'art-drawing-classes');
SET @german := (SELECT id FROM categories WHERE slug = 'german-classes');
SET @maths  := (SELECT id FROM categories WHERE slug = 'maths-tuition');
SET @econ   := (SELECT id FROM categories WHERE slug = 'economics-accounts-tuition');
SET @general:= (SELECT id FROM categories WHERE slug = 'general-tuition');

-- Move existing Home Tuition providers into the right subcategory, by name/
-- specialization keyword. Order matters - each UPDATE only touches rows
-- still sitting directly under Home Tuition, so nothing is double-moved.
UPDATE society_providers sp JOIN providers p ON p.id = sp.provider_id
SET sp.category_id = @chess
WHERE sp.category_id = @home_tuition AND (p.name LIKE '%chess%' OR p.specialization LIKE '%chess%');

UPDATE society_providers sp JOIN providers p ON p.id = sp.provider_id
SET sp.category_id = @art
WHERE sp.category_id = @home_tuition
  AND (p.name LIKE '%art%' OR p.name LIKE '%drawing%' OR p.name LIKE '%painting%' OR p.name LIKE '%calligraphy%'
       OR p.specialization LIKE '%art%' OR p.specialization LIKE '%drawing%' OR p.specialization LIKE '%painting%'
       OR p.specialization LIKE '%calligraphy%' OR p.specialization LIKE '%writing%');

UPDATE society_providers sp JOIN providers p ON p.id = sp.provider_id
SET sp.category_id = @german
WHERE sp.category_id = @home_tuition AND (p.name LIKE '%german%' OR p.specialization LIKE '%german%');

UPDATE society_providers sp JOIN providers p ON p.id = sp.provider_id
SET sp.category_id = @maths
WHERE sp.category_id = @home_tuition AND (p.name LIKE '%math%' OR p.specialization LIKE '%math%');

UPDATE society_providers sp JOIN providers p ON p.id = sp.provider_id
SET sp.category_id = @econ
WHERE sp.category_id = @home_tuition
  AND (p.name LIKE '%economic%' OR p.name LIKE '%account%' OR p.specialization LIKE '%economic%' OR p.specialization LIKE '%account%');

-- Everything left directly under Home Tuition (academic tutors, dance, yoga,
-- "all subjects", keyboard, etc.) goes into the general catch-all subcategory.
UPDATE society_providers
SET category_id = @general
WHERE category_id = @home_tuition;

-- Final check (run after the above to see the new structure):
-- SELECT id, name, slug, parent_id FROM categories WHERE parent_id = @home_tuition OR id = @home_tuition;
