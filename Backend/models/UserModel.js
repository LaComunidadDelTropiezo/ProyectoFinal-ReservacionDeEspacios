const connection = require("../db/conexion.js");

async function findUserByEmail(email) {
  const [rows] = await connection.query(
    "SELECT * FROM usuarios WHERE email = ?",
    [email],
  );
  return rows[0];
}

async function findUserById(id) {
  const [rows] = await connection.query(
    "SELECT * FROM usuarios WHERE idUsuarios = ?",
    [id],
  );
  return rows[0];
}

async function findUserByFirstName(nombre) {
  const [rows] = await connection.query(
    "SELECT * FROM usuarios WHERE nombre = ?",
    [nombre],
  );
  return rows[0];
}

async function findUserByLastName(apellidos) {
  const [rows] = await connection.query(
    "SELECT * FROM usuarios WHERE apellidos = ?",
    [apellidos],
  );
  return rows[0];
}

async function findUserByFullName(nombre, apellidos) {
  const [rows] = await connection.query(
    "SELECT * FROM usuarios WHERE nombre = ? AND apellidos = ?",
    [nombre, apellidos],
  );

  return rows[0];
}

async function createUser(nombre, apellidos, email, password) {
  const [result] = await connection.query(
    "INSERT INTO usuarios (nombre, apellidos, email, password) VALUES (?, ?, ?, ?)",
    [nombre, apellidos, email, password],
  );

  return result.insertId;
}

/*
async function updateAttempts(id, intentos, bloqueo){
  const [result] = await connection.query(
    "UPDATE usuarios SET intentos_fallidos = ?, bloqueado_hasta = ? WHERE id = ?",
    [intentos, bloqueo, id]
  );
  return result;
};

async function saveResetToken(id, resetToken, expires){
  const [result] = await connection.query(
    "UPDATE usuarios SET reset_token = ?, reset_expires = ? WHERE id = ?",
    [resetToken, expires, id]
  );
  return result.affectedRows; // Retorna cuántas filas fueron modificadas
};
*/

async function updateImagen(imagen, id) {
  const [result] = await connection.query(
    "UPDATE usuarios SET imagenPerfil = ? WHERE idUsuarios = ?",
    [imagen, id],
  );
  return result.affectedRows;
}

module.exports = {
  findUserByEmail,
  findUserById,
  findUserByFirstName,
  findUserByLastName,
  findUserByFullName,
  createUser,
  updateImagen,
  //updateAttempts,
  //saveResetToken
};
