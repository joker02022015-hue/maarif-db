// server.js

const express = require('express');
const path = require('path');
const mysql = require('mysql2');
const app = express();
const port = 3000;

// إعداد قاعدة البيانات
const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',
  password: 'joker123', // ⚠️ غيّر إلى كلمة سر قاعدة البيانات الخاصة بك
  database: 'maarifdb'
});

// التعامل مع أخطاء الاتصال
db.connect((err) => {
  if (err) {
    console.error('❌ فشل الاتصال بقاعدة البيانات:', err.message);
    console.error('💡 تأكد من:');
    console.error(' 1. تشغيل خدمة MySQL');
    console.error(' 2. كلمة المرور صحيحة');
    console.error(' 3. قاعدة البيانات "maarifdb" موجودة');
    return;
  }
  console.log('✅ متصل بقاعدة البيانات: maarifdb');
});

// Middleware
app.use(express.json());
app.use(express.static(path.join(__dirname, '/')));

// الصفحة الرئيسية
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'index.html'));
});

// تسجيل الدخول
app.post('/api/login', (req, res) => {
  const { username, password } = req.body;
  const sql = 'SELECT id, name, email, role FROM users WHERE email = ? AND password = ?';
  
  db.query(sql, [username, password], (err, results) => {
    if (err) {
      console.error('Database query error:', err);
      return res.status(500).json({ message: 'Internal server error.' });
    }
    if (results.length > 0) {
      res.status(200).json({ 
        message: 'Login successful', 
        user: results[0] 
      });
    } else {
      res.status(401).json({ message: 'Invalid username or password.' });
    }
  });
});

// جلب الفروع
app.get('/api/branches', (req, res) => {
  const sql = `
    SELECT DISTINCT branch 
    FROM employees 
    WHERE branch IS NOT NULL AND branch != '' 
    ORDER BY branch
  `;
  db.query(sql, (err, results) => {
    if (err) {
      console.error('خطأ في جلب الفروع:', err);
      return res.status(500).json({ message: 'خطأ في قاعدة البيانات' });
    }
    res.status(200).json(results.map(r => ({ name: r.branch })));
  });
});

// جلب الموظفين حسب الفرع
app.get('/api/employees', (req, res) => {
  const { branch } = req.query;
  let sql = 'SELECT id, name, job_title, branch, employee_number FROM employees';
  const params = [];

  if (branch) {
    sql += ' WHERE branch = ?';
    params.push(branch);
  }

  sql += ' ORDER BY name';

  db.query(sql, params, (err, results) => {
    if (err) {
      console.error('خطأ في جلب الموظفين:', err);
      return res.status(500).json({ message: 'خطأ في قاعدة البيانات' });
    }
    res.status(200).json(results);
  });
});

// جلب أدوات التقييم
app.get('/api/evaluation-tools', (req, res) => {
  const sql = 'SELECT id, name, description FROM evaluation_tools ORDER BY name';
  db.query(sql, (err, results) => {
    if (err) {
      console.error('خطأ في جلب أدوات التقييم:', err);
      return res.status(500).json({ message: 'خطأ في الخادم' });
    }
    res.status(200).json(results);
  });
});

// جلب بنود أداة تقييم محددة
app.get('/api/evaluation-items/:toolId', (req, res) => {
  const { toolId } = req.params;
  const sql = `
    SELECT 
      item1_text, item2_text, item3_text, item4_text, item5_text,
      item6_text, item7_text, item8_text, item9_text, item10_text,
      item11_text, item12_text, item13_text, item14_text, item15_text,
      item16_text, item17_text, item18_text, item19_text, item20_text,
      item21_text, item22_text, item23_text, item24_text, item25_text
    FROM evaluation_tools 
    WHERE id = ?
  `;

  db.query(sql, [toolId], (err, results) => {
    if (err) {
      console.error('خطأ في جلب بنود التقييم:', err);
      return res.status(500).json({ message: 'خطأ في قاعدة البيانات' });
    }
    if (results.length === 0) {
      return res.status(404).json({ message: 'أداة التقييم غير موجودة' });
    }

    const items = Object.values(results[0]).filter(text => text !== null && text.trim() !== '');
    res.status(200).json(items);
  });
});

// حفظ تقييم جديد
app.post('/api/submit-evaluation', (req, res) => {
  const {
    tool_id,
    evaluatee_employee_id,
    evaluator_user_id,
    period_start,
    period_end,
    scores,
    notes
  } = req.body;

  if (!tool_id || !evaluatee_employee_id || !evaluator_user_id || !period_start || !period_end) {
    return res.status(400).json({ message: 'جميع الحقول المطلوبة يجب تعبئتها.' });
  }

  const scoreFields = [];
  const scoreValues = [];

  for (let i = 1; i <= 25; i++) {
    const field = `item${i}_score`;
    const value = scores[i];
    if (value !== undefined && value !== null) {
      scoreFields.push(field);
      scoreValues.push(parseInt(value, 10));
    }
  }

  const fields = [
    'tool_id', 'evaluatee_employee_id', 'evaluator_user_id',
    'period_start', 'period_end', ...scoreFields, 'notes'
  ].join(', ');

  const placeholders = [
    '?', '?', '?', '?', '?', ...scoreValues.map(() => '?'), '?'
  ].join(', ');

  const values = [
    tool_id, evaluatee_employee_id, evaluator_user_id,
    period_start, period_end, ...scoreValues, notes || null
  ];

  const sql = `INSERT INTO evaluations (${fields}) VALUES (${placeholders})`;

  db.query(sql, values, (err, result) => {
    if (err) {
      console.error('خطأ في حفظ التقييم:', err);
      return res.status(500).json({ message: 'فشل في حفظ التقييم. تأكد من صحة البيانات.' });
    }
    res.status(201).json({
      message: 'تم حفظ التقييم بنجاح',
      evaluationId: result.insertId
    });
  });
});

// جلب جميع التقييمات مع دعم البحث
app.get('/api/evaluations', (req, res) => {
  const { name, number } = req.query;
  let sql = `
    SELECT 
      e.id,
      e.tool_id,
      e.evaluatee_employee_id,
      e.evaluator_user_id,
      e.period_start,
      e.period_end,
      e.notes,
      e.created_at,
      emp.name AS employee_name,
      emp.job_title,
      emp.branch,
      emp.employee_number,
      et.name AS tool_name,
      u.name AS evaluator_name
  `;
  
  for (let i = 1; i <= 25; i++) {
    sql += `, e.item${i}_score`;
  }
  
  sql += `
    FROM evaluations e
    JOIN employees emp ON e.evaluatee_employee_id = emp.id
    JOIN evaluation_tools et ON e.tool_id = et.id
    JOIN users u ON e.evaluator_user_id = u.id
    WHERE 1=1
  `;
  
  const params = [];
  
  if (name) {
    sql += ' AND emp.name LIKE ?';
    params.push(`%${name}%`);
  }
  
  if (number) {
    sql += ' AND emp.employee_number LIKE ?';
    params.push(`%${number}%`);
  }
  
  sql += ' ORDER BY e.created_at DESC';

  db.query(sql, params, (err, results) => {
    if (err) {
      console.error('خطأ في جلب التقييمات:', err);
      return res.status(500).json({ message: 'خطأ في قاعدة البيانات' });
    }
    res.status(200).json(results);
  });
});

// جلب تقييم محدد
app.get('/api/evaluation/:id', (req, res) => {
  const { id } = req.params;
  const sql = `
    SELECT 
      e.*,
      emp.name AS employee_name,
      emp.job_title,
      emp.branch,
      emp.employee_number,
      et.name AS tool_name,
      u.name AS evaluator_name
    FROM evaluations e
    JOIN employees emp ON e.evaluatee_employee_id = emp.id
    JOIN evaluation_tools et ON e.tool_id = et.id
    JOIN users u ON e.evaluator_user_id = u.id
    WHERE e.id = ?
  `;
  db.query(sql, [id], (err, results) => {
    if (err) {
      console.error('خطأ في جلب التقييم:', err);
      return res.status(500).json({ message: 'خطأ في قاعدة البيانات' });
    }
    if (results.length === 0) {
      return res.status(404).json({ message: 'التقييم غير موجود' });
    }
    res.status(200).json(results[0]);
  });
});

// تعديل تقييم موجود
app.put('/api/evaluations/:id', (req, res) => {
  const { id } = req.params;
  const {
    tool_id,
    evaluatee_employee_id,
    evaluator_user_id,
    period_start,
    period_end,
    scores,
    notes
  } = req.body;

  if (!tool_id || !evaluatee_employee_id || !evaluator_user_id || !period_start || !period_end) {
    return res.status(400).json({ message: 'جميع الحقول المطلوبة يجب تعبئتها.' });
  }

  const scoreFields = [];
  const scoreValues = [];

  for (let i = 1; i <= 25; i++) {
    const field = `item${i}_score`;
    const value = scores[i];
    if (value !== undefined && value !== null) {
      scoreFields.push(`${field} = ?`);
      scoreValues.push(parseInt(value, 10));
    }
  }

  const fields = [
    'tool_id = ?', 
    'evaluatee_employee_id = ?', 
    'evaluator_user_id = ?',
    'period_start = ?', 
    'period_end = ?',
    ...scoreFields,
    'notes = ?'
  ].join(', ');

  const values = [
    tool_id, 
    evaluatee_employee_id, 
    evaluator_user_id,
    period_start, 
    period_end, 
    ...scoreValues, 
    notes || null,
    id
  ];

  const sql = `UPDATE evaluations SET ${fields} WHERE id = ?`;

  db.query(sql, values, (err, result) => {
    if (err) {
      console.error('خطأ في تعديل التقييم:', err);
      return res.status(500).json({ message: 'فشل في تعديل التقييم.' });
    }
    
    if (result.affectedRows === 0) {
      return res.status(404).json({ message: 'التقييم غير موجود' });
    }
    
    res.status(200).json({
      message: 'تم تعديل التقييم بنجاح',
      evaluationId: id
    });
  });
});

// ✅ إضافة: جلب مستخدم محدد
app.get('/api/users/:id', (req, res) => {
  const { id } = req.params;
  const sql = 'SELECT id, name, email, role FROM users WHERE id = ?';
  db.query(sql, [id], (err, results) => {
    if (err) {
      console.error('خطأ في جلب المستخدم:', err);
      return res.status(500).json({ message: 'خطأ في قاعدة البيانات' });
    }
    if (results.length === 0) {
      return res.status(404).json({ message: 'المستخدم غير موجود' });
    }
    res.status(200).json(results[0]);
  });
});



// ✅ تعديل: جلب موظف محدد (للتعديل)
app.get('/api/employees/:id', (req, res) => {
  const { id } = req.params;
  console.log('جارٍ جلب الموظف برقم:', id);

  // ❌ تم إزالة 'specialty' و 'hire_date' لأنها غير موجودة في الجدول
  const sql = `
    SELECT 
      id, 
      name, 
      employee_number, 
      job_title, 
      branch, 
      category, 
      email, 
      phone
    FROM employees 
    WHERE id = ?
  `;

  db.query(sql, [id], (err, results) => {
    if (err) {
      console.error('❌ خطأ داخلي في جلب الموظف:', err);
      return res.status(500).json({ 
        message: 'خطأ في قاعدة البيانات', 
        error: err.message 
      });
    }

    if (results.length === 0) {
      console.log('⚠️ الموظف غير موجود:', id);
      return res.status(404).json({ message: 'الموظف غير موجود' });
    }

    console.log('✅ تم جلب الموظف بنجاح:', results[0]);
    res.status(200).json(results[0]);
  });
});



// ✅ إضافة: جلب أداة تقييم محددة
app.get('/api/evaluation-tools/:id', (req, res) => {
  const { id } = req.params;
  const sql = `
    SELECT id, name, description, goal, evaluation_indicator 
    FROM evaluation_tools WHERE id = ?
  `;
  db.query(sql, [id], (err, results) => {
    if (err) {
      console.error('خطأ في جلب الأداة:', err);
      return res.status(500).json({ message: 'خطأ في قاعدة البيانات' });
    }
    if (results.length === 0) {
      return res.status(404).json({ message: 'الأداة غير موجودة' });
    }
    res.status(200).json(results[0]);
  });
});

// ✅ جلب جميع المستخدمين
app.get('/api/users', (req, res) => {
  const sql = 'SELECT id, name, email, role FROM users ORDER BY name';
  db.query(sql, (err, results) => {
    if (err) {
      console.error('خطأ في جلب المستخدمين:', err);
      return res.status(500).json({ message: 'خطأ في قاعدة البيانات' });
    }
    res.status(200).json(results);
  });
});

// ✅ حذف مستخدم
app.delete('/api/users/:id', (req, res) => {
  const { id } = req.params;
  const sql = 'DELETE FROM users WHERE id = ?';
  db.query(sql, [id], (err, result) => {
    if (err) {
      console.error('خطأ في حذف المستخدم:', err);
      return res.status(500).json({ message: 'فشل في الحذف' });
    }
    if (result.affectedRows === 0) {
      return res.status(404).json({ message: 'المستخدم غير موجود' });
    }
    res.status(200).json({ message: 'تم الحذف' });
  });
});

// ✅ حذف موظف
app.delete('/api/employees/:id', (req, res) => {
  const { id } = req.params;
  const sql = 'DELETE FROM employees WHERE id = ?';
  db.query(sql, [id], (err, result) => {
    if (err) {
      console.error('خطأ في حذف الموظف:', err);
      return res.status(500).json({ message: 'فشل في الحذف' });
    }
    if (result.affectedRows === 0) {
      return res.status(404).json({ message: 'الموظف غير موجود' });
    }
    res.status(200).json({ message: 'تم الحذف' });
  });
});

// ✅ حذف أداة تقييم
app.delete('/api/evaluation-tools/:id', (req, res) => {
  const { id } = req.params;
  const sql = 'DELETE FROM evaluation_tools WHERE id = ?';
  db.query(sql, [id], (err, result) => {
    if (err) {
      console.error('خطأ في حذف الأداة:', err);
      return res.status(500).json({ message: 'فشل في الحذف' });
    }
    if (result.affectedRows === 0) {
      return res.status(404).json({ message: 'الأداة غير موجودة' });
    }
    res.status(200).json({ message: 'تم الحذف' });
  });
});

// تشغيل الخادم
app.listen(port, () => {
  console.log(`✅ الخادم يعمل على http://localhost:${port}`);
  console.log(`📁 الجذر: ${__dirname}`);
});