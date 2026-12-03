
const HistorialModel = require("../models/HistorialModel.js");

const getHistorial = async (req, res) => {
    try {
            const historial = await HistorialModel.getAllHistorial();
            res.json(historial);
        } catch (error) {
            console.error('Error al obtener historial:', error);
            res.status(500).json({ mensaje: 'Error al obtener historial' });
        }
}

const getHistorialById = async(req, res) => {
    try { 
        const { id } = req.params; 
        const historial = await HistorialModel.findHistorialById(id); 
     
        if (!historial) 
          return res.status(404).json({ mensaje: 'historial no encontrado' }); 
     
        res.json(historial); 
    } catch (error) { 
        console.error('Error al obtener historial:', error); 
        res.status(500).json({ mensaje: 'Error al obtener historial' }); 
    } 
}

module.exports = {
    getHistorial,
    getHistorialById,
}