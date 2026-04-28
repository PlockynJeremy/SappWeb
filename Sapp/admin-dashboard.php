<?php
session_start();

/* Accès réservé aux admins */
if (!isset($_SESSION['role']) || $_SESSION['role'] !== 'admin') {
    header('Location: Index.php');
    exit;
}

require_once 'Bdd/db.php';
?>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin — Articles</title>
  <link rel="shortcut icon" href="./Img/logo/Logobleu.png">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="Sapp.css">
</head>
<body class="bg-light">

<!-- NAVBAR -->
<header class="navbarre">
  <a href="Index.php">
    <img src="./Img/logo/LogoClair.png" class="logo" alt="Sapp">
  </a>
  <div class="nav-right">
    <div class="dropdown">
      <img src="./Img/Icone/Login.png" class="icon-login dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false" alt="Menu">
      <ul class="dropdown-menu dropdown-menu-end">
        <li><span class="dropdown-item-text fw-bold"><?= htmlspecialchars($_SESSION['username']) ?></span></li>
        <li><hr class="dropdown-divider"></li>
        <li><a class="dropdown-item" href="logout.php">Déconnexion</a></li>
      </ul>
    </div>
  </div>
</header>

<!-- CONTENU ADMIN -->
<div class="container my-5">
  <h2 class="mb-4">Gestion des articles</h2>

  <button class="btn btn-danger mb-3" data-bs-toggle="modal" data-bs-target="#articleModal">
    ➕ Ajouter un article
  </button>

  <input type="text" id="searchInput" class="form-control mb-3" placeholder="Rechercher un article">
  <ul class="list-group" id="articlesList"></ul>
</div>

<!-- MODALE AJOUT / MODIFICATION -->
<div class="modal fade" id="articleModal">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Article</h5>
        <button class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <form id="articleForm">
          <input type="hidden" id="articleId">
          <input       class="form-control mb-2" id="Nom"         placeholder="Nom" required>
          <select      class="form-select  mb-2" id="Type">
            <option>Accessoire</option>
            <option>Haut</option>
            <option>Bas</option>
            <option>Chaussure</option>
          </select>
          <input       class="form-control mb-2" id="couleur"     placeholder="Couleur (ex: Rouge,Noir)">
          <input type="number" class="form-control mb-2" id="Prix" placeholder="Prix">
          <input type="file"   class="form-control mb-2" id="Image">
          <textarea    class="form-control mb-2" id="Description"  placeholder="Description"></textarea>
          <input       class="form-control mb-2" id="Taille"       placeholder="Taille">
          <select      class="form-select  mb-2" id="Genre">
            <option>Masculin</option>
            <option>Féminin</option>
            <option>Mixte</option>
          </select>
        </form>
      </div>
      <div class="modal-footer">
        <button class="btn btn-secondary" data-bs-dismiss="modal">Annuler</button>
        <button class="btn btn-danger" id="saveBtn">Enregistrer</button>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
const api = 'http://localhost:3000/api/articles';
let articles = [];
let editId   = null;

/* Charger et afficher tous les articles */
async function loadArticles() {
  const res = await fetch(api);
  articles  = await res.json();
  renderList();
}

/* Filtrer et injecter la liste */
function renderList(filter = '') {
  const list = document.getElementById('articlesList');
  list.innerHTML = '';
  articles
    .filter(a => a.Nom.toLowerCase().includes(filter))
    .forEach(a => {
      list.innerHTML += `
        <li class="list-group-item d-flex justify-content-between">
          ${a.Nom}
          <div>
            <button class="btn btn-sm btn-warning me-2" onclick="edit(${a.Id})">Modifier</button>
            <button class="btn btn-sm btn-danger"       onclick="del(${a.Id})">Supprimer</button>
          </div>
        </li>`;
    });
}

/* Filtrer via la barre de recherche */
document.getElementById('searchInput').addEventListener('input', e => {
  renderList(e.target.value.toLowerCase());
});

/* Enregistrer (création ou modification) */
document.getElementById('saveBtn').onclick = async () => {
  const fd = new FormData();
  ['Nom', 'Type', 'couleur', 'Prix', 'Description', 'Taille', 'Genre'].forEach(id =>
    fd.append(id, document.getElementById(id).value)
  );
  const img = document.getElementById('Image').files[0];
  if (img) fd.append('Image', img);

  const url    = editId ? `${api}/${editId}` : api;
  const method = editId ? 'PUT' : 'POST';
  await fetch(url, { method, body: fd });
  location.reload();
};

/* Supprimer un article */
async function del(id) {
  if (confirm('Supprimer ?')) {
    await fetch(`${api}/${id}`, { method: 'DELETE' });
    loadArticles();
  }
}

/* Pré-remplir la modale pour modification */
function edit(id) {
  const a = articles.find(x => x.Id === id);
  editId  = id;
  ['Nom', 'Type', 'couleur', 'Prix', 'Description', 'Taille', 'Genre'].forEach(k =>
    document.getElementById(k).value = a[k]
  );
  new bootstrap.Modal(document.getElementById('articleModal')).show();
}

loadArticles();
</script>
</body>
</html>
