<?php
header('Content-Type: application/xml; charset=utf-8');
$today = date('Y-m-d');
echo '<?xml version="1.0" encoding="UTF-8"?>' . "\n";
echo '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">' . "\n";
echo '<url><loc>' . e(abs_url('/')) . '</loc><lastmod>' . $today . '</lastmod><priority>1.0</priority></url>' . "\n";
echo '<url><loc>' . e(abs_url('/search')) . '</loc><priority>0.5</priority></url>' . "\n";
foreach (db()->query('SELECT id, slug FROM societies ORDER BY name') as $s) {
    echo '<url><loc>' . e(abs_url('/society/' . $s['slug'])) . '</loc><lastmod>' . $today . '</lastmod><priority>0.9</priority></url>' . "\n";
    // Contacts live one or two levels deeper (society -> category -> optional
    // subcategory), so list each combo that actually has contacts.
    $cs = db()->prepare(
        'SELECT DISTINCT top.slug FROM categories top
         JOIN categories c2 ON c2.id = top.id OR c2.parent_id = top.id
         JOIN society_providers sp ON sp.category_id = c2.id
         WHERE sp.society_id = ? AND top.parent_id IS NULL'
    );
    $cs->execute([$s['id']]);
    foreach ($cs as $c) {
        echo '<url><loc>' . e(abs_url('/society/' . $s['slug']) . '?cat=' . rawurlencode($c['slug'])) . '</loc><lastmod>' . $today . '</lastmod><priority>0.8</priority></url>' . "\n";
    }
    $subs = db()->prepare(
        'SELECT DISTINCT top.slug AS top_slug, child.slug AS child_slug
         FROM categories child
         JOIN categories top ON top.id = child.parent_id
         JOIN society_providers sp ON sp.category_id = child.id
         WHERE sp.society_id = ?'
    );
    $subs->execute([$s['id']]);
    foreach ($subs as $sub) {
        echo '<url><loc>' . e(abs_url('/society/' . $s['slug']) . '?cat=' . rawurlencode($sub['top_slug']) . '&sub=' . rawurlencode($sub['child_slug'])) . '</loc><lastmod>' . $today . '</lastmod><priority>0.7</priority></url>' . "\n";
    }
}
foreach (db()->query('SELECT slug FROM categories ORDER BY id') as $c) {
    echo '<url><loc>' . e(abs_url('/search?c=' . $c['slug'])) . '</loc><priority>0.6</priority></url>' . "\n";
}
foreach (db()->query('SELECT id, name FROM providers ORDER BY id') as $p) {
    echo '<url><loc>' . e(abs_url('/provider/' . $p['id'] . '-' . slugify($p['name']))) . '</loc><priority>0.4</priority></url>' . "\n";
}
echo '</urlset>';
