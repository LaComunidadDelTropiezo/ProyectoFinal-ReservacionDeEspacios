require('dotenv').config({ override: true });
const express = require('express');
const cors = require('cors');

const pool = require('./db/conexion');
const app = express();
const PORT = 3306;

app.use(cors());
app.use(express.json());

app.get('/', (req, res) => {
    res.send('API Prestamos de espacios funcionando correctamente! Fernando');
});

async function testConnection() {
    try {
        const [rows] = await pool.query('SELECT 1 + 1 AS result'); //Le pide a MySQL que sume 1 + 1, y le ponga el alias result al valor
        console.log(' Conexión a la base de datos establecida. Resultado:', rows[0].result);
    } catch (error) {
        console.error("Ocurrio un error en la conexion: ", error);
    }
}

app.listen(PORT, async () => {
    console.log(`Servidor escuchando en http://localhost:${PORT}`);
    console.log("Fernando");
    await testConnection(); // <--------------------- se ejecuta al arrancar el servidor
});