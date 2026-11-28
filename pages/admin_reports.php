<?php
require_admin();

$error = '';
$success = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!csrf_ok()) {
        $error = 'Session expired. Please try again.';
    } else {
        $action = (string) ($_POST['action'] ?? '');
        $id = (int) ($_POST['id'] ?? 0);
        if ($action === 'resolve') {
            db()->prepare('UPDATE reports SET status = "resolved" WHERE id = ?')->execute([$id]);
            redirect(admin_url('reports') . '?saved=1');
        } elseif ($action === 'reopen') {
            db()->prepare('UPDATE reports SET status = "new" WHERE id = ?')->execute([$id]);
            redirect(admin_url('reports') . '?saved=1');
        } elseif ($action === 'delete') {
            if (!is_super_admin()) {
                $error = 'Only a super admin can delete this.';
            } else {
                db()->prepare('DELETE FROM reports WHERE id = ?')->execute([$id]);
                redirect(admin_url('reports') . '?deleted=1');
            }
        }
    }
}

if (isset($_GET['saved'])) $success = 'Saved.';
if (isset($_GET['deleted'])) $success = 'Deleted.';

$showResolved = isset($_GET['all']);
$where = $showResolved ? '' : "WHERE r.status = 'new'";

$reports = db()->query(
    "SELECT r.*, s.name AS society_name
     FROM reports r LEFT JOIN societies s ON s.id = r.society_id
     $where
     ORDER BY r.created_at DESC
     LIMIT 300"
)->fetchAll();

$newCount = (int) db()->query("SELECT COUNT(*) FROM reports WHERE status = 'new'")->fetchColumn();

render_admin('admin_reports_view', [
    'title' => 'Reports | Admin | ' . cfg('site', 'name'),
    'reports' => $reports, 'newCount' => $newCount, 'showResolved' => $showResolved,
    'error' => $error, 'success' => $success,
]);
