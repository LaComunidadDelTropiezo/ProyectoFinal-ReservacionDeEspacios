const connection = require("../db/conexion.js");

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
            "SELECT * FROM prestamo WHERE usuarios_idUsuarios = ?",
            [id]
        );
        return rows;
    }catch (error) {
        console.error("Error al conectarse con al base de datos", error);
        return null;
    }
};

async function getAllPrestamos() {
    try {
        const [rows] = await connection.query("SELECT * FROM prestamo");
        return rows;
    } catch (error) {
        console.error("Error al conectarse con al base de datos", error);
        return null;
    }
}

async function insertPrestamo(codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, espacio_idEspacio, usuarios_idUsuarios) {
    const [result] = await connection.query(
        'INSERT INTO prestamo (codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, espacio_idEspacio, usuarios_idUsuarios) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
        [codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, espacio_idEspacio, usuarios_idUsuarios]
    );
    console.log(result);
    return result.insertId;
}

async function updatePrestamo(codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, espacio_idEspacio, usuarios_idUsuarios, idPrestamo) {
    const [result] = await connection.query(
        'UPDATE prestamo SET codigo = ?, estado = ?, fechaInicio = ?, fechaFin = ?, horarioInicio = ?, horarioFin = ?, espacio_idEspacio = ?, usuarios_idUsuarios = ? WHERE idPrestamo = ?',
        [codigo, estado, fechaInicio, fechaFin, horarioInicio, horarioFin, espacio_idEspacio, usuarios_idUsuarios, idPrestamo]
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
    getAllPrestamos,
    insertPrestamo,
    updatePrestamo,
    deletePrestamo
}