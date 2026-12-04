//Rutas
const EspaciosModel = require("../models/EspacioModel.js");

// GET
const getEspacios = async (req, res) => {
    try {
        const espacios = await EspaciosModel.getAllEspacios();
        res.json(espacios);
    } catch (error) {
        console.error('Error al obtener espacios:', error);
        res.status(500).json({ mensaje: 'Error al obtener espacios' });
    }
}

const getEspacioById = async (req, res) => { 
  try { 
    const { id } = req.params; 
    const espacio = await EspaciosModel.findEspacioById(id); 
 
    if (!espacio) 
      return res.status(404).json({ mensaje: 'Espacio no encontrado' }); 
 
    res.json(espacio); 
  } catch (error) { 
    console.error('Error al obtener espacio:', error); 
    res.status(500).json({ mensaje: 'Error al obtener espacio' }); 
  } 
};

const getEspacioByCodigo = async (req, res) => { 
  try { 
    const { codigo } = req.params; 
    const espacio = await EspaciosModel.findEspacioByCodigo(codigo); 
 
    if (!espacio) 
      return res.status(404).json({ mensaje: 'Espacio no encontrado' }); 
 
    res.json(espacio); 
  } catch (error) { 
    console.error('Error al obtener espacio:', error); 
    res.status(500).json({ mensaje: 'Error al obtener espacio' }); 
  } 
};

const getEspacioByNombre = async (req, res) => { 
  try { 
    const { nombre } = req.params; 
    const espacio = await EspaciosModel.findEspacioByName(nombre); 
 
    if (!espacio) 
      return res.status(404).json({ mensaje: 'Espacio no encontrado' }); 
 
    res.json(espacio); 
  } catch (error) { 
    console.error('Error al obtener espacio:', error); 
    res.status(500).json({ mensaje: 'Error al obtener espacio' }); 
  } 
};

const getEspacioByType = async (req, res) => { 
  try { 
    const { tipo } = req.params; 
    const espacio = await EspaciosModel.findEspacioByType(tipo); 
 
    if (!espacio) 
      return res.status(404).json({ mensaje: 'Espacio no encontrado' }); 
 
    res.json(espacio); 
  } catch (error) { 
    console.error('Error al obtener espacio:', error); 
    res.status(500).json({ mensaje: 'Error al obtener espacio' }); 
  } 
};

const postEspacio = async (req, res) => { 
  try {
    const { codigo, nombre, tipo, capacidad } = req.body; 

    if (!codigo || !nombre || !tipo || !capacidad ){
      console.log(codigo, nombre, tipo, capacidad);
      return res.status(400).json({ mensaje: 'Faltan datos obligatorios' });
    }
 
    console.log("1"); 
    const id_insertado = await EspaciosModel.createEspacio(codigo, nombre, tipo, capacidad); 
    res.status(201).json({ mensaje: 'Espacio agregado', id_insertado }); 
    
    console.log("2");
  } catch (error) { 
    console.error('Error al agregar espacio:', error); 
    res.status(500).json({ mensaje: 'Error al agregar espacio' }); 
  } 
}; 

const updateEspacio = async (req, res) => {
  console.log("** ENTRAR UPDATE **");
  try { 
    const { id } = req.params; 
    const { codigo, nombre, tipo, capacidad } = req.body; 
 
    const filas = await EspaciosModel.updateEspacio(codigo, nombre, tipo, capacidad, id); 
    if (filas === 0) {
      console.log('Espacio no encontrado');
      return res.status(404).json({ mensaje: 'Espacio no encontrado' });
    }
 
    res.json({ mensaje: 'Espacio actualizado correctamente' }); 
    console.log('Espacio actualizado correctamente');
  } catch (error) { 
    console.error('Error al actualizar espacio:', error); 
    res.status(500).json({ mensaje: 'Error al actualizar espacio' }); 
  } 
}; 

const deleteEspacio = async (req, res) => { 
  try { 
    const { id } = req.params; 
    const filas = await EspaciosModel.deleteEspacioId(id); 
 
    if (filas === 0) 
      return res.status(404).json({ mensaje: 'Espacio no encontrado' }); 
 
    res.json({ mensaje: 'Espacio eliminado correctamente' }); 
  } catch (error) { 
    console.error('Error al eliminar espacio:', error); 
    res.status(500).json({ mensaje: 'Error al eliminar espacio' }); 
  } 
};

/*
const getPrecioTotal = async (req, res) => { 
  try {
    const { contenido } = req.body; 
    console.log(contenido);
    const espacios = await EspaciosModel.get();
    if (!espacios) 
        return res.status(404).json({ mensaje: 'Error al obtener espacios' }); 

    let espacio;
    let precioTotal = 0;
    for(const elementoId of contenido){
      espacio = espacios.find(p => p.id === Number(elementoId));
      if (!espacio) 
        return res.status(404).json({ mensaje: 'Espacio no encontrado' }); 
      precioTotal += Number(espacio.precio);
    }
    precioTotal += Number(espacios.find(p => p.id === 1).precio);
    precioTotal += Number(espacios.find(p => p.id === 2).precio);
    console.log(precioTotal);
    
    res.json(precioTotal); 
  } catch (error) { 
    console.error('Error al obtener espacio:', error); 
    res.status(500).json({ mensaje: 'Error al obtener espacio' }); 
  } 
};
*/

module.exports = {
    getEspacios,
    getEspacioByNombre,
    getEspacioById,
    getEspacioByCodigo,
    getEspacioByType,
    postEspacio,
    updateEspacio,
    deleteEspacio
}