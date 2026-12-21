<?php
$slug = (string) ($_GET['slug'] ?? '');
$st = db()->prepare('SELECT id, name, slug FROM societies WHERE slug = ? OR legacy_slug = ? LIMIT 1');
$st->execute([$slug, $slug]);
$society = $st->fetch();
if (!$society) not_found();
// old links (e.g. /society/mahaguna-moderne) -> clean URL
if ($society['slug'] !== $slug) redirect(url('/society/' . $society['slug']), 301);

// Remember this as "their" society for a year, so a return visit to the
// home page can offer a one-tap shortcut back here.
remember_society($society['slug']);

/*
 * Privacy requirement: don't dump every contact for a society onto one page -
 * a visitor must pick a society, THEN pick a category, and only then does the
 * page render any contact (name/phone/etc). The category menu below only ever
 * carries counts, never contact rows, so there's nothing to bulk-copy from the
 * console until a category is explicitly chosen.
 */
// A top-level category's count includes its subcategories' providers too
// (e.g. Home Tuition's tile shows Chess + Maths + German + ... combined),
// via the self-join below (c2 = the category itself, or any direct child of it).
$catCounts = db()->prepare(
    'SELECT c.id, c.name, c.slug, c.icon, COUNT(DISTINCT sp.provider_id) AS n
     FROM categories c
     JOIN categories c2 ON c2.id = c.id OR c2.parent_id = c.id
     JOIN society_providers sp ON sp.category_id = c2.id
     WHERE sp.society_id = ? AND c.parent_id IS NULL
     GROUP BY c.id, c.name, c.slug, c.icon
     ORDER BY c.name'
);
$catCounts->execute([$society['id']]);
$catCounts = $catCounts->fetchAll();
$total = (int) array_sum(array_column($catCounts, 'n'));

$catSlug = (string) ($_GET['cat'] ?? '');
$activeCat = null;
foreach ($catCounts as $c) {
    if ($c['slug'] === $catSlug) { $activeCat = $c; break; }
}

// A category can have subcategories (e.g. Home Tuition -> Chess, Maths,
// German...). If it does, show those as a second menu first - contacts only
// render once a specific subcategory (or a category with no subcategories) is chosen.
$subCounts = [];
$activeSub = null;
if ($activeCat) {
    $subq = db()->prepare(
        'SELECT c.id, c.name, c.slug, c.icon, COUNT(DISTINCT sp.provider_id) AS n
         FROM categories c JOIN society_providers sp ON sp.category_id = c.id
         WHERE sp.society_id = ? AND c.parent_id = ?
         GROUP BY c.id, c.name, c.slug, c.icon
         ORDER BY c.name'
    );
    $subq->execute([$society['id'], $activeCat['id']]);
    $subCounts = $subq->fetchAll();

    if ($subCounts) {
        $subSlug = (string) ($_GET['sub'] ?? '');
        foreach ($subCounts as $sc) {
            if ($sc['slug'] === $subSlug) { $activeSub = $sc; break; }
        }
    }
}

// The category whose contacts we actually show: the chosen subcategory, or
// the category itself when it has no subcategories.
$contactCat = $activeSub ?: (($activeCat && !$subCounts) ? $activeCat : null);

$list = [];
$phones = [];
$ratings = [];
if ($contactCat) {
    $rows = db()->prepare(
        'SELECT p.id, p.name, p.address, p.specialization, p.website, p.priority
         FROM society_providers sp JOIN providers p ON p.id = sp.provider_id
         WHERE sp.society_id = ? AND sp.category_id = ?
         ORDER BY p.priority, p.name'
    );
    $rows->execute([$society['id'], $contactCat['id']]);
    $list = $rows->fetchAll();

    $ph = db()->prepare(
        'SELECT pp.* FROM provider_phones pp
         WHERE pp.provider_id IN (SELECT provider_id FROM society_providers WHERE society_id = ? AND category_id = ?)
         ORDER BY pp.provider_id, pp.sort'
    );
    $ph->execute([$society['id'], $contactCat['id']]);
    $phones = group_phones($ph->fetchAll());
    $ratings = ratings_for(array_column($list, 'id'));
}

$sampleCatNames = array_slice(array_column($catCounts, 'name'), 0, 4);

if ($activeSub) {
    $title = $activeSub['name'] . ' - ' . $activeCat['name'] . ' in ' . $society['name'] . ' Noida | ' . cfg('site', 'name');
    $desc  = count($list) . ' ' . $activeSub['name'] . ' contacts for ' . $society['name'] . ', Noida. Tap to call or WhatsApp.';
    $canonical = abs_url('/society/' . $society['slug'] . '?cat=' . rawurlencode($activeCat['slug']) . '&sub=' . rawurlencode($activeSub['slug']));
} elseif ($activeCat && $subCounts) {
    $title = $activeCat['name'] . ' in ' . $society['name'] . ' Noida | ' . cfg('site', 'name');
    $desc  = 'Choose a type of ' . $activeCat['name'] . ' in ' . $society['name'] . ', Noida to see contacts.';
    $canonical = abs_url('/society/' . $society['slug'] . '?cat=' . rawurlencode($activeCat['slug']));
} elseif ($activeCat) {
    $title = $activeCat['name'] . ' in ' . $society['name'] . ' Noida | ' . cfg('site', 'name');
    $desc  = count($list) . ' ' . $activeCat['name'] . ' contacts for ' . $society['name'] . ', Noida. Tap to call or WhatsApp.';
    $canonical = abs_url('/society/' . $society['slug'] . '?cat=' . rawurlencode($activeCat['slug']));
} else {
    $title = $society['name'] . ' Noida - Local Contacts: Doctors, Pandit, RO, Plumber & More | ' . cfg('site', 'name');
    $desc  = $total . ' local service categories for ' . $society['name'] . ', Noida: doctors, pandit ji, RO technician, plumber, milkman, driver and more. Choose a category to see contacts.';
    $canonical = abs_url('/society/' . $society['slug']);
}

$faqs = [
    [
        'What contacts are available in ' . $society['name'] . '?',
        $society['name'] . ' in Noida has ' . $total . ' verified contacts across ' . count($catCounts) . ' categories on Sector7xNoida, including ' . ($sampleCatNames ? implode(', ', $sampleCatNames) : 'doctors, pandit ji, RO technicians and plumbers') . '. Pick a category on the society page to see its contacts.',
    ],
    [
        'How do I contact a service provider in ' . $society['name'] . '?',
        'Choose a category first, then open any contact card and tap the Call or WhatsApp button to reach them directly. ' . (can_see_contact() ? '' : 'You may need to login with your mobile number first to view the number. '),
    ],
    [
        'Is this directory specific to ' . $society['name'] . ', Noida?',
        'Yes. This page lists only the services and contacts available for residents of ' . $society['name'] . ' in Noida. Sector7xNoida has separate pages like this for each society it covers.',
    ],
];

render('society_view', [
    'title' => $title, 'desc' => $desc, 'canonical' => $canonical,
    'society' => $society, 'catCounts' => $catCounts, 'total' => $total,
    'activeCat' => $activeCat, 'subCounts' => $subCounts, 'activeSub' => $activeSub, 'contactCat' => $contactCat,
    'list' => $list, 'phones' => $phones, 'ratings' => $ratings,
    'faqs' => $faqs,
    'jsonld' => [
        [
            '@context' => 'https://schema.org',
            '@type'    => 'BreadcrumbList',
            'itemListElement' => array_values(array_filter([
                ['@type' => 'ListItem', 'position' => 1, 'name' => 'Home', 'item' => abs_url('/')],
                ['@type' => 'ListItem', 'position' => 2, 'name' => $society['name'], 'item' => abs_url('/society/' . $society['slug'])],
                $activeCat ? ['@type' => 'ListItem', 'position' => 3, 'name' => $activeCat['name'], 'item' => abs_url('/society/' . $society['slug'] . '?cat=' . rawurlencode($activeCat['slug']))] : null,
                $activeSub ? ['@type' => 'ListItem', 'position' => 4, 'name' => $activeSub['name'], 'item' => $canonical] : null,
            ])),
        ],
        faq_jsonld($faqs),
    ],
]);
