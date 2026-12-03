const express = require('express');
const router = express.Router();
const{
    getHistorial,
    getHistorialById
} = require("../Controllers/Historial.Controller.js");

const { verifyToken, isAdmin } = require("../middleware/middleware.js");

router.get("/obtenerHistorial", verifyToken, isAdmin, getHistorial);
router.get("/obtenerHistorialId/:id", verifyToken, isAdmin, getHistorialById);

module.exports = router;