const express = require('express');
const bodyParser = require('body-parser');
const mysql = require('mysql');
const app = express();
const port = 3000;

app.use(bodyParser.urlencoded({ extended: true }));

const db = mysql.createConnection({
    host: 'mysql',
    user: 'root',
    password: 'rootpassword',
    database: 'seminar_db'
});

db.connect((err) => {
    if (err) throw err;
    console.log('Connected to MySQL');
});

app.post('/add-attendance', (req, res) => {
    const { name, email, roll, college } = req.body;
    const sql = 'INSERT INTO seminar_attendance (name, email, roll, college) VALUES (?, ?, ?, ?)';
    db.query(sql, [name, email, roll, college], (err, result) => {
        if (err) throw err;
        res.send('Attendance recorded successfully!');
    });
});

app.listen(port, () => {
    console.log(`Server running on port ${port}`);
});

