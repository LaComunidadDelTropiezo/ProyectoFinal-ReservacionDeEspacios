const connection = require("../db/conexion.js");

const trancisiones = {
  Finalizado: ["En proceso"],
  Cancelado: ["Pendiente", "Cancelado", "En Atención"]
};

async function findPrestamoById(idPrestamo){
    try{
        const [rows] = await connection.query(
        "SELECT * FROM prestamo WHERE idPrestamo = ?",
        [idPrestamo]
        );
        return rows[0];
    }catch (error) {
        console.error("Error al conectarse con al base de datos", error);
        return null;
    }
};

async function findPrestamoByHourAndDate(fechaInicio, fechaFin, horarioInicio, horarioFin){
    try {
        const [rows] = await connection.query(
            "SELECT * FROM prestamo WHERE fechaInicio >= ? AND fechaFin <= ? AND horarioInicio >= ? AND horarioFin <= ?",
            [fechaInicio, fechaFin, horarioInicio, horarioFin]
        )
        return rows[0];
    } catch (error) {
        console.error("Error al conectarse con al base de datos", error);
        return null;
    }
}

async function findPrestamoByCodigo(codigo){
    try{
        const [rows] = await connection.query(
        "SELECT * FROM prestamo WHERE codigo = ?",
        [codigo]
        );
        return rows[0];
    }catch (error) {
        console.error("Error al conectarse con al base de datos", error);
        return null;
    }
};

async function findPrestamoByIdUser(id){
    try{
        const [rows] = await connection.query(
            "SELECT * FROM prestamo WHERE Usuarios_idUsuarios = ?",
            [id]
        );
        return rows;
    }catch (error) {
        console.error("Error al conectarse con al base de datos", error);
        return null;
    }
};

async function updateEstado(id, estado){

    const estadoPermitido = trancisiones[estado];
    if (!estadoPermitido) throw new Error(`Estado no valido: ${estado}`);

    const [result] = await connection.query(
        "UPDATE prestamo SET estado = ? WHERE idPrestamo = ? AND estado IN (?)",
        [estado, id, estadoPermitido]
    )

    return result.affectedRows > 0;
}

async function getAllPrestamos() {
    try {
        const [rows] = await connection.query("SELECT * FROM prestamo");
        return rows;
    } catch (error) {
        console.error("Error al conectarse con al base de datos", error);
        return null;
    }
}

async function insertPrestamo(codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, Espacio_idEspacio, Usuarios_idUsuarios, cantidad_personas) {
    const [result] = await connection.query(
        'INSERT INTO prestamo (codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, Espacio_idEspacio, Usuarios_idUsuarios, cantidad_personas) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)',
        [codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, Espacio_idEspacio, Usuarios_idUsuarios, cantidad_personas]
    );
    console.log(result);
    return result.insertId;
}

async function updatePrestamo(codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, Espacio_idEspacio, Usuarios_idUsuarios, cantidad_personas, idPrestamo) {
    const [result] = await connection.query(
        'UPDATE prestamo SET codigo = ?, estado = ?, fechaInicio = ?, fechaFin = ?, horarioInicio = ?, horarioFin = ?, Espacio_idEspacio = ?, Usuarios_idUsuarios = ?, cantidad_personas = ? WHERE idPrestamo = ?',
        [codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, Espacio_idEspacio, Usuarios_idUsuarios, cantidad_personas, idPrestamo]
    );
    return result.affectedRows;
}

async function deletePrestamo(idPrestamo) {
    const [result] = await connection.query('DELETE FROM prestamo WHERE idPrestamo = ?', [idPrestamo]);
    return result.affectedRows;
}

module.exports = {
    findPrestamoById,
    findPrestamoByCodigo,
    findPrestamoByIdUser,
    findPrestamoByHourAndDate,
    getAllPrestamos,
    insertPrestamo,
    updatePrestamo,
    updateEstado,
    deletePrestamo
}