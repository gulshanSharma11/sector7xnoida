<?php /** @var array $society $catCounts @var int $total @var ?array $activeCat @var array $subCounts @var ?array $activeSub $contactCat @var array $list $phones $ratings @var array $faqs */ ?>
<section class="page-head">
  <div class="wrap">
    <nav class="crumbs" aria-label="Breadcrumb">
      <a href="<?= e(url('/?all=1')) ?>">Home</a><span>/</span>
      <a href="<?= e(url('/?all=1#societies')) ?>">Societies</a><span>/</span>
      <?php if ($activeCat): ?>
        <a href="<?= e(url('/society/' . $society['slug'])) ?>"><?= e($society['name']) ?></a><span>/</span>
        <?php if ($activeSub): ?>
          <a href="<?= e(url('/society/' . $society['slug']) . '?cat=' . rawurlencode($activeCat['slug'])) ?>"><?= e($activeCat['name']) ?></a><span>/</span>
          <span aria-current="page"><?= e($activeSub['name']) ?></span>
        <?php else: ?>
          <span aria-current="page"><?= e($activeCat['name']) ?></span>
        <?php endif; ?>
      <?php else: ?>
        <span aria-current="page"><?= e($society['name']) ?></span>
      <?php endif; ?>
    </nav>
    <p class="notice" style="margin-top:4px"><a href="<?= e(url('/switch-society')) ?>">Not <?= e($society['name']) ?>? Choose a different society</a></p>

    <?php if ($contactCat): ?>
      <h1><span aria-hidden="true"><?= e($contactCat['icon']) ?></span> <?= e($contactCat['name']) ?> in <?= e($society['name']) ?></h1>
      <p class="muted"><?= plural(count($list), 'contact', 'contacts') ?>. Tap a number to call, or WhatsApp where available.</p>
    <?php elseif ($activeCat): ?>
      <h1><span aria-hidden="true"><?= e($activeCat['icon']) ?></span> <?= e($activeCat['name']) ?> in <?= e($society['name']) ?></h1>
      <p class="muted">Choose a type of <?= e($activeCat['name']) ?> below to see contacts.</p>
    <?php else: ?>
      <h1><?= e($society['name']) ?></h1>
      <p class="muted"><?= plural($total, 'contact', 'contacts') ?> in <?= plural(count($catCounts), 'category', 'categories') ?>. Choose a category below to see its contacts.</p>
    <?php endif; ?>

    <?php if (!can_see_contact()): ?>
      <p class="notice">Please <a href="<?= e(url('/login?next=' . rawurlencode($_SERVER['REQUEST_URI'] ?? '/'))) ?>">login with your mobile number</a> to view phone numbers.</p>
    <?php endif; ?>

    <?php if ($contactCat): ?>
    <div class="toolbar">
      <label class="sr" for="pfilter">Search in <?= e($contactCat['name']) ?></label>
      <input id="pfilter" class="search-in" type="search" placeholder="Search name, speciality or area..." autocomplete="off" data-provider-filter>
    </div>
    <?php
      // Specialization chips: only worth showing when there are several distinct,
      // non-empty specializations among this category's contacts (e.g. Doctors ->
      // General Physician / Ortho / Gyno / ...). Counts come from the already-loaded
      // $list, so no extra query is needed.
      $specCounts = [];
      foreach ($list as $p) {
          $s = trim($p['specialization']);
          if ($s === '') continue;
          $key = mb_strtolower($s);
          if (!isset($specCounts[$key])) $specCounts[$key] = ['label' => $s, 'n' => 0];
          $specCounts[$key]['n']++;
      }
      uasort($specCounts, fn($a, $b) => $b['n'] <=> $a['n']);
    ?>
    <?php if (count($specCounts) > 1): ?>
    <div class="chips-wrap">
      <div class="chips" role="group" aria-label="Filter by specialization" data-spec-chips>
        <button type="button" class="chip is-on" data-spec-val="">All <small>(<?= count($list) ?>)</small></button>
        <?php foreach ($specCounts as $key => $sc): ?>
          <button type="button" class="chip" data-spec-val="<?= e($key) ?>"><?= e($sc['label']) ?> <small>(<?= $sc['n'] ?>)</small></button>
        <?php endforeach; ?>
      </div>
    </div>
    <?php endif; ?>
    <?php endif; ?>
  </div>
</section>

<div class="wrap listing">
  <?php if (!$activeCat): ?>
    <!-- Category menu only - no contact details rendered here. A specific category
         must be chosen (server round-trip) before any phone number appears in the page. -->
    <div class="cat-grid">
      <?php foreach ($catCounts as $c): ?>
        <a class="cat" href="<?= e(url('/society/' . $society['slug']) . '?cat=' . rawurlencode($c['slug'])) ?>">
          <span class="cat-ico" aria-hidden="true"><?= e($c['icon']) ?></span>
          <span class="cat-name"><?= e($c['name']) ?></span>
          <span class="cat-n"><?= (int) $c['n'] ?></span>
        </a>
      <?php endforeach; ?>
    </div>

    <section class="section" id="faq" style="padding-top:28px">
      <h2>FAQs about <?= e($society['name']) ?></h2>
      <div class="faq-list">
        <?php foreach ($faqs as [$q, $a]): ?>
          <details class="faq-item">
            <summary><?= e($q) ?></summary>
            <p><?= e($a) ?></p>
          </details>
        <?php endforeach; ?>
      </div>
    </section>
  <?php elseif (!$contactCat): ?>
    <!-- This category has subcategories (e.g. Home Tuition -> Chess, Maths,
         German...). Show those as tiles; still no contact details here. -->
    <div class="cat-grid">
      <?php foreach ($subCounts as $sc): ?>
        <a class="cat" href="<?= e(url('/society/' . $society['slug']) . '?cat=' . rawurlencode($activeCat['slug']) . '&sub=' . rawurlencode($sc['slug'])) ?>">
          <span class="cat-ico" aria-hidden="true"><?= e($sc['icon']) ?></span>
          <span class="cat-name"><?= e($sc['name']) ?></span>
          <span class="cat-n"><?= (int) $sc['n'] ?></span>
        </a>
      <?php endforeach; ?>
    </div>
    <p class="back-link"><a href="<?= e(url('/society/' . $society['slug'])) ?>">&larr; Back to all categories in <?= e($society['name']) ?></a></p>
  <?php else: ?>
    <div class="listing-layout">
      <div class="listing-main">
        <section class="cat-section">
          <div class="pgrid">
            <?php foreach ($list as $p): echo provider_card($p, $phones[(int) $p['id']] ?? [], $ratings[(int) $p['id']] ?? null); endforeach; ?>
          </div>
        </section>
        <p class="empty" id="pempty" hidden>No contact matches your search.</p>
        <p class="back-link"><a href="<?= e($activeSub ? (url('/society/' . $society['slug']) . '?cat=' . rawurlencode($activeCat['slug'])) : url('/society/' . $society['slug'])) ?>">&larr; Back to <?= e($activeSub ? $activeCat['name'] : ('all categories in ' . $society['name'])) ?></a></p>
      </div>
      <?= render_ad_rail() ?>
    </div>
  <?php endif; ?>
</div>
