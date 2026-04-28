<?php
session_start();
require_once 'Bdd/db.php';

$msg_login    = '';
$msg_register = '';

/* Connexion */
if (isset($_POST['login'])) {
    $sql = $db->prepare('SELECT * FROM users WHERE username = ? AND password = ?');
    $sql->execute([$_POST['username_login'], $_POST['password_login']]);
    if ($user = $sql->fetch()) {
        $_SESSION['user_id']  = $user['Id'];
        $_SESSION['username'] = $user['username'];
        $_SESSION['role']     = $user['role'];
        header('Location: Index.php');
        exit;
    }
    $msg_login = 'Identifiants incorrects';
}

/* Création de compte */
if (isset($_POST['register'])) {
    $stmt = $db->prepare("INSERT INTO users (username, password, role) VALUES (?, ?, 'user')");
    if ($stmt->execute([$_POST['username_register'], $_POST['password_register']])) {
        $msg_register = 'Compte créé avec succès ! Vous pouvez maintenant vous connecter.';
    } else {
        $msg_register = 'Erreur lors de la création du compte.';
    }
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Connexion — Sapp</title>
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
</header>

<div class="container-fluid vh-100 d-flex align-items-center justify-content-center">
  <div class="row w-75 shadow-lg bg-white rounded">

    <!-- Création de compte -->
    <div class="col-12 col-md-6 p-5 border-end">
      <h3 class="mb-4">Créer un compte</h3>
      <?php if ($msg_register): ?>
        <div class="alert alert-info"><?= $msg_register ?></div>
      <?php endif; ?>
      <form method="POST">
        <input type="text"     name="username_register" class="form-control mb-3" placeholder="Username"     required>
        <input type="password" name="password_register" class="form-control mb-3" placeholder="Mot de passe" required>
        <button type="submit" name="register" class="btn btn-success w-100">Créer un compte</button>
      </form>
    </div>

    <!-- Connexion -->
    <div class="col-12 col-md-6 p-5">
      <h3 class="mb-4">Connexion</h3>
      <?php if ($msg_login): ?>
        <div class="alert alert-danger"><?= $msg_login ?></div>
      <?php endif; ?>
      <form method="POST">
        <input type="text"     name="username_login" class="form-control mb-3" placeholder="Username"     required>
        <input type="password" name="password_login" class="form-control mb-3" placeholder="Mot de passe" required>
        <button type="submit" name="login" class="btn btn-danger w-100">Connexion</button>
      </form>
    </div>

  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
