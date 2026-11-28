<?php
/**
 * Public "report a wrong number / request a new listing" form. No login
 * needed - this is deliberately easy to use so people actually tell us
 * about mistakes instead of just leaving.
 */
$error = '';
$success = '';

$societies = db()->query('SELECT id, slug, name FROM societies ORDER BY name')->fetchAll();

$prefillSociety = (string) ($_GET['society'] ?? '');
$prefillSocietyId = 0;
foreach ($societies as $s) {
    if ($s['slug'] === $prefillSociety) { $prefillSocietyId = (int) $s['id']; break; }
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!csrf_ok()) {
        $error = 'Session expired. Please refresh and try again.';
    } elseif (trim((string) ($_POST['hp'] ?? '')) !== '') {
        // Honeypot field - bots fill every field, real visitors never see this one.
        $success = 'Thanks! We will look into it.';
    } else {
        $type = in_array($_POST['type'] ?? '', ['wrong_number', 'add_listing', 'other'], true) ? $_POST['type'] : 'other';
        $name = trim((string) ($_POST['name'] ?? ''));
        $phone = trim((string) ($_POST['phone'] ?? ''));
        $email = trim((string) ($_POST['email'] ?? ''));
        $societyId = (int) ($_POST['society_id'] ?? 0) ?: null;
        $message = trim((string) ($_POST['message'] ?? ''));
        $message = mb_substr(preg_replace('/\s+/u', ' ', $message) ?? '', 0, 1000);

        if ($message === '') {
            $error = 'Please describe what is wrong or what you would like added.';
        } elseif ($email !== '' && !filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $error = 'That email address does not look right.';
        } else {
            db()->prepare(
                'INSERT INTO reports (type, name, phone, email, society_id, message, status, created_at)
                 VALUES (?,?,?,?,?,?,"new",NOW())'
            )->execute([$type, $name, $phone, $email, $societyId, $message]);
            redirect(url('/report') . '?sent=1');
        }
    }
}

if (isset($_GET['sent'])) $success = "Thanks! We've received your message and will look into it.";

render('report_view', [
    'title' => 'Report a wrong number or request a new contact | ' . cfg('site', 'name'),
    'desc'  => 'Found a wrong number, or want a service/contact added to your society? Tell us here.',
    'canonical' => abs_url('/report'),
    'societies' => $societies, 'prefillSocietyId' => $prefillSocietyId,
    'error' => $error, 'success' => $success,
]);
