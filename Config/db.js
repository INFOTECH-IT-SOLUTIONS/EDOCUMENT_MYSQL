const mysql = require('mysql2');
const dotenv = require('dotenv');

dotenv.config();

const db = mysql.createPool({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
}).promise();

const executeQuery = async (queryString, params = []) => {
  try {
    console.log(queryString, params);
    const [results] = await db.execute(queryString, params);
    // console.log("results", results);
    return results;
  } catch (err) {
    console.error("Error executing query:", err);
    throw err;
  }
};

module.exports = { db, executeQuery };