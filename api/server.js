
// api/server.js
require('dotenv').config();
const express = require('express');
const cors = require('cors');
const { pool } = require('./db');

const app = express();
const PORT = process.env.PORT || 3000;

// Allow frontend to call the API
app.use(cors({ origin: [
  'http://localhost:5500',
  'http://127.0.0.1:5500',
  'http://localhost:3000',
  'http://127.0.0.1:3000'
] }));
app.use(express.json());

// Health check — verifies DB connectivity
app.get('/health', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT 1 AS ok');
    res.json({ status: 'up', db: rows?.[0]?.ok === 1 });
  } catch (err) {
    res.status(500).json({ status: 'down', error: err.message });
  }
});


// Products — reads from MySQL instead of data.json
app.get('/products', async (_req, res) => {
  try {
    const [rows] = await pool.query(`
      SELECT
        p.product_id,
        p.product_name,
        c.category_name,
        p.rate_percentage,
        p.fees
      FROM products p
      LEFT JOIN product_categories c ON c.category_id = p.category_id
      ORDER BY p.product_name;
    `);
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Rates — return from DB if present, otherwise empty list
app.get('/rates', async (_req, res) => {
  try {
    const [rows] = await pool.query(`SELECT * FROM rates ORDER BY product_id`);
    res.json(rows);
  } catch {
    res.json([]); // safe default if rates table not created yet
  }
});

app.listen(PORT, () => console.log(`FinSevDemo API listening on http://localhost:${PORT}`));
