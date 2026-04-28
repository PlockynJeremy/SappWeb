// ArticlesController.js
const db = require("../Db/Connection");
const multer = require("multer");
const path = require("path");
const fs = require("fs");

// --- CONFIGURATION MULTER ---
const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    // Chemin absolu vers Sapp/IMG/Articles
    const dir = path.join(__dirname, "../../IMG/Articles");
    if (!fs.existsSync(dir)) fs.mkdirSync(dir, { recursive: true });
    cb(null, dir);
  },
  filename: (req, file, cb) => {
    // Nom unique : timestamp + nom original
    const uniqueName = Date.now() + "-" + file.originalname;
    cb(null, uniqueName);
  }
});

// Limiter le type de fichier
const fileFilter = (req, file, cb) => {
  const allowedTypes = /jpeg|jpg|png/;
  const ext = path.extname(file.originalname).toLowerCase();
  if (allowedTypes.test(ext)) cb(null, true);
  else cb(new Error("Seules les images .jpg, .jpeg, .png sont autorisées"));
};

// Multer pour POST/PUT
const upload = multer({ storage, fileFilter });

// -------------------- GET ALL ARTICLES --------------------
const getAllArticles = (req, res) => {
  const sql = "SELECT * FROM articles ORDER BY Id DESC";
  db.query(sql, (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
};

// -------------------- ADD ARTICLE --------------------
const addArticle = [
  upload.single("Image"), // nom du champ form-data = "Image"
  (req, res) => {
    const { Nom, Type, couleur, Prix, Description, Taille, Genre } = req.body;

    if (!req.file) return res.status(400).json({ error: "Image obligatoire" });

    const Image = req.file.filename;

    const sql = `
      INSERT INTO articles (Nom, Type, couleur, Prix, Image, Description, Taille, Genre)
      VALUES (?, ?, ?, ?, ?, ?, ?, ?)
    `;
    db.query(
      sql,
      [Nom, Type, couleur, Prix, Image, Description, Taille, Genre],
      (err, result) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json({ message: "Article ajouté !", id: result.insertId, Image });
      }
    );
  }
];

// -------------------- UPDATE ARTICLE --------------------
const updateArticle = [
  upload.single("Image"), // optionnel : peut remplacer l'image
  (req, res) => {
    const { id } = req.params;
    const { Nom, Type, couleur, Prix, Description, Taille, Genre } = req.body;

    let sql, params;

    if (req.file) {
      const Image = req.file.filename;
      sql = `
        UPDATE articles
        SET Nom=?, Type=?, couleur=?, Prix=?, Image=?, Description=?, Taille=?, Genre=?
        WHERE Id=?
      `;
      params = [Nom, Type, couleur, Prix, Image, Description, Taille, Genre, id];
    } else {
      sql = `
        UPDATE articles
        SET Nom=?, Type=?, couleur=?, Prix=?, Description=?, Taille=?, Genre=?
        WHERE Id=?
      `;
      params = [Nom, Type, couleur, Prix, Description, Taille, Genre, id];
    }

    db.query(sql, params, (err) => {
      if (err) return res.status(500).json({ error: err.message });
      res.json({ message: "Article mis à jour !" });
    });
  }
];

// -------------------- DELETE ARTICLE --------------------
const deleteArticle = (req, res) => {
  const { id } = req.params;

  // Supprimer le fichier image du dossier
  const selectSql = "SELECT Image FROM articles WHERE Id=?";
  db.query(selectSql, [id], (err, results) => {
    if (err) return res.status(500).json({ error: err.message });

    if (results.length > 0) {
      const imagePath = path.join(__dirname, "../../IMG/Articles", results[0].Image);
      if (fs.existsSync(imagePath)) fs.unlinkSync(imagePath);
    }

    const sql = "DELETE FROM articles WHERE Id=?";
    db.query(sql, [id], (err) => {
      if (err) return res.status(500).json({ error: err.message });
      res.json({ message: "Article supprimé !" });
    });
  });
};

// -------------------- TOP 10 VUES --------------------
const topVues = (req, res) => {
  const sql = `
    SELECT a.Id, a.Nom, a.Image, COUNT(v.Id) as nb_vues
    FROM stats_vues v
    JOIN articles a ON a.Id = v.article_id
    GROUP BY a.Id
    ORDER BY nb_vues DESC
    LIMIT 10
  `;
  db.query(sql, (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
};

// -------------------- TOP 10 VENTES --------------------
const topVentes = (req, res) => {
  const sql = `
    SELECT a.Id, a.Nom, a.Image, COUNT(v.Id) as nb_ventes
    FROM stats_ventes v
    JOIN articles a ON a.Id = v.article_id
    GROUP BY a.Id
    ORDER BY nb_ventes DESC
    LIMIT 10
  `;
  db.query(sql, (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
};

module.exports = {
  getAllArticles,
  addArticle,
  updateArticle,
  deleteArticle,
  topVues,
  topVentes
};
