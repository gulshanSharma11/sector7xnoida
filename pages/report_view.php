<?php /** @var array $societies @var int $prefillSocietyId @var string $error $success */ ?>
<section class="auth">
  <div class="wrap">
    <div class="auth-card" style="max-width:560px">
      <h1>Report a wrong number, or request a new contact</h1>
      <p class="muted">Found a number that no longer works, or want a service added for your society? Let us know below - no login needed.</p>

      <?php if ($error): ?><div class="alert alert-err" role="alert"><?= e($error) ?></div><?php endif; ?>
      <?php if ($success): ?><div class="alert alert-ok" role="status"><?= e($success) ?></div><?php endif; ?>

      <form method="post" action="<?= e(url('/report')) ?>" novalidate>
        <?= csrf_field() ?>
        <input type="text" name="hp" value="" autocomplete="off" tabindex="-1" style="position:absolute;left:-9999px" aria-hidden="true">

        <label for="rtype">What is this about?</label>
        <select id="rtype" name="type">
          <option value="wrong_number">A number is wrong or outdated</option>
          <option value="add_listing">Add a new contact / service</option>
          <option value="other">Something else</option>
        </select>

        <label for="rsociety">Society (optional)</label>
        <select id="rsociety" name="society_id">
          <option value="">Not sure / general</option>
          <?php foreach ($societies as $s): ?>
            <option value="<?= (int) $s['id'] ?>" <?= $prefillSocietyId === (int) $s['id'] ? 'selected' : '' ?>><?= e($s['name']) ?></option>
          <?php endforeach; ?>
        </select>

        <label for="rmessage">Details</label>
        <textarea id="rmessage" name="message" rows="4" required placeholder="e.g. 'Sharma Plumber's number doesn't connect anymore' or 'Please add XYZ Electrician, number 98xxxxxxx'"></textarea>

        <div class="row">
          <div><label for="rname">Your name (optional)</label><input id="rname" name="name" type="text"></div>
          <div><label for="rphone">Your phone (optional)</label><input id="rphone" name="phone" type="tel" inputmode="numeric"></div>
        </div>
        <label for="remail">Your email (optional, if you want a reply)</label>
        <input id="remail" name="email" type="email">

        <button class="btn btn-primary btn-block" type="submit" style="margin-top:14px">Send</button>
      </form>
    </div>
  </div>
</section>
