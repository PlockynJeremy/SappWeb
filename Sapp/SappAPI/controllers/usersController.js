const db = require("../Db/Connection");

const login = (req, res) => {
    const { username, password } = req.body;
    if (!username || !password)
        return res.status(400).json({ success: false, message: "Champs manquants" });

    db.query("SELECT * FROM users WHERE username = ? AND password = ?", [username, password], (err, results) => {
        if (err) return res.status(500).json({ success: false, message: err.message });
        if (results.length === 0)
            return res.status(401).json({ success: false, message: "Identifiants incorrects" });

        const user = results[0];
        res.json({
            success: true,
            message: "Connexion réussie",
            token: "sapp-token-" + user.Id,
            user: { id: user.Id, username: user.username, role: user.role }
        });
    });
};

const getAllUsers = (req, res) => {
    db.query("SELECT Id, username, role FROM users ORDER BY Id DESC", (err, results) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json(results);
    });
};

const addUser = (req, res) => {
    const { username, password, role } = req.body;
    if (!username || !password)
        return res.status(400).json({ error: "username et password obligatoires" });
    db.query("INSERT INTO users (username, password, role) VALUES (?, ?, ?)",
        [username, password, role || "client"], (err, result) => {
            if (err) return res.status(500).json({ error: err.message });
            res.json({ message: "Utilisateur créé !", id: result.insertId });
        });
};

const deleteUser = (req, res) => {
    db.query("DELETE FROM users WHERE Id = ?", [req.params.id], (err) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json({ message: "Utilisateur supprimé !" });
    });
};

module.exports = { login, getAllUsers, addUser, deleteUser };
