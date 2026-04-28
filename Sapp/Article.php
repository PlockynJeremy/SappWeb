<?php
require_once 'Bdd/db.php';
session_start();

$id = isset($_GET['id']) ? intval($_GET['id']) : 0;
if ($id <= 0) { header('Location: Index.php'); exit; }

$stmt = $db->prepare('SELECT * FROM articles WHERE Id = ?');
$stmt->execute([$id]);
$a = $stmt->fetch(PDO::FETCH_ASSOC);
if (!$a) { header('Location: Index.php'); exit; }

$isAdmin = (isset($_SESSION['role']) && $_SESSION['role'] === 'admin') ? 'true' : 'false';

/* Enregistrer la vue */
$vue = $db->prepare('INSERT INTO stats_vues (article_id) VALUES (?)');
$vue->execute([$a['Id']]);
?>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><?= htmlspecialchars($a['Nom']) ?> — Sapp</title>
  <link rel="shortcut icon" href="./Img/logo/Logobleu.png">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Crafty+Girls&family=Poppins:wght@400;600;700&family=Rock+Salt&display=swap">
  <link rel="stylesheet" href="Article.css">
  <link rel="stylesheet" href="Panier.css">
</head>
<body>

<!-- NAVBAR -->
<header class="navbarre">
  <a href="Index.php"><img src="./Img/logo/LogoClair.png" class="logo" alt="Sapp"></a>
  <div class="nav-right">
    <div class="dropdown">
      <img src="./Img/Icone/Login.png" class="icon-login dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false" alt="Menu">
      <ul class="dropdown-menu dropdown-menu-end">
        <?php if (isset($_SESSION['username'])): ?>
          <li><span class="dropdown-item-text fw-bold"><?= htmlspecialchars($_SESSION['username']) ?></span></li>
          <li><hr class="dropdown-divider"></li>
          <?php if ($_SESSION['role'] === 'admin'): ?>
            <li><a class="dropdown-item" href="admin-dashboard.php">Gestion des articles</a></li>
          <?php else: ?>
            <li><a class="dropdown-item" href="#" id="nav-panier">Panier</a></li>
          <?php endif; ?>
          <li><a class="dropdown-item" href="logout.php">Déconnexion</a></li>
        <?php else: ?>
          <li><a class="dropdown-item" href="login.php">Se connecter / Créer un compte</a></li>
        <?php endif; ?>
      </ul>
    </div>
  </div>
</header>

<!-- PAGE ARTICLE -->
<div class="page-article">

  <!-- Colonne image -->
  <div class="col-image">
    <div class="img-principale">
      <img src="./Img/Articles/<?= htmlspecialchars($a['Image']) ?>" alt="<?= htmlspecialchars($a['Nom']) ?>">
    </div>
    <div class="img-thumbs">
      <div class="thumb active">Image 1</div>
      <div class="thumb">Image 2</div>
      <div class="thumb">Image 3</div>
      <div class="thumb">Image 4</div>
    </div>
  </div>

  <!-- Colonne infos -->
  <div class="col-info">

    <!-- Prix et stock -->
    <div class="bloc-prix">
      <span class="prix-val"><?= number_format($a['Prix'], 2, ',', ' ') ?> €</span>
      <?php if ($a['Stock'] > 0): ?>
        <span class="stock-label">● Encore en stock (<?= (int)$a['Stock'] ?>)</span>
      <?php else: ?>
        <span class="stock-label rupture">● Rupture de stock</span>
      <?php endif; ?>
    </div>

    <!-- Nom -->
    <div class="bloc-nom">
      <h1><?= htmlspecialchars($a['Nom']) ?></h1>
    </div>

    <!-- Tags type / couleur / genre -->
    <div class="bloc-tags">
      <div class="tag-item tag-type"><?= htmlspecialchars($a['Type']    ?: '—') ?></div>
      <div class="tag-item tag-couleur"><?= htmlspecialchars($a['couleur'] ?: '—') ?></div>
      <div class="tag-item tag-genre"><?= htmlspecialchars($a['Genre']   ?: '—') ?></div>
    </div>

    <!-- Description -->
    <div class="bloc-description">
      <?php if (!empty($a['Description'])): ?>
        <p><?= nl2br(htmlspecialchars($a['Description'])) ?></p>
      <?php else: ?>
        <p class="desc-vide">Aucune description disponible.</p>
      <?php endif; ?>
    </div>

    <!-- Boutons panier et retour -->
    <div class="bloc-panier">
      <a href="Index.php" class="btn-retour">← Retour</a>
      <button class="btn-panier" id="btn-panier-article" onclick="ajouterAuPanier(<?= $a['Id'] ?>)">
        Ajouter au panier
      </button>
    </div>

  </div>
</div>

<!-- Slider panier -->
<div class="panier-overlay" id="panier-overlay"></div>
<div class="panier-slider"  id="panier-slider">
  <div class="panier-header">
    <span class="panier-titre">🛒 Mon Panier</span>
    <button class="panier-close" id="panier-close">✕</button>
  </div>
  <div class="panier-body"   id="panier-body"></div>
  <div class="panier-footer" id="panier-footer" style="display:none;">
    <div class="panier-total">
      <span class="panier-nb-articles"  id="panier-nb"></span>
      <span class="panier-total-prix"   id="panier-total-prix"></span>
    </div>
    <button class="btn-commander">Commander</button>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- Variable PHP injectée pour Sapp.js -->
<script>var IS_ADMIN = <?= $isAdmin ?>;</script>

<script src="Sapp.js"></script>
</body>
</html>
