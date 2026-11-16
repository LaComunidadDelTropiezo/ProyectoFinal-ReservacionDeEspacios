const express = require('express');
const router = express.Router();
const { verifyToken, isAdmin } = require("../middleware/middleware.js");
const { 
    getEspacios,
    getEspacioByNombre,
    getEspacioById,
    getEspacioByCodigo,
    getEspacioByType,
    postEspacio,
    updateEspacio,
    deleteEspacio
 } = require("../controllers/Espacio.Controller");

router.get("/getEspacios", getEspacios);
router.get("/getEspacioById/:id", getEspacioById);
router.get("/getEspacioByCodigo/:codigo", getEspacioByCodigo);
router.get("/getEspacioByName/:nombre", getEspacioByNombre);
router.get("/getEspaciosByTipo/:tipo", getEspacioByType);
router.post('/guardarEspacio', verifyToken, isAdmin, postEspacio);
router.put('/actualizarEspacio/:id', verifyToken, isAdmin, updateEspacio);
router.delete('/borrarEspacio/:id', verifyToken, isAdmin, deleteEspacio);

module.exports = router;