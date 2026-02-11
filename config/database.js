// ==========================================
// DATABASE CONNECTION CONFIGURATION
// ==========================================

const mysql = require('mysql2/promise');
require('dotenv').config();

// Parse connection string jika ada, atau gunakan individual configs
let pool;

if (process.env.DB_CONNECTION_STRING) {
  // Menggunakan connection string format: mysql://user:password@host:port/database
  pool = mysql.createPool(process.env.DB_CONNECTION_STRING);
} else {
  // Menggunakan individual variables
  pool = mysql.createPool({
    host: process.env.DB_HOST || 'localhost',
    port: process.env.DB_PORT || 3306,
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME || 'parkir_db',
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0,
  });
}

// Test database connection
pool.getConnection()
  .then(connection => {
    console.log('✅ Database connected successfully');
    connection.release();
  })
  .catch(err => {
    console.error('❌ Database connection failed:', err.message);
  });

module.exports = pool;
