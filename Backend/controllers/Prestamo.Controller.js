//Rutas
const PrestamosModel = require("../models/PrestamoModel.js");
const HistorialModel = require("../models/HistorialModel.js");

const Estados_Finales = ["Finalizado", "Cancelado"];

// GET
const getPrestamos = async (req, res) => {
    try {
        const prestamo = await PrestamosModel.getAllPrestamos();
        res.json(prestamo);
    } catch (error) {
        console.error('Error al obtener prestamos:', error);
        res.status(500).json({ mensaje: 'Error al obtener prestamos' });
    }
}

const getPrestamoById = async (req, res) => { 
  try { 
    const { id } = req.params; 
    const prestamo = await PrestamosModel.findPrestamoById(id); 
 
    if (!prestamo) 
      return res.status(404).json({ mensaje: 'Prestamo no encontrado' }); 
 
    res.json(prestamo); 
  } catch (error) { 
    console.error('Error al obtener prestamo:', error); 
    res.status(500).json({ mensaje: 'Error al obtener prestamo' }); 
  } 
};

const getPrestamoByCodigo = async (req, res) => { 
  try { 
    const { codigo } = req.params; 
    const prestamo = await PrestamosModel.findPrestamoByCodigo(codigo); 
 
    if (!prestamo) 
      return res.status(404).json({ mensaje: 'Prestamo no encontrado' }); 
 
    res.json(prestamo); 
  } catch (error) { 
    console.error('Error al obtener prestamo:', error); 
    res.status(500).json({ mensaje: 'Error al obtener prestamo' }); 
  } 
};

const getPrestamoByUser = async (req, res) => { 
  try { 
    const usuarios_idUsuarios = req.user.id;

    if (!usuarios_idUsuarios) {
      return res.status(400).json({ msg: "Usuario no encontrado" })
    }

    const prestamos = await PrestamosModel.findPrestamoByIdUser(usuarios_idUsuarios); 
 
    if (!prestamos) 
      return res.status(404).json({ mensaje: 'Prestamos no encontrados' }); 
 
    res.json(prestamos); 
  } catch (error) { 
    console.error('Error al obtener prestamos:', error); 
    res.status(500).json({ mensaje: 'Error al obtener prestamos' }); 
  } 
};

const postPrestamo = async (req, res) => { 
  try {
    const usuarios_idUsuarios = req.user.id;
    const { codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, espacio_idEspacio, cantidad_personas } = req.body; 
    console.log(codigo)

    if (!usuarios_idUsuarios || !codigo || !estado || !fechaInicio || !fechaFin || !horarioInicio || !horarioFin || !espacio_idEspacio || !cantidad_personas ){
      console.log(codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, espacio_idEspacio, usuarios_idUsuarios);
      return res.status(400).json({ mensaje: 'Faltan datos obligatorios' });
    }
    
    prestamoExistente = PrestamosModel.findPrestamoByHourAndDate(fechaInicio, fechaFin, horarioInicio, horarioFin);
    console.log(prestamoExistente);
    if(prestamoExistente.estado == "En proceso"){
      console.log(codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, espacio_idEspacio, usuarios_idUsuarios);
      return res.status(400).json({ mensaje: 'Este horario ya tiene un prestamo activo' });
    }

    console.log("1"); 
    const id_insertado = await PrestamosModel.insertPrestamo(codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, espacio_idEspacio, usuarios_idUsuarios, cantidad_personas); 
    res.status(201).json({ mensaje: 'Prestamo agregado', id_insertado }); 
    
    console.log("2");
  } catch (error) { 
    console.error('Error al agregar prestamo:', error); 
    res.status(500).json({ mensaje: 'Error al agregar prestamo' }); 
  } 
}; 

const archivarPrestamo = async (req, res) => {
  const {id} = req.params;
  const {estado} = req.body;
  try {

    if (!Estados_Finales.includes(estado)){
      return res.status(400).json({message: "Estado invalido!"})
    }

    const actualizado = await PrestamosModel.updateEstado(id, estado);
    if(!actualizado){
      return res.status(409).json({
        message: "El prestamo no existe o su estado actual no permite ese cambio!"
      });
    }
    const idHistorial = await HistorialModel.postHistorial(id);
    res.status(201).json({message: "Prestamo archivado con exito", idHistorial});
  } catch (error) {
    console.error('Error al completarElPrestamo:', error); 
    res.status(500).json({ message: 'Error al archivar el prestamo' });
  }
}

const updatePrestamo = async (req, res) => {
  console.log("** ENTRAR UPDATE **");
  try { 
    const { id } = req.params; 
    const usuarios_idUsuarios = req.user.id;
    const { codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, espacio_idEspacio, cantidad_personas } = req.body; 
 
    if (!usuarios_idUsuarios || !codigo || !estado || !fechaInicio || !fechaFin || !horarioInicio || !horarioFin || !espacio_idEspacio || !cantidad_personas ){
      console.log(codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, espacio_idEspacio, usuarios_idUsuarios);
      return res.status(400).json({ mensaje: 'Faltan datos obligatorios' });
    }
    
    const filas = await PrestamosModel.updatePrestamo(codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, espacio_idEspacio, usuarios_idUsuarios,cantidad_personas, id); 
    if (filas === 0) {
      console.log('Prestamo no encontrado');
      return res.status(404).json({ mensaje: 'Prestamo no encontrado' });
    }

    if(estado === 'cancelado' || estado === 'finalizado'){
      const historia = await HistorialModel.postHistorial(id); 
      if (historia === 0) {
        console.log('Historial no actualizado');
      } else {
        console.log('Agregado a historial: '+id);
      }
    }
 
    res.json({ mensaje: 'Prestamo actualizado correctamente' }); 
    console.log('Prestamo actualizado correctamente');
  } catch (error) { 
    console.error('Error al actualizar prestamo:', error); 
    res.status(500).json({ mensaje: 'Error al actualizar prestamo' }); 
  } 
}; 

const deletePrestamo = async (req, res) => { 
  try { 
    const { id } = req.params; 
    const filas = await PrestamosModel.deletePrestamo(id); 
 
    if (filas === 0) 
      return res.status(404).json({ mensaje: 'Prestamo no encontrado' }); 
 
    res.json({ mensaje: 'Prestamo eliminado correctamente' }); 
  } catch (error) { 
    console.error('Error al eliminar prestamo:', error); 
    res.status(500).json({ mensaje: 'Error al eliminar prestamo' }); 
  } 
}; 

module.exports = {
    getPrestamoById,
    getPrestamoByCodigo,
    getPrestamoByUser,
    getPrestamos,
    postPrestamo,
    updatePrestamo,
    archivarPrestamo,
    deletePrestamo
}