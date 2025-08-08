// db.js
const mysql = require('mysql2');

// معلومات الاتصال بقاعدة البيانات
const connection = mysql.createConnection({
  host: 'localhost', // استبدل بـ IP أو اسم المضيف الخاص بقاعدة البيانات
  user: 'root',      // استبدل باسم المستخدم الخاص بك
  password: 'joker123', // استبدل بكلمة المرور الخاصة بك
  database: 'maarifdb' // اسم قاعدة البيانات
});

// الاتصال بقاعدة البيانات
connection.connect((err) => {
  if (err) {
    console.error('Error connecting to MySQL database:', err);
    return;
  }
  console.log('Connected to MySQL database!');
});

module.exports = connection;