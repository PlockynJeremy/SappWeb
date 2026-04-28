/* Sapp.js — logique front complète : filtres, recherche, rendu articles, panier */


/* ================================================
   PANIER — slider latéral
   ================================================ */

/* Ouvrir le panier */
function ouvrirPanier() {
  document.getElementById('panier-slider').classList.add('open');
  document.getElementById('panier-overlay').classList.add('open');
  document.body.style.overflow = 'hidden';
  chargerPanier();
}

/* Fermer le panier */
function fermerPanier() {
  document.getElementById('panier-slider').classList.remove('open');
  document.getElementById('panier-overlay').classList.remove('open');
  document.body.style.overflow = '';
}

/* Récupérer les articles du panier via PHP */
function chargerPanier() {
  fetch('Panier.php?action=lister')
    .then(function(r) { return r.json(); })
    .then(function(data) {
      if (!data.success) return;
      afficherPanier(data);
    });
}

/* Injecter les articles dans le DOM du slider */
function afficherPanier(data) {
  var body   = document.getElementById('panier-body');
  var footer = document.getElementById('panier-footer');
  body.innerHTML = '';

  if (data.items.length === 0) {
    body.innerHTML = '<div class="panier-vide">Votre panier est vide.</div>';
    footer.style.display = 'none';
    return;
  }

  footer.style.display = 'flex';

  data.items.forEach(function(item) {
    var div = document.createElement('div');
    div.className = 'panier-item';
    div.innerHTML =
      '<button class="panier-item-suppr" onclick="supprimerArticle(' + item.article_id + ')">✕</button>' +
      '<img src="./Img/Articles/' + item.Image + '" alt="' + item.Nom + '">' +
      '<div class="panier-item-nom">' + item.Nom + '</div>' +
      '<div class="panier-item-prix">' + parseFloat(item.Prix).toFixed(2).replace('.', ',') + ' €</div>' +
      '<div class="panier-item-qte">' +
        '<button onclick="changerQuantite(' + item.article_id + ', ' + (item.quantite - 1) + ')">−</button>' +
        '<span>' + item.quantite + '</span>' +
        '<button onclick="changerQuantite(' + item.article_id + ', ' + (item.quantite + 1) + ')">+</button>' +
      '</div>';
    body.appendChild(div);
  });

  document.getElementById('panier-nb').textContent = data.total_articles + ' article' + (data.total_articles > 1 ? 's' : '');
  document.getElementById('panier-total-prix').textContent = data.total_prix + ' €';
}

/* Ajouter un article au panier */
function ajouterAuPanier(article_id) {
  /* Vérif admin côté JS — la vraie sécurité est dans Panier.php */
  if (typeof IS_ADMIN !== 'undefined' && IS_ADMIN) {
    var btn = document.getElementById('btn-panier-article');
    if (btn) {
      btn.style.background = '#e60023';
      btn.textContent = "Vous ne pouvez pas utiliser cette fonctionnalité en tant qu'administrateur";
    }
    return;
  }

  var fd = new FormData();
  fd.append('action', 'ajouter');
  fd.append('article_id', article_id);

  fetch('Panier.php', { method: 'POST', body: fd })
    .then(function(r) { return r.json(); })
    .then(function(data) {
      if (data.success) ouvrirPanier();
    });
}

/* Supprimer un article du panier */
function supprimerArticle(article_id) {
  var fd = new FormData();
  fd.append('action', 'supprimer');
  fd.append('article_id', article_id);

  fetch('Panier.php', { method: 'POST', body: fd })
    .then(function(r) { return r.json(); })
    .then(function() { chargerPanier(); });
}

/* Modifier la quantité d'un article */
function changerQuantite(article_id, nouvelle_quantite) {
  var fd = new FormData();
  fd.append('action', 'quantite');
  fd.append('article_id', article_id);
  fd.append('quantite', nouvelle_quantite);

  fetch('Panier.php', { method: 'POST', body: fd })
    .then(function(r) { return r.json(); })
    .then(function() { chargerPanier(); });
}


/* ================================================
   INDEX — filtres, recherche, rendu articles
   Ces fonctions ne s'exécutent que si ARTICLES est défini
   (variable injectée par Index.php)
   ================================================ */

if (typeof ARTICLES !== 'undefined') {

  /* Échapper les caractères HTML */
  function esc(s) {
    return String(s == null ? '' : s)
      .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');
  }

  /* État des filtres actifs */
  var filtres = { type: [], couleur: [], taille: [], genre: [], prixMin: 0, prixMax: 1000 };
  var recherche = '';

  /* Générer et injecter les cartes articles */
  function renderArticles() {
    var res = ARTICLES.filter(function(a) {
      if (filtres.type.length    && filtres.type.indexOf(a.Type)       === -1) return false;
      if (filtres.couleur.length && filtres.couleur.indexOf(a.couleur) === -1) return false;
      if (filtres.taille.length  && filtres.taille.indexOf(a.Taille)   === -1) return false;
      if (filtres.genre.length   && filtres.genre.indexOf(a.Genre)     === -1) return false;
      if (parseFloat(a.Prix) < filtres.prixMin) return false;
      if (parseFloat(a.Prix) > filtres.prixMax) return false;
      if (recherche && a.Nom.toLowerCase().indexOf(recherche) === -1) return false;
      return true;
    });

    var l1    = document.getElementById('articles-ligne1');
    var l2    = document.getElementById('articles-ligne2');
    var noRes = document.getElementById('no-results');
    l1.innerHTML = '';
    l2.innerHTML = '';

    if (res.length === 0) {
      noRes.style.display = 'block';
      renderTags();
      return;
    }
    noRes.style.display = 'none';

    res.forEach(function(a, i) {
      var p = parseFloat(a.Prix).toFixed(2).replace('.', ',');
      var html =
        '<div class="' + (i < 2 ? 'card-article-l1' : 'card-article') + '" onclick="window.location=\'Article.php?id=' + a.Id + '\'" style="cursor:pointer;">' +
        '<img src="./Img/Articles/' + esc(a.Image) + '" alt="' + esc(a.Nom) + '">' +
        '<h3>' + esc(a.Nom) + '</h3>' +
        '<p class="infos">' + esc(a.Type) + ' • ' + esc(a.couleur) + '</p>' +
        '<p class="prix">' + p + ' €</p>' +
        '</div>';
      if (i < 2) l1.innerHTML += html; else l2.innerHTML += html;
    });

    renderTags();
  }

  /* Afficher les badges des filtres actifs */
  function renderTags() {
    var zone  = document.getElementById('filtre-tags');
    var reset = document.getElementById('btn-reset');

    Array.from(zone.children).forEach(function(c) {
      if (c.id !== 'btn-reset') c.remove();
    });

    var actifs = false;
    var labels = { type: 'Type', couleur: 'Couleur', taille: 'Taille', genre: 'Genre' };

    ['type', 'couleur', 'taille', 'genre'].forEach(function(g) {
      filtres[g].forEach(function(val) {
        actifs = true;
        var tag = document.createElement('span');
        tag.className = 'badge bg-light text-dark f-tag';
        tag.innerHTML = labels[g] + ' : ' + val + ' <span class="f-tag-x" data-group="' + g + '" data-val="' + val + '">✕</span>';
        zone.insertBefore(tag, reset);
      });
    });

    /* Tag plage de prix */
    if (filtres.prixMin !== PRIX_MIN_INIT || filtres.prixMax !== PRIX_MAX_INIT) {
      actifs = true;
      var tagP = document.createElement('span');
      tagP.className = 'badge bg-light text-dark f-tag';
      tagP.innerHTML = 'Prix : ' + filtres.prixMin + '€ – ' + filtres.prixMax + '€ <span class="f-tag-x" data-group="prix" data-val="">✕</span>';
      zone.insertBefore(tagP, reset);
    }

    reset.style.display = actifs ? 'inline-flex' : 'none';
  }

  /* Supprimer un filtre via son badge ✕ */
  document.getElementById('filtre-tags').addEventListener('click', function(e) {
    if (!e.target.classList.contains('f-tag-x')) return;
    var g   = e.target.dataset.group;
    var val = e.target.dataset.val;
    if (g === 'prix') {
      filtres.prixMin = PRIX_MIN_INIT;
      filtres.prixMax = PRIX_MAX_INIT;
      document.getElementById('slider-min').value = PRIX_MIN_INIT;
      document.getElementById('slider-max').value = PRIX_MAX_INIT;
      updatePrixUI();
    } else {
      filtres[g] = filtres[g].filter(function(v) { return v !== val; });
      var cb = document.querySelector('.f-cb[name="' + g + '"][value="' + val + '"]');
      if (cb) cb.checked = false;
    }
    renderArticles();
  });

  /* Cocher / décocher un filtre */
  document.querySelectorAll('.f-cb').forEach(function(cb) {
    cb.addEventListener('change', function() {
      var g = cb.name;
      if (cb.checked) {
        if (filtres[g].indexOf(cb.value) === -1) filtres[g].push(cb.value);
      } else {
        filtres[g] = filtres[g].filter(function(v) { return v !== cb.value; });
      }
      renderArticles();
    });
  });

  /* Slider double pour la plage de prix */
  var sliderMin = document.getElementById('slider-min');
  var sliderMax = document.getElementById('slider-max');

  function updatePrixUI() {
    var mn   = parseInt(sliderMin.value);
    var mx   = parseInt(sliderMax.value);
    var pct1 = mn / 1000 * 100;
    var pct2 = mx / 1000 * 100;
    document.getElementById('prix-fill').style.left  = pct1 + '%';
    document.getElementById('prix-fill').style.width = (pct2 - pct1) + '%';
    document.getElementById('label-prix-min').textContent = mn + '€';
    document.getElementById('label-prix-max').textContent = mx + '€';
  }

  sliderMin.addEventListener('input', function() {
    if (parseInt(sliderMin.value) > parseInt(sliderMax.value)) sliderMin.value = sliderMax.value;
    filtres.prixMin = parseInt(sliderMin.value);
    updatePrixUI();
    renderArticles();
  });

  sliderMax.addEventListener('input', function() {
    if (parseInt(sliderMax.value) < parseInt(sliderMin.value)) sliderMax.value = sliderMin.value;
    filtres.prixMax = parseInt(sliderMax.value);
    updatePrixUI();
    renderArticles();
  });

  /* Barre de recherche */
  var rechercheInput = document.getElementById('recherche-input');
  var rechercheClear = document.getElementById('recherche-clear');

  rechercheInput.addEventListener('input', function() {
    recherche = rechercheInput.value.toLowerCase().trim();
    rechercheClear.style.display = recherche ? 'block' : 'none';
    renderArticles();
  });

  rechercheClear.addEventListener('click', function() {
    rechercheInput.value = '';
    recherche = '';
    rechercheClear.style.display = 'none';
    renderArticles();
  });

  /* Bouton réinitialiser tous les filtres */
  document.getElementById('btn-reset').addEventListener('click', function() {
    filtres.type = []; filtres.couleur = []; filtres.taille = []; filtres.genre = [];
    filtres.prixMin = PRIX_MIN_INIT;
    filtres.prixMax = PRIX_MAX_INIT;
    recherche = '';
    rechercheInput.value = '';
    rechercheClear.style.display = 'none';
    document.querySelectorAll('.f-cb').forEach(function(cb) { cb.checked = false; });
    sliderMin.value = PRIX_MIN_INIT;
    sliderMax.value = PRIX_MAX_INIT;
    updatePrixUI();
    renderArticles();
  });

  /* Initialisation */
  updatePrixUI();
  renderArticles();
}


/* ================================================
   ARTICLE — sélection des miniatures
   S'exécute uniquement sur la page Article.php
   ================================================ */

document.addEventListener('DOMContentLoaded', function() {

  /* Activation de la miniature cliquée */
  document.querySelectorAll('.thumb').forEach(function(thumb) {
    thumb.addEventListener('click', function() {
      document.querySelectorAll('.thumb').forEach(function(t) { t.classList.remove('active'); });
      thumb.classList.add('active');
      /* Quand les vraies images seront disponibles, changer l'image principale ici */
      /* ex : document.querySelector('.img-principale img').src = thumb.dataset.src; */
    });
  });

  /* Bouton fermer le panier */
  var btnClose = document.getElementById('panier-close');
  if (btnClose) btnClose.addEventListener('click', fermerPanier);

  /* Overlay du panier */
  var overlay = document.getElementById('panier-overlay');
  if (overlay) overlay.addEventListener('click', fermerPanier);

  /* Bouton panier dans la navbar */
  var btnNavPanier = document.getElementById('nav-panier');
  if (btnNavPanier) btnNavPanier.addEventListener('click', function(e) {
    e.preventDefault();
    ouvrirPanier();
  });

});
