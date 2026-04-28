const express = require("express");
const cors    = require("cors");
require("dotenv").config();

const app = express();

// --- MIDDLEWARES ---
app.use(cors({ origin: "*", methods: ["GET","POST","PUT","DELETE"], allowedHeaders: ["Content-Type"] }));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// --- ROUTES ---
const articlesRoutes = require("./routes/articles");
app.use("/api/articles", articlesRoutes);

const authRoutes = require("./routes/auth");
app.use("/api/login", authRoutes);

// ✅ Nouvelle route users
const usersRoutes = require("./routes/users");
app.use("/api/users", usersRoutes);

// --- LANCEMENT DU SERVEUR ---
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`API démarrée sur http://localhost:${PORT}`));
