const connection = require("../db/conexion.js");

async function findEspacioById(idEspacio){
  const [rows] = await connection.query(
    "SELECT * FROM espacio WHERE idEspacio = ?",
    [idEspacio]
  );
  return rows[0];
};

async function findEspacioByCodigo(codigo){
  const [rows] = await connection.query(
    "SELECT * FROM espacio WHERE codigo = ?",
    [codigo]
  );
  return rows[0];
};

async function findEspacioByName(nombre){
  const [rows] = await connection.query(
    "SELECT * FROM espacio WHERE nombre = ?",
    [nombre]
  );
  return rows[0];
};

async function findEspacioByType(tipo){
  const [rows] = await connection.query(
    "SELECT * FROM espacio WHERE tipo = ?",
    [tipo]
  );
  return rows;
};

async function getAllEspacios() {
    try {
        const [rows] = await connection.query("SELECT * FROM espacio")
        return rows;
    } catch (error) {
        console.error("Error al conectarse con al base de datos", error);
        return null;
    }
}

async function createEspacio(codigo, nombre, tipo, capacidad){
  const [result] = await connection.query(
    "INSERT INTO espacio (codigo, nombre, tipo, capacidad) VALUES (?, ?, ?, ?)",
    [codigo, nombre, tipo, capacidad]
  );

  return result.insertId;
};

async function updateEspacio(codigo, nombre, tipo, capacidad, id){
  const [result] = await connection.query(
    "UPDATE espacio SET codigo = ?, nombre = ?, tipo = ?, capacidad = ? WHERE idEspacio = ?",
    [codigo, nombre, tipo, capacidad, id]
  );
  return result.affectedRows;
};

async function deleteEspacioId(id) {
  const [result] = await connection.query('DELETE FROM espacio WHERE idEspacio = ?', [id]);
  return result.affectedRows;
}

/*
async function deleteEspacioCodigo(codigo) {
  const [result] = await connection.query('DELETE FROM espacio WHERE codigo = ?', [codigo]);
  return result.affectedRows;
}
*/

module.exports = {
    getAllEspacios,
    findEspacioById,
    findEspacioByCodigo,
    findEspacioByName,
    findEspacioByType,
    createEspacio,
    updateEspacio,
    deleteEspacioId
}