// authController.js
const db = require("../Db/Connection");

/**
 * POST /api/login
 * Body attendu : { username, password }
 *
 * La BDD Sapp stocke les mots de passe en clair,
 * donc on compare directement sans bcrypt.
 *
 * Réponse succès  : { success: true,  user: { Id, username, role } }
 * Réponse échec   : { success: false, message: "Identifiants incorrects" }
 */
const login = (req, res) => {

    const { username, password } = req.body;

    // Vérification que les champs sont présents
    if (!username || !password) {
        return res.status(400).json({
            success: false,
            message: "Username et password requis"
        });
    }

    // Recherche de l'utilisateur en base
    const sql = "SELECT Id, username, role FROM users WHERE username = ? AND password = ?";

    db.query(sql, [username, password], (err, results) => {

        if (err) {
            return res.status(500).json({
                success: false,
                message: "Erreur serveur",
                error: err.message
            });
        }

        if (results.length === 0) {
            return res.status(401).json({
                success: false,
                message: "Identifiants incorrects"
            });
        }

        // Utilisateur trouvé
        const user = results[0];

        return res.status(200).json({
            success: true,
            user: {
                Id:       user.Id,
                username: user.username,
                role:     user.role
            }
        });
    });
};

module.exports = { login };
