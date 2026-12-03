const mysql = require('mysql2/promise');
require('dotenv').config();

// Creamos un pool de conexiones para gestionar las consultas a MySQL de forma eficiente
const pool = mysql.createPool({
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASS || '',
    database: process.env.DB_NAME || 'futbarrio',
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0
});

module.exports = pool;