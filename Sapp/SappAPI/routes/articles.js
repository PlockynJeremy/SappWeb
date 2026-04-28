const express = require("express");
const router = express.Router();
const articlesController = require("../controllers/articlesController");

// --- ROUTES STATS (doivent être AVANT /:id) ---
router.get("/top-vues", articlesController.topVues);
router.get("/top-ventes", articlesController.topVentes);

// --- ROUTES CRUD ---
router.get("/", articlesController.getAllArticles);
router.post("/", articlesController.addArticle);
router.put("/:id", articlesController.updateArticle);
router.delete("/:id", articlesController.deleteArticle);

module.exports = router;