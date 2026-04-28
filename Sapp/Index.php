<?php
require_once 'Bdd/db.php';
session_start();

$stmt = $db->prepare('SELECT * FROM articles ORDER BY Id DESC');
$stmt->execute();
$articles = $stmt->fetchAll(PDO::FETCH_ASSOC);

$isAdmin    = (isset($_SESSION['role']) && $_SESSION['role'] === 'admin') ? 'true' : 'false';
$isLogged   = isset($_SESSION['user_id']) ? 'true' : 'false';
$articlesJson = json_encode($articles, JSON_HEX_TAG | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_HEX_AMP);
?>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Sapp</title>
  <link rel="shortcut icon" href="./Img/logo/Logobleu.png">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="Sapp.css">
  <link rel="stylesheet" href="Panier.css">
</head>
<body>

<!-- NAVBAR -->
<header class="navbarre">
  <img src="./Img/logo/LogoClair.png" class="logo" alt="Sapp">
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

<!-- SLIDER IMAGES -->
<section class="cadre-slider">
  <div class="slider">
    <div class="slide"><img src="./Img/slogan.jpg"      alt=""></div>
    <div class="slide"><img src="./Img/Accessoire.jpg"  alt=""></div>
    <div class="slide"><img src="./Img/Pull.jpg"        alt=""></div>
    <div class="slide"><img src="./Img/Collection.jpg"  alt=""></div>
    <div class="slide"><img src="./Img/Casquette.jpg"   alt=""></div>
  </div>
</section>

<!-- LIGNE 1 : filtres + 2 articles en vedette + image promo -->
<section class="ligne1">
  <div class="article">

    <!-- Barre de filtres -->
    <div class="nav-zone">
      <div class="bdr">

        <!-- Filtres actifs -->
        <div class="bdr-filtres d-flex align-items-center">

          <!-- Type -->
          <div class="f-groupe px-2">
            <div class="f-titre text-white text-uppercase fw-bold text-center mb-1" style="font-size:11px;letter-spacing:1.5px;">Type</div>
            <div class="d-flex flex-wrap gap-1">
              <?php foreach (['Accessoire', 'Bas', 'Haut', 'Chaussure'] as $v): ?>
              <div>
                <input type="checkbox" class="btn-check f-cb" name="type" value="<?= $v ?>" id="type-<?= $v ?>" autocomplete="off">
                <label class="btn btn-outline-light btn-sm py-0 px-2" style="font-size:11px;" for="type-<?= $v ?>"><?= $v ?></label>
              </div>
              <?php endforeach; ?>
            </div>
          </div>

          <div class="vr opacity-25 mx-1"></div>

          <!-- Couleur -->
          <div class="f-groupe px-2">
            <div class="f-titre text-white text-uppercase fw-bold text-center mb-1" style="font-size:11px;letter-spacing:1.5px;">Couleur</div>
            <div class="d-flex flex-wrap gap-1">
              <?php foreach (['Rouge', 'Rose', 'Noir', 'Blanc', 'Gris', 'Marron', 'Vert', 'Bleu', 'Violet', 'Jaune'] as $v): ?>
              <div>
                <input type="checkbox" class="btn-check f-cb" name="couleur" value="<?= $v ?>" id="couleur-<?= $v ?>" autocomplete="off">
                <label class="btn btn-outline-light btn-sm py-0 px-2" style="font-size:11px;" for="couleur-<?= $v ?>"><?= $v ?></label>
              </div>
              <?php endforeach; ?>
            </div>
          </div>

          <div class="vr opacity-25 mx-1"></div>

          <!-- Taille -->
          <div class="f-groupe px-2">
            <div class="f-titre text-white text-uppercase fw-bold text-center mb-1" style="font-size:11px;letter-spacing:1.5px;">Taille</div>
            <div class="d-flex gap-2">
              <div>
                <div class="text-white-50 text-center mb-1" style="font-size:9px;text-transform:uppercase;letter-spacing:.8px;">Vêtement</div>
                <div class="d-flex flex-wrap gap-1">
                  <?php foreach (['XS', 'S', 'M', 'L', 'XL', 'XXL'] as $v): ?>
                  <div>
                    <input type="checkbox" class="btn-check f-cb" name="taille" value="<?= $v ?>" id="taille-<?= $v ?>" autocomplete="off">
                    <label class="btn btn-outline-light btn-sm py-0 px-2" style="font-size:11px;" for="taille-<?= $v ?>"><?= $v ?></label>
                  </div>
                  <?php endforeach; ?>
                </div>
              </div>
              <div class="vr opacity-25"></div>
              <div>
                <div class="text-white-50 text-center mb-1" style="font-size:9px;text-transform:uppercase;letter-spacing:.8px;">Chaussure</div>
                <div class="d-flex flex-wrap gap-1">
                  <?php for ($i = 36; $i <= 44; $i++): ?>
                  <div>
                    <input type="checkbox" class="btn-check f-cb" name="taille" value="<?= $i ?>" id="taille-<?= $i ?>" autocomplete="off">
                    <label class="btn btn-outline-light btn-sm py-0 px-2" style="font-size:11px;" for="taille-<?= $i ?>"><?= $i ?></label>
                  </div>
                  <?php endfor; ?>
                </div>
              </div>
            </div>
          </div>

          <div class="vr opacity-25 mx-1"></div>

          <!-- Prix -->
          <div class="f-groupe px-2" style="min-width:150px;">
            <div class="f-titre text-white text-uppercase fw-bold text-center mb-1" style="font-size:11px;letter-spacing:1.5px;">Prix</div>
            <div class="d-flex justify-content-between mb-1">
              <span class="text-white fw-semibold" style="font-size:10px;" id="label-prix-min">0€</span>
              <span class="text-white-50"          style="font-size:10px;">–</span>
              <span class="text-white fw-semibold" style="font-size:10px;" id="label-prix-max">1000€</span>
            </div>
            <div class="prix-range-wrap">
              <div class="prix-range-track"></div>
              <div class="prix-range-fill" id="prix-fill"></div>
              <input type="range" class="prix-range" id="slider-min" min="0" max="1000" value="0"    step="1">
              <input type="range" class="prix-range" id="slider-max" min="0" max="1000" value="1000" step="1">
            </div>
          </div>

          <div class="vr opacity-25 mx-1"></div>

          <!-- Genre -->
          <div class="f-groupe px-2">
            <div class="f-titre text-white text-uppercase fw-bold text-center mb-1" style="font-size:11px;letter-spacing:1.5px;">Genre</div>
            <div class="d-flex flex-wrap gap-1">
              <?php foreach (['Mixte', 'Féminin', 'Masculin'] as $v): ?>
              <div>
                <input type="checkbox" class="btn-check f-cb" name="genre" value="<?= $v ?>" id="genre-<?= $v ?>" autocomplete="off">
                <label class="btn btn-outline-light btn-sm py-0 px-2" style="font-size:11px;" for="genre-<?= $v ?>"><?= $v ?></label>
              </div>
              <?php endforeach; ?>
            </div>
          </div>

        </div>

        <!-- Tags des filtres actifs -->
        <div class="bdr-tags d-flex align-items-center flex-wrap gap-1 px-2" id="filtre-tags">
          <button class="btn btn-danger btn-sm py-0 f-reset" id="btn-reset" style="display:none;font-size:10px;">✕ Réinitialiser</button>
        </div>

      </div>

      <!-- Barre de recherche -->
      <div class="filtre d-flex align-items-center px-3">
        <div class="input-group">
          <span class="input-group-text bg-white border-end-0">
            <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" fill="currentColor" class="text-muted" viewBox="0 0 16 16">
              <path d="M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001c.03.04.062.078.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1.007 1.007 0 0 0-.115-.099zm-5.242 1.156a5.5 5.5 0 1 1 0-11 5.5 5.5 0 0 1 0 11z"/>
            </svg>
          </span>
          <input type="text" id="recherche-input" class="form-control border-start-0 shadow-none" placeholder="Rechercher un article…">
          <button class="btn btn-dark px-3" id="recherche-clear" style="display:none;" type="button">✕</button>
        </div>
      </div>
    </div>

    <!-- 2 premiers articles (ligne 1) — rendus par Sapp.js -->
    <div class="articles-ligne1" id="articles-ligne1"></div>
  </div>

  <!-- Image promotionnelle -->
  <div class="promo">
    <img src="./Img/Promo.jpg" alt="Promo">
  </div>
</section>

<!-- LIGNE 2 : reste des articles -->
<section class="ligne2">
  <div class="article" id="articles-ligne2"></div>
</section>

<!-- Message aucun résultat -->
<div id="no-results" style="display:none; text-align:center; padding:40px; font-size:18px; color:#aaa;">
  Aucun article ne correspond à votre sélection.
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

<!-- Variables PHP injectées pour Sapp.js -->
<script>
var ARTICLES      = <?= $articlesJson ?>;
var PRIX_MIN_INIT = 0;
var PRIX_MAX_INIT = 1000;
var IS_ADMIN      = <?= $isAdmin ?>;
var IS_LOGGED     = <?= $isLogged ?>;
</script>

<script src="Sapp.js"></script>
</body>
</html>
