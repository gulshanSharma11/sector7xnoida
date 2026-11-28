<?php /** @var array $reports @var int $newCount @var bool $showResolved @var string $error $success */ ?>
<div class="admin-head">
  <div><h1>Reports</h1><p class="muted">Wrong-number reports and new-contact requests submitted from the public "report" form.</p></div>
</div>

<?php if ($error): ?><div class="alert alert-err" role="alert"><?= e($error) ?></div><?php endif; ?>
<?php if ($success): ?><div class="alert alert-ok" role="status"><?= e($success) ?></div><?php endif; ?>

<div class="admin-card">
  <p class="muted">
    <?= $showResolved ? 'Showing all reports.' : $newCount . ' open ' . ($newCount === 1 ? 'report' : 'reports') . '.' ?>
    <?php if ($showResolved): ?>
      <a href="<?= e(admin_url('reports')) ?>">Show open only</a>
    <?php else: ?>
      <a href="<?= e(admin_url('reports')) ?>?all=1">Show all (incl. resolved)</a>
    <?php endif; ?>
  </p>

  <?php if (!$reports): ?>
    <p class="admin-empty">Nothing here.</p>
  <?php else: ?>
    <div class="admin-table-wrap">
      <table class="admin-table">
        <thead><tr><th>When</th><th>Type</th><th>Society</th><th>Message</th><th>From</th><th></th><th></th></tr></thead>
        <tbody>
        <?php foreach ($reports as $r): ?>
          <tr>
            <td class="muted"><?= e(date('d M Y H:i', strtotime($r['created_at']))) ?></td>
            <td class="muted">
              <?= e([
                'wrong_number' => 'Wrong number',
                'add_listing'  => 'Add listing',
                'other'        => 'Other',
              ][$r['type']] ?? $r['type']) ?>
            </td>
            <td class="muted"><?= e($r['society_name'] ?? '-') ?></td>
            <td style="min-width:260px"><?= nl2br(e($r['message'])) ?></td>
            <td class="muted">
              <?= e($r['name'] ?: '-') ?><br>
              <?php if ($r['phone']): ?><?= e($r['phone']) ?><br><?php endif; ?>
              <?php if ($r['email']): ?><?= e($r['email']) ?><?php endif; ?>
            </td>
            <td class="rowacts">
              <?php if ($r['status'] === 'new'): ?>
                <form method="post" action="<?= e(admin_url('reports')) ?>" class="inline-form">
                  <?= csrf_field() ?><input type="hidden" name="action" value="resolve"><input type="hidden" name="id" value="<?= (int) $r['id'] ?>">
                  <button class="btn btn-primary btn-sm" type="submit">Mark resolved</button>
                </form>
              <?php else: ?>
                <form method="post" action="<?= e(admin_url('reports')) ?>" class="inline-form">
                  <?= csrf_field() ?><input type="hidden" name="action" value="reopen"><input type="hidden" name="id" value="<?= (int) $r['id'] ?>">
                  <button class="btn btn-ghost btn-sm" type="submit">Reopen</button>
                </form>
              <?php endif; ?>
            </td>
            <td class="rowacts">
              <?php if (is_super_admin()): ?>
              <form method="post" action="<?= e(admin_url('reports')) ?>" class="inline-form" onsubmit="return confirm('Delete this report?')">
                <?= csrf_field() ?><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="<?= (int) $r['id'] ?>">
                <button class="btn btn-danger btn-sm" type="submit">Delete</button>
              </form>
              <?php endif; ?>
            </td>
          </tr>
        <?php endforeach; ?>
        </tbody>
      </table>
    </div>
  <?php endif; ?>
</div>
