const express = require("express");
const router = express.Router();
const usersController = require("../controllers/usersController");

router.post("/login", usersController.login);
router.get("/", usersController.getAllUsers);
router.post("/", usersController.addUser);
router.delete("/:id", usersController.deleteUser);

module.exports = router;
