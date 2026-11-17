<?php /** @var array $societies @var int $totalProviders @var int $totalCats @var array $topCats @var array|null $lastSociety @var array $faqs */ ?>
<section class="hero">
  <div class="wrap hero-grid">
    <div class="hero-copy">
      <p class="eyebrow">Sector7x Noida &middot; society directory</p>
      <h1>Every local number your Noida society needs, <span>in one place.</span></h1>
      <p class="lead">Doctors, pandit ji, RO technicians, plumbers, milkmen, drivers and more across <?= count($societies) ?>+ Noida societies. Pick your society and call in one tap.</p>
      <form class="hero-search" action="<?= e(url('/search')) ?>" method="get" role="search">
        <label class="sr" for="hq">Search a service</label>
        <input id="hq" type="search" name="q" placeholder="Try: doctor, plumber, RO, pandit..." autocomplete="off">
        <button class="btn btn-accent" type="submit">Search</button>
      </form>
      <dl class="stats">
        <div><dt><?= count($societies) ?></dt><dd>Societies</dd></div>
        <div><dt><?= $totalProviders ?></dt><dd>Contacts</dd></div>
        <div><dt><?= $totalCats ?></dt><dd>Categories</dd></div>
      </dl>
    </div>
    <div class="hero-art" aria-hidden="true">
      <div class="phone-card">
        <div class="pc-head"><span class="dot"></span><span class="dot"></span><span class="dot"></span></div>
        <div class="pc-row"><i>🩺</i><div><b>Doctors</b><small>Tap to call</small></div><em>Call</em></div>
        <div class="pc-row"><i>🪔</i><div><b>Pandit Ji</b><small>Puja &amp; Katha</small></div><em>Call</em></div>
        <div class="pc-row"><i>💧</i><div><b>RO Technician</b><small>Service &amp; repair</small></div><em class="wa">WhatsApp</em></div>
        <div class="pc-row"><i>🥛</i><div><b>Milkman</b><small>Daily delivery</small></div><em>Call</em></div>
      </div>
    </div>
  </div>
</section>

<?php if ($lastSociety): ?>
<section class="section section-alt" id="continue-society">
  <div class="wrap">
    <div class="continue-card">
      <a class="continue-main" href="<?= e(url('/society/' . $lastSociety['slug'])) ?>">
        <span class="continue-ico" aria-hidden="true"><?= e(mb_strtoupper(mb_substr($lastSociety['name'], 0, 1))) ?></span>
        <span class="continue-text">
          <b>Welcome back! Continue to <?= e($lastSociety['name']) ?></b>
          <small>Your last viewed society</small>
        </span>
        <span class="continue-arrow" aria-hidden="true">&rarr;</span>
      </a>
      <a class="continue-switch" href="<?= e(url('/switch-society')) ?>">Not your society? Choose a different one below</a>
    </div>
  </div>
</section>
<?php endif; ?>

<section class="section" id="societies">
  <div class="wrap">
    <p class="intro-blurb">Sector7xNoida is a free local contact directory covering <?= count($societies) ?> Noida societies, <?= $totalProviders ?> verified contacts and <?= $totalCats ?> service categories - from doctors and pandit ji to RO technicians, plumbers, electricians and milkmen.</p>
    <div class="section-head">
      <div>
        <h2>Choose your Noida society</h2>
        <p class="muted">Each society page lists contacts category by category.</p>
      </div>
      <div class="filterbox">
        <label class="sr" for="socfilter">Filter societies</label>
        <input id="socfilter" type="search" placeholder="Type society name..." autocomplete="off" data-filter-target="#socgrid .soc">
      </div>
    </div>
    <div class="soc-grid" id="socgrid">
      <?php foreach ($societies as $s): ?>
        <a class="soc" href="<?= e(url('/society/' . $s['slug'])) ?>" data-search="<?= e(mb_strtolower($s['name'])) ?>">
          <span class="soc-initial" aria-hidden="true"><?= e(mb_strtoupper(mb_substr($s['name'], 0, 1))) ?></span>
          <span class="soc-name"><?= e($s['name']) ?></span>
          <span class="soc-meta"><?= plural((int) $s['providers'], 'contact', 'contacts') ?> &middot; <?= plural((int) $s['cats'], 'category', 'categories') ?></span>
        </a>
      <?php endforeach; ?>
    </div>
    <p class="empty" id="socempty" hidden>No society matches that name.</p>
  </div>
</section>

<?= render_ad_banner() ?>

<section class="section section-alt">
  <div class="wrap">
    <div class="section-head"><div><h2>Popular services</h2><p class="muted">Jump straight to what you need across all societies.</p></div></div>
    <div class="cat-grid">
      <?php foreach ($topCats as $c): ?>
        <a class="cat" href="<?= e(url('/search?c=' . $c['slug'])) ?>">
          <span class="cat-ico" aria-hidden="true"><?= e($c['icon']) ?></span>
          <span class="cat-name"><?= e($c['name']) ?></span>
          <span class="cat-n"><?= (int) $c['n'] ?></span>
        </a>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<section class="section" id="faq">
  <div class="wrap">
    <div class="section-head"><div><h2>Frequently asked questions</h2><p class="muted">Common questions about Sector7xNoida and Noida society contacts.</p></div></div>
    <div class="faq-list">
      <?php foreach ($faqs as [$q, $a]): ?>
        <details class="faq-item">
          <summary><?= e($q) ?></summary>
          <p><?= e($a) ?></p>
        </details>
      <?php endforeach; ?>
    </div>
  </div>
</section>
