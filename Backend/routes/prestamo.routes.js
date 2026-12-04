const express = require('express');
const router = express.Router();
const { 
    getPrestamoById,
    getPrestamoByCodigo,
    getPrestamoByUser,
    getPrestamos,
    postPrestamo,
    updatePrestamo,
    archivarPrestamo,
    deletePrestamo
 } = require("../controllers/Prestamo.Controller.js");
const { verifyToken, isAdmin } = require("../middleware/middleware.js");

router.get('/obtenerPrestamos', verifyToken, isAdmin, getPrestamos);
router.get("/obtenerPrestamoId/:id", verifyToken, isAdmin, getPrestamoById);
router.get("/obtenerPrestamoCodigo/:codigo", verifyToken, isAdmin, getPrestamoByCodigo);
router.get('/obtenerPrestamoUsuario',verifyToken, getPrestamoByUser);
router.post('/guardarPrestamo', verifyToken, postPrestamo);
router.put('/actualizarPrestamo/:id', verifyToken, updatePrestamo);
router.put('/archivarPrestamo/:id', verifyToken, isAdmin, archivarPrestamo);
router.delete('/borrarPrestamo/:id', verifyToken, isAdmin, deletePrestamo);

module.exports = router;