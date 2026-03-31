const express = require("express");
const mysql = require("mysql2");
const cors = require("cors");

const app = express();
const port = 3000;

app.use(cors());
app.use(express.json());

const db = mysql.createConnection({
  host: "localhost",
  user: "root",
  password: "*namcan12345az*",
  database: "game_acc_store",
});

db.connect((err) => {
  if (err) throw err;
  console.log("Da ket noi toi MariaDB!");
});

app.get("/api/accounts", (req, res) => {
  const gameFilter = req.query.game;
  let sql =
    'SELECT id, game_name, acc_type, price, description, status, image_url FROM accounts WHERE status = "available"';
  let params = [];

  if (gameFilter) {
    sql += " AND game_name = ?";
    params.push(gameFilter);
  }

  db.query(sql, params, (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
});

app.get("/", (req, res) => {
  res.send("Backend của Hệ thống Bán Acc Game đang hoạt động!");
});

app.listen(port, () => {
  console.log(`Backend dang chay tai: http://localhost:${port}`);
});
