const { Pool } = require("pg");

const pool = new Pool({
  connectionString: process.env.DATABASE_URL || "postgres://rabota:rabota@localhost:5432/rabota",
});

module.exports = pool;
