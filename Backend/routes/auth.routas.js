const express = require('express');
const router = express.Router();
const { verifyToken, isAdmin } = require("../middleware/middleware.js");
const upload = require("../middleware/imagenMiddleware.js");
const { register, login, esAdmin, getUsuarioByID, esUsuario, datosUsuario, actualizarImagen } = require("../controllers/User.Controller.js");

router.post("/register", register);
router.post("/login", login);
router.get("/esAdmin", verifyToken, isAdmin, esAdmin);
router.get('/esUsuario', verifyToken, esUsuario);
router.get('/datosUsuario', verifyToken, datosUsuario);
router.get('/getUsuarioByID/:id', verifyToken, isAdmin, getUsuarioByID);
router.post('/guardarImagen', verifyToken, upload.single('imagen'), actualizarImagen);

module.exports = router;
