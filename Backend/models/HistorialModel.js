const connection = require("../db/conexion.js");

async function findHistorialById(idHistorial){
    try{
        const [rows] = await connection.query(
        "SELECT * FROM historial WHERE idHistorial = ?",
        [idHistorial]
        );
        return rows[0];
    }catch (error) {
        console.error("Error al conectarse con al base de datos", error);
        return null;
    }
};

async function postHistorial(idPrestamo) {
    try{
        const [result] = await connection.query(
        "INSERT INTO historial (prestamo_idPrestamo, archivado_en) VALUES (?, CURDATE())",
        [idPrestamo]
        );
        return result.insertId;
    }catch (error) {
        console.error("Error al conectarse con al base de datos", error);
        return null;
    }
}

async function getAllHistorial() {
    try {
        const [rows] = await connection.query(`
            SELECT p.*, h.idHistorial, h.archivado_en
            FROM historial h
            INNER JOIN prestamo p
            ON h.prestamo_idPrestamo = p.idPrestamo
        `);

        return rows;
    } catch (error) {
        console.error("Error al obtener historial:", error);
        return null;
    }
}

async function findHistorialByPrestamo(idPrestamo) {
    try{
        const [rows] = await connection.query(
        "SELECT * FROM historial WHERE prestamo_idPrestamo = ?",
        [idPrestamo]
        );
        return rows;
    }catch (error) {
        console.error("Error al conectarse con al base de datos", error);
        return null;
    }
}

module.exports = {
    findHistorialById,
    postHistorial,
    getAllHistorial,
    findHistorialByPrestamo
}