<?php
require_super_admin();

$error = '';
$success = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!csrf_ok()) {
        $error = 'Session expired. Please try again.';
    } else {
        $action = (string) ($_POST['action'] ?? '');
        if ($action === 'add') {
            $name = trim((string) ($_POST['name'] ?? ''));
            $icon = trim((string) ($_POST['icon'] ?? ''));
            $parentId = (int) ($_POST['parent_id'] ?? 0) ?: null;
            if ($name === '') {
                $error = 'Category name is required.';
            } else {
                $slug = slugify($name);
                $base = $slug; $i = 2;
                while (true) {
                    $st = db()->prepare('SELECT COUNT(*) FROM categories WHERE slug = ?');
                    $st->execute([$slug]);
                    if ((int) $st->fetchColumn() === 0) break;
                    $slug = $base . '-' . $i++;
                }
                db()->prepare('INSERT INTO categories (name, slug, icon, parent_id) VALUES (?,?,?,?)')->execute([$name, $slug, $icon, $parentId]);
                redirect(admin_url('categories') . '?added=1');
            }
        } elseif ($action === 'save') {
            $id = (int) ($_POST['id'] ?? 0);
            $name = trim((string) ($_POST['name'] ?? ''));
            $icon = trim((string) ($_POST['icon'] ?? ''));
            $parentId = (int) ($_POST['parent_id'] ?? 0) ?: null;
            if ($parentId === $id) $parentId = null; // a category can't be its own parent
            if ($id && $name !== '') {
                db()->prepare('UPDATE categories SET name = ?, icon = ?, parent_id = ? WHERE id = ?')->execute([$name, $icon, $parentId, $id]);
                redirect(admin_url('categories') . '?saved=1');
            }
        } elseif ($action === 'delete') {
            $id = (int) ($_POST['id'] ?? 0);
            if ($id) {
                db()->prepare('DELETE FROM categories WHERE id = ?')->execute([$id]);
                redirect(admin_url('categories') . '?deleted=1');
            }
        }
    }
}

if (isset($_GET['added'])) $success = 'Category added.';
if (isset($_GET['saved'])) $success = 'Saved.';
if (isset($_GET['deleted'])) $success = 'Category deleted.';

$categories = db()->query(
    'SELECT c.*, parent.name AS parent_name,
            (SELECT COUNT(*) FROM society_providers sp WHERE sp.category_id = c.id) AS link_count
     FROM categories c LEFT JOIN categories parent ON parent.id = c.parent_id
     ORDER BY COALESCE(parent.name, c.name), c.parent_id IS NULL DESC, c.name'
)->fetchAll();
$topCategories = array_values(array_filter($categories, static fn($c) => $c['parent_id'] === null));

render_admin('admin_categories_view', [
    'title' => 'Categories | Admin | ' . cfg('site', 'name'),
    'categories' => $categories, 'topCategories' => $topCategories, 'error' => $error, 'success' => $success,
]);
