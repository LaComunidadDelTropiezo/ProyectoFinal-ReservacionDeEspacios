require('dotenv').config({ override: true });
const express = require('express');
const cors = require('cors');
//const routes = require('./routes/rutas.js');
const authRoutes = require('./routes/auth.routas.js');
const espacioRoutes = require('./routes/espacio.routes.js');
const prestamoRoutes = require('./routes/prestamo.routes.js');
const historialRoutes = require('./routes/historial.routes.js');
const pool = require('./db/conexion');
const path = require('path');
const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());
app.use('/images', express.static(path.join(__dirname, 'images')));

app.get('/', (req, res) => {
    res.send('API Prestamos de espacios funcionando correctamente!');
});

// Rutas principales
app.use('/api/usuarios', authRoutes);
app.use('/api/espacios', espacioRoutes);
app.use('/api/prestamos', prestamoRoutes);
app.use('/api/historial', historialRoutes);
//app.use('/api/', routes);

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
    await testConnection(); // <--------------------- se ejecuta al arrancar el servidor
});