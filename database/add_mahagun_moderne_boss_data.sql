-- Boss-provided Mahagun Moderne additions, generated 2026-11-17.
-- Skips anything whose phone number already exists anywhere in the DB (see report).
SET @mm_society := (SELECT id FROM societies WHERE slug = 'mahagun-moderne');

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-1-raju-painter','Raju Painter','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'7838926523','+917838926523','917838926523',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'interior-designers'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-2-rakesh-painter','Rakesh Painter','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9315537803','+919315537803','919315537803',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'interior-designers'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-3-umesh-car-cleaning','Umesh Car Cleaning','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9319413855','+919319413855','919319413855',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'car-cleaner'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-4-nitin-iron-son','Nitin Iron Son','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9354152712','+919354152712','919354152712',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'dry-cleaner-laundry'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-5-deepti-dance-salon','Deepti Dance (Salon)','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9910502044','+919910502044','919910502044',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'beauty-salon-spa'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-6-dileep-singh-bisleri-water','Dileep Singh Bisleri Water','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9599545051','+919599545051','919599545051',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'ro-water-bottle-supplier'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-7-bislery-water-delivery','Bislery Water Delivery','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9818989155','+919818989155','919818989155',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'ro-water-bottle-supplier'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-8-kalkaroma-gudiya-malish','Kalkaroma Gudiya Malish','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'8882851280','+918882851280','918882851280',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'beauty-salon-spa'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-9-sundara-malish','Sundara Malish','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'7838462836','+917838462836','917838462836',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'beauty-salon-spa'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-10-mm-jyotsna-malishwali-mahagun','Mm Jyotsna Malishwali Mahagun','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9718051972','+919718051972','919718051972',1,0);
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'7042259693','+917042259693','917042259693',1,1);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'beauty-salon-spa'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-11-pioneer-pest-aggrawal','Pioneer Pest Aggrawal','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9811614430','+919811614430','919811614430',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'pest-control'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-12-amit-electrician','Amit Electrician','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9654208678','+919654208678','919654208678',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'electrician'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-13-diwali-lights-electrician','Diwali Lights Electrician','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'8826141853','+918826141853','918826141853',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'electrician'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-14-harbir-shingh-mahagune-electr','Harbir Shingh Mahagune Electric','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9818472872','+919818472872','919818472872',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'electrician'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-15-anuj-diwali-lights','Anuj Diwali Lights','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9368300742','+919368300742','919368300742',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'electrician'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-16-nihal-sofa-manufacturer-gr-no','Nihal Sofa Manufacturer Gr Noida Best','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9821456411','+919821456411','919821456411',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'sofa-repairing'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-17-richa-vanya-mother','Richa Vanya Mother','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9810071266','+919810071266','919810071266',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'grocery-bakery-gift-shop'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-18-gopi-cakebaker','Gopi Cakebaker','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'8866299092','+918866299092','918866299092',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'grocery-bakery-gift-shop'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-19-navpriya-cakebaker-mm','Navpriya Cakebaker Mm','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'8750444372','+918750444372','918750444372',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'grocery-bakery-gift-shop'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-20-neha-cakebaker-mm','Neha Cakebaker Mm','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9958946986','+919958946986','919958946986',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'grocery-bakery-gift-shop'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-21-suraj-pigeon-net-wala-noida','Suraj Pigeon Net Wala Noida','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9958615775','+919958615775','919958615775',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'other-local-services'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-22-ajaney-bathroom-mahagun','Ajaney Bathroom Mahagun','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'7838406766','+917838406766','917838406766',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'bathroom-cleaner'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-23-amit-tlh-the-laundry-house-75','Amit TLH (The Laundry House 75) Dry Cleaners','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9650096200','+919650096200','919650096200',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'dry-cleaner-laundry'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-24-wash-n-iron-quick-laundry-n-d','Wash N Iron - Quick Laundry N Dry Clean Services','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'6392068299','+916392068299','916392068299',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'dry-cleaner-laundry'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-25-smart-drycleaners','Smart Drycleaners','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'8810273390','+918810273390','918810273390',1,0);
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9818103928','+919818103928','919818103928',1,1);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'dry-cleaner-laundry'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-26-mr-wash-drycleaners','Mr. Wash Drycleaners','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9457923443','+919457923443','919457923443',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'dry-cleaner-laundry'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-27-amisha-art-teacher','Amisha Art Teacher','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9870992287','+919870992287','919870992287',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'home-tuition'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-28-sofa-drycleaning-noida','Sofa Drycleaning Noida','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9654989522','+919654989522','919654989522',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'sofa-repairing'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-29-mehmood-tailor-sethi-outside-','Mehmood Tailor, Sethi (Outside Sethi Archade)','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9555783160','+919555783160','919555783160',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'tailors'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-30-rail-agent-dhirendra','Rail Agent Dhirendra','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9250489874','+919250489874','919250489874',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'tour-travels-taxi-driver'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-31-seema-mehendi-kumari','Seema Mehendi Kumari','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9664113211','+919664113211','919664113211',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'mehndi'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-32-riya-chauhan-mehndi','Riya Chauhan Mehndi','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9897583269','+919897583269','919897583269',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'mehndi'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-33-mm-mehndi-sheetal-di','Mm Mehndi Sheetal Di','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'7753840283','+917753840283','917753840283',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'mehndi'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-34-pooja-prlr-pooja-delhi','Pooja Prlr Pooja Delhi','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9958293127','+919958293127','919958293127',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'mehndi'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-35-laxmi-mehendi','Laxmi Mehendi','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9572124761','+919572124761','919572124761',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'mehndi'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-36-muskaan-mehendi','Muskaan Mehendi','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'8851859828','+918851859828','918851859828',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'mehndi'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-37-ruhi-mehendi','Ruhi Mehendi','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9368136836','+919368136836','919368136836',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'mehndi'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-38-anu-soni-mehndi','Anu Soni Mehndi','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'7838406610','+917838406610','917838406610',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'mehndi'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-39-neelam-mh7-nail-art-414','Neelam, MH7 Nail Art, 414','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9971425503','+919971425503','919971425503',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'beauty-salon-spa'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-40-mm-ro-service','MM Ro Service','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'8810338087','+918810338087','918810338087',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'ro-technician'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-41-arvind-sharma-carpenter','Arvind Sharma Carpenter','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9958450546','+919958450546','919958450546',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'carpenter'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-42-omendra-sharma-carpenter-nice','Omendra Sharma Carpenter Nice','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'7900511583','+917900511583','917900511583',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'carpenter'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-43-parmod-auto','Parmod Auto','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9718093116','+919718093116','919718093116',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'other-local-services'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-44-silver-spoon-restaurant-in-mm','Silver Spoon Restaurant (in MM Club)','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9810076258','+919810076258','919810076258',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'restaurant-cafe'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-45-maali-yogendra','Maali Yogendra','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'8859127625','+918859127625','918859127625',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'mali-nursery'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-46-printout-stationary-mahagun-m','Printout Stationary, Mahagun Mart Noida','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9560116222','+919560116222','919560116222',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'other-local-services'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-47-packers-movers','Packers Movers','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9873430039','+919873430039','919873430039',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'tour-travels-taxi-driver'), @pid);

INSERT INTO providers (ext_id,name,address,specialization,website,priority) VALUES ('mm-boss-48-sanjay-porter','Sanjay Porter','','','',5);
SET @pid := LAST_INSERT_ID();
INSERT INTO provider_phones (provider_id,display,tel,whatsapp,is_mobile,sort) VALUES (@pid,'9871746470','+919871746470','919871746470',1,0);
INSERT INTO society_providers (society_id,category_id,provider_id) VALUES (@mm_society, (SELECT id FROM categories WHERE slug = 'other-local-services'), @pid);

