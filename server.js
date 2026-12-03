const express = require('express');
const path = require('path');
require('dotenv').config();
const db = require('./db');

const app = express();
const PORT = process.env.PORT || 3000;

// Middlewares para entender JSON y formularios, y servir la carpeta public
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(express.static(path.join(__dirname, 'public')));

// Ruta de prueba para comprobar la conexión con MySQL y ver las 6 pistas
app.get('/api/pistes', async (req, res) => {
    try {
        const [rows] = await db.query('SELECT * FROM Pistes');
        res.json(rows);
    } catch (error) {
        console.error('Error al consultar las pistas:', error);
        res.status(500).json({ error: 'Error al conectar con la base de datos' });
    }
});

// Arrancar el servidor
app.listen(PORT, () => {
    console.log(`Servidor FutBarrio funcionando en http://localhost:${PORT}`);
});