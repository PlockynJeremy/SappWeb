<?php
require_once 'Bdd/db.php';
session_start();

header('Content-Type: application/json');

/* Vérification connexion */
if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'error' => 'Non connecté']);
    exit;
}

/* Les admins ne peuvent pas utiliser le panier */
if ($_SESSION['role'] === 'admin') {
    echo json_encode(['success' => false, 'error' => 'Admin ne peut pas utiliser le panier']);
    exit;
}

$user_id = $_SESSION['user_id'];
$action  = $_POST['action'] ?? $_GET['action'] ?? '';

switch ($action) {

    /* Ajouter un article */
    case 'ajouter':
        $article_id = intval($_POST['article_id'] ?? 0);
        if ($article_id <= 0) {
            echo json_encode(['success' => false, 'error' => 'Article invalide']); exit;
        }

        /* Vérifier que l'article existe */
        $check = $db->prepare('SELECT Id FROM articles WHERE Id = ?');
        $check->execute([$article_id]);
        if (!$check->fetch()) {
            echo json_encode(['success' => false, 'error' => 'Article introuvable']); exit;
        }

        /* Incrémenter la quantité si déjà présent, sinon insérer */
        $exists = $db->prepare('SELECT Id, quantite FROM panier WHERE user_id = ? AND article_id = ?');
        $exists->execute([$user_id, $article_id]);
        $row = $exists->fetch(PDO::FETCH_ASSOC);

        if ($row) {
            $upd = $db->prepare('UPDATE panier SET quantite = quantite + 1 WHERE Id = ?');
            $upd->execute([$row['Id']]);
        } else {
            $ins = $db->prepare('INSERT INTO panier (user_id, article_id, quantite) VALUES (?, ?, 1)');
            $ins->execute([$user_id, $article_id]);
        }

        /* Enregistrer la vente dans les stats */
        $vente = $db->prepare('INSERT INTO stats_ventes (article_id) VALUES (?)');
        $vente->execute([$article_id]);

        echo json_encode(['success' => true]);
        break;

    /* Supprimer un article */
    case 'supprimer':
        $article_id = intval($_POST['article_id'] ?? 0);
        $stmt = $db->prepare('DELETE FROM panier WHERE user_id = ? AND article_id = ?');
        $stmt->execute([$user_id, $article_id]);
        echo json_encode(['success' => true]);
        break;

    /* Modifier la quantité (supprime si quantité <= 0) */
    case 'quantite':
        $article_id = intval($_POST['article_id'] ?? 0);
        $quantite   = intval($_POST['quantite']   ?? 1);
        if ($quantite <= 0) {
            $stmt = $db->prepare('DELETE FROM panier WHERE user_id = ? AND article_id = ?');
            $stmt->execute([$user_id, $article_id]);
        } else {
            $stmt = $db->prepare('UPDATE panier SET quantite = ? WHERE user_id = ? AND article_id = ?');
            $stmt->execute([$quantite, $user_id, $article_id]);
        }
        echo json_encode(['success' => true]);
        break;

    /* Vider le panier */
    case 'vider':
        $stmt = $db->prepare('DELETE FROM panier WHERE user_id = ?');
        $stmt->execute([$user_id]);
        echo json_encode(['success' => true]);
        break;

    /* Lister le contenu du panier */
    case 'lister':
        $stmt = $db->prepare('
            SELECT p.article_id, p.quantite, a.Nom, a.Prix, a.Image
            FROM panier p
            JOIN articles a ON a.Id = p.article_id
            WHERE p.user_id = ?
            ORDER BY p.date_ajout DESC
        ');
        $stmt->execute([$user_id]);
        $items = $stmt->fetchAll(PDO::FETCH_ASSOC);

        $total_articles = array_sum(array_column($items, 'quantite'));
        $total_prix     = array_sum(array_map(fn($i) => $i['Prix'] * $i['quantite'], $items));

        echo json_encode([
            'success'        => true,
            'items'          => $items,
            'total_articles' => $total_articles,
            'total_prix'     => number_format($total_prix, 2, ',', ' ')
        ]);
        break;

    default:
        echo json_encode(['success' => false, 'error' => 'Action inconnue']);
}
