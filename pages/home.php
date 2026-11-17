<?php
// If this visitor has a remembered society, open it directly instead of showing
// a "welcome back" banner first. ?all=1 (used by the Societies nav link and the
// footer link) bypasses this so they can still reach the full list any time,
// without losing what's remembered for next time.
$lastSociety = remembered_society();
if ($lastSociety && !isset($_GET['all'])) {
    redirect(url('/society/' . $lastSociety['slug']));
}

$societies = db()->query(
    'SELECT s.id, s.name, s.slug,
            COUNT(DISTINCT sp.provider_id) AS providers,
            COUNT(DISTINCT sp.category_id) AS cats
     FROM societies s
     LEFT JOIN society_providers sp ON sp.society_id = s.id
     GROUP BY s.id, s.name, s.slug
     ORDER BY s.name'
)->fetchAll();

$totalProviders = (int) db()->query('SELECT COUNT(*) FROM providers')->fetchColumn();
$totalCats = (int) db()->query('SELECT COUNT(DISTINCT category_id) FROM society_providers')->fetchColumn();

$topCats = db()->query(
    'SELECT c.name, c.slug, c.icon, COUNT(DISTINCT sp.provider_id) AS n
     FROM categories c JOIN society_providers sp ON sp.category_id = c.id
     GROUP BY c.id, c.name, c.slug, c.icon
     ORDER BY n DESC, c.name LIMIT 12'
)->fetchAll();

// A few real names for keyword-rich, truthful copy (meta description, FAQ answers) -
// pulled from the DB so this never drifts out of sync with what's actually listed.
$sampleSocietyNames = array_slice(array_column($societies, 'name'), 0, 3);
$sampleCatNames = array_slice(array_column($topCats, 'name'), 0, 5);
$societyCount = count($societies);

$faqs = [
    [
        'What is Sector7xNoida?',
        'Sector7xNoida is a free local contact directory for Noida housing societies. It lists verified phone numbers for doctors, pandit ji, RO technicians, plumbers, electricians, milkmen, drivers and other everyday services, organised society by society and category by category.',
    ],
    [
        'Which Noida societies does Sector7xNoida cover?',
        'Sector7xNoida currently covers ' . $societyCount . ' societies in Noida, including ' . implode(', ', $sampleSocietyNames) . ' and more. Each society has its own page listing every contact available there.',
    ],
    [
        'What categories of services are listed?',
        'Popular categories include ' . implode(', ', $sampleCatNames) . ', along with ' . $totalCats . '+ other categories such as carpenters, cooks, beauty salons, CCTV installers and appliance repair technicians.',
    ],
    [
        'How do I find a service provider in my society?',
        'Go to the homepage, choose your society from the "Choose your society" list (or search by name), then tap the category you need. Each contact card has a Call or WhatsApp button for one-tap contact.',
    ],
    [
        'Is Sector7xNoida free to use?',
        'Yes. Browsing contacts, searching, and viewing society and category pages on Sector7xNoida is completely free. Logging in with your mobile number is only needed to write a rating or review.',
    ],
    [
        'How are phone numbers kept accurate?',
        'Numbers are collected and verified for each society, and residents can flag a wrong number via WhatsApp from the site footer so it can be corrected quickly.',
    ],
];

render('home_view', [
    'title'  => 'Sector7xNoida - Noida Society Directory: Doctors, Pandit Ji, Plumber, RO Technician & More',
    'desc'   => 'Sector7xNoida - the local contact directory for ' . $societyCount . '+ Noida societies including ' . implode(', ', $sampleSocietyNames) . '. Find doctors, pandit ji, RO technicians, plumbers, milkmen, drivers and ' . $totalCats . '+ other services, organised by society and category.',
    'jsonld' => [
        [
            '@context' => 'https://schema.org',
            '@type'    => 'WebSite',
            'name'     => cfg('site', 'name'),
            'url'      => abs_url('/'),
            'potentialAction' => [
                '@type'       => 'SearchAction',
                'target'      => abs_url('/search?q={search_term_string}'),
                'query-input' => 'required name=search_term_string',
            ],
        ],
        [
            '@context' => 'https://schema.org',
            '@type'    => 'Organization',
            'name'     => cfg('site', 'name'),
            'url'      => abs_url('/'),
            'logo'     => abs_url(asset('favicon.svg')),
            'description' => 'Local contact directory for Noida housing societies: doctors, pandit ji, RO technicians, plumbers, milkmen, drivers and other everyday services.',
            'areaServed' => ['@type' => 'City', 'name' => 'Noida'],
        ],
        faq_jsonld($faqs),
    ],
    'societies' => $societies, 'totalProviders' => $totalProviders, 'totalCats' => $totalCats, 'topCats' => $topCats,
    'lastSociety' => $lastSociety, 'faqs' => $faqs,
]);
