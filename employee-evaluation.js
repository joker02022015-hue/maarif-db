// employee-evaluation.js

let evaluationId = null;

document.addEventListener('DOMContentLoaded', () => {
  // استخراج معرف التقييم من الرابط
  const urlParams = new URLSearchParams(window.location.search);
  evaluationId = urlParams.get('evaluationId');

  // تحميل بيانات المستخدم
  loadUserData();

  // جلب البيانات الأساسية أولًا
  fetchBranches()
    .then(() => fetchEvaluationTools())
    .then(() => {
      // إذا كنا في وضع التعديل، نبدأ بتحميل التقييم
      if (evaluationId) {
        loadEvaluationForEdit(evaluationId);
      }
    })
    .catch(err => {
      console.error('فشل في تحميل البيانات الأولية:', err);
    });

  // ربط الأحداث
  setupEventListeners();
});

// عرض اسم ووظيفة المستخدم بعد تسجيل الدخول
function loadUserData() {
  const userData = JSON.parse(localStorage.getItem('user'));
  if (userData) {
    document.getElementById('userName').textContent = userData.name;
    document.getElementById('userRole').textContent = userData.role === 'admin' ? 'مدير' : userData.role;
    document.getElementById('evaluator').value = userData.name;
  } else {
    window.location.href = 'login/login.html';
  }
}

// ربط الأحداث بالعناصر
function setupEventListeners() {
  const branchSelect = document.getElementById('branch');
  const toolSelect = document.getElementById('tool');

  // عند تغيير الفرع
  if (branchSelect) {
    branchSelect.addEventListener('change', () => {
      const branch = branchSelect.value;
      if (branch) {
        fetchEmployeesByBranch(branch);
      }
    });
  }

  // عند تغيير أداة التقييم
  if (toolSelect) {
    toolSelect.addEventListener('change', () => {
      const toolId = toolSelect.value;
      if (toolId) {
        fetchEvaluationItems(toolId);
      } else {
        resetEvaluationForm();
      }
    });
  }

  // تفعيل أزرار التقييم (اختيار درجة)
  document.addEventListener('click', function(e) {
    if (e.target.classList.contains('rating-btn')) {
      const parent = e.target.parentElement;
      parent.querySelectorAll('.rating-btn').forEach(btn => {
        btn.classList.remove('active');
      });
      e.target.classList.add('active');
    }
  });

  // تفعيل زر الرجوع
  const backLink = document.getElementById('backLink');
  if (backLink) {
    backLink.addEventListener('click', function(e) {
      e.preventDefault();
      window.history.back();
    });
  }

  // تفعيل زر الحفظ
  const saveLink = document.getElementById('saveLink');
  if (saveLink) {
    saveLink.addEventListener('click', function(e) {
      e.preventDefault();
      submitEvaluation();
    });
  }

  // تفعيل زر الإلغاء
  const cancelLink = document.getElementById('cancelLink');
  if (cancelLink) {
    cancelLink.addEventListener('click', function(e) {
      e.preventDefault();
      if (confirm('هل أنت متأكد من إلغاء التقييم؟ سيتم فقدان جميع البيانات غير المحفوظة.')) {
        resetForm();
      }
    });
  }

  // تفعيل زر تقييم جديد
  const newEvalLink = document.getElementById('newEvalLink');
  if (newEvalLink) {
    newEvalLink.addEventListener('click', function(e) {
      e.preventDefault();
      resetForm();
      alert('تم تحضير نموذج تقييم جديد');
    });
  }

  // تفعيل زر عرض التقييمات
  const viewEvaluationsLink = document.getElementById('viewEvaluationsLink');
  if (viewEvaluationsLink) {
    viewEvaluationsLink.addEventListener('click', function(e) {
      e.preventDefault();
      window.location.href = 'evaluations.html';
    });
  }
}

// جلب الفروع من جدول الموظفين
async function fetchBranches() {
  try {
    const response = await fetch('/api/branches');
    const branches = await response.json();
    if (response.ok) {
      const select = document.getElementById('branch');
      select.innerHTML = '<option value="">-- اختر الفرع --</option>';
      branches.forEach(b => {
        const opt = document.createElement('option');
        opt.value = b.name;
        opt.textContent = b.name;
        select.appendChild(opt);
      });
    }
  } catch (error) {
    console.error('فشل في جلب الفروع:', error);
  }
}

// جلب الموظفين حسب الفرع
async function fetchEmployeesByBranch(branch) {
  try {
    const response = await fetch(`/api/employees?branch=${encodeURIComponent(branch)}`);
    const employees = await response.json();
    if (response.ok) {
      const select = document.getElementById('employee');
      select.innerHTML = '<option value="">-- اختر موظف --</option>';
      employees.forEach(emp => {
        const opt = document.createElement('option');
        opt.value = emp.id;
        opt.textContent = emp.name;
        opt.dataset.job = emp.job_title || '';
        opt.dataset.branch = emp.branch || '';
        select.appendChild(opt);
      });
    }
  } catch (error) {
    console.error('فشل في جلب الموظفين:', error);
  }
}

// جلب أدوات التقييم
async function fetchEvaluationTools() {
  try {
    const response = await fetch('/api/evaluation-tools');
    const tools = await response.json();
    if (response.ok) {
      const select = document.getElementById('tool');
      select.innerHTML = '<option value="">-- اختر أداة تقييم --</option>';
      tools.forEach(tool => {
        const opt = document.createElement('option');
        opt.value = tool.id;
        opt.textContent = tool.name;
        select.appendChild(opt);
      });
    }
  } catch (error) {
    console.error('فشل في جلب الأدوات:', error);
  }
}

// جلب بنود أداة التقييم
async function fetchEvaluationItems(toolId) {
  try {
    const response = await fetch(`/api/evaluation-items/${toolId}`);
    const items = await response.json();
    if (response.ok) {
      renderEvaluationItems(items);
    } else {
      console.error('فشل في جلب البنود:', items.message);
    }
  } catch (error) {
    console.error('خطأ في جلب البنود:', error);
  }
}

// عرض البنود الـ 25 ديناميكيًا
function renderEvaluationItems(items) {
  const container = document.getElementById('evaluationForm');
  if (!container) return;

  container.innerHTML = `
    <div class="form-header">
      <h3>نموذج تقييم الأداء</h3>
      <p>يرجى تقييم الموظف بناءً على البنود التالية (من 1 إلى 5)</p>
    </div>
    <div class="evaluation-criteria"></div>
    <div class="feedback-section">
      <div class="feedback-box">
        <div class="feedback-title">
          <i class="fas fa-thumbs-up"></i>
          <span>نقاط القوة</span>
        </div>
        <textarea class="feedback-textarea" id="strength" placeholder="أذكر نقاط القوة في أداء الموظف..."></textarea>
      </div>
      <div class="feedback-box">
        <div class="feedback-title">
          <i class="fas fa-lightbulb"></i>
          <span>فرص التحسين</span>
        </div>
        <textarea class="feedback-textarea" id="improvement" placeholder="أذكر المجالات التي يمكن للموظف تحسينها..."></textarea>
      </div>
      <div class="feedback-box">
        <div class="feedback-title">
          <i class="fas fa-comment"></i>
          <span>ملاحظات عامة</span>
        </div>
        <textarea class="feedback-textarea" id="general" placeholder="أي ملاحظات إضافية..."></textarea>
      </div>
    </div>
    <button id="exportPdfBtn" class="btn-pdf" style="background: #e74c3c; color: white; border: none; padding: 12px 24px; border-radius: 8px; cursor: pointer; font-size: 16px; margin: 20px auto; display: block;">
      <i class="fas fa-file-pdf"></i> تصدير كـ PDF
    </button>
  `;

  const criteriaContainer = container.querySelector('.evaluation-criteria');
  items.forEach((text, index) => {
    if (!text || text.trim() === '') return;

    const itemDiv = document.createElement('div');
    itemDiv.classList.add('criterion-item');
    itemDiv.innerHTML = `
      <div class="criterion-title">${index + 1}. ${text}</div>
      <div class="rating-buttons" data-item="${index + 1}">
        <button type="button" class="rating-btn" data-value="1">1</button>
        <button type="button" class="rating-btn" data-value="2">2</button>
        <button type="button" class="rating-btn" data-value="3">3</button>
        <button type="button" class="rating-btn" data-value="4">4</button>
        <button type="button" class="rating-btn" data-value="5">5</button>
      </div>
    `;
    criteriaContainer.appendChild(itemDiv);
  });

  // ربط زر التصدير
  document.getElementById('exportPdfBtn').addEventListener('click', exportToPDF);
}

// جلب تقييم موجود للتعديل
async function loadEvaluationForEdit(id) {
  try {
    const response = await fetch(`/api/evaluation/${id}`);
    if (!response.ok) throw new Error('فشل في جلب التقييم');

    const evaluation = await response.json();

    // تعبئة الحقول
    document.getElementById('period_start').value = evaluation.period_start;
    document.getElementById('period_end').value = evaluation.period_end;

    // تعيين الفرع
    document.getElementById('branch').value = evaluation.branch;
    await fetchEmployeesByBranch(evaluation.branch);
    document.getElementById('employee').value = evaluation.evaluatee_employee_id;

    // تعيين الأداة
    document.getElementById('tool').value = evaluation.tool_id;
    await fetchEvaluationItems(evaluation.tool_id);

    // تعيين الدرجات بعد تحميل البنود
    setTimeout(() => {
      setScores(evaluation);
    }, 500);

    // تعيين الملاحظات
    if (evaluation.notes) {
      try {
        const notes = typeof evaluation.notes === 'string' ? JSON.parse(evaluation.notes) : evaluation.notes;
        document.getElementById('strength').value = notes.strength || '';
        document.getElementById('improvement').value = notes.improvement || '';
        document.getElementById('general').value = notes.general || '';
      } catch (e) {
        document.getElementById('general').value = evaluation.notes;
      }
    }
  } catch (error) {
    console.error('فشل في تحميل التقييم للتعديل:', error);
    alert(`فشل في تحميل التقييم: ${error.message}`);
  }
}

// تعيين الدرجات في النموذج
function setScores(evaluation) {
  document.querySelectorAll('.rating-buttons').forEach(group => {
    const item = group.dataset.item;
    const score = evaluation[`item${item}_score`];
    if (score !== null && score !== undefined) {
      const button = group.querySelector(`[data-value="${score}"]`);
      if (button) {
        button.classList.add('active');
      }
    }
  });
}

// جمع البيانات وحفظ التقييم في قاعدة البيانات
async function submitEvaluation() {
  const branch = document.getElementById('branch').value;
  const employeeId = document.getElementById('employee').value;
  const toolId = document.getElementById('tool').value;
  const period_start = document.getElementById('period_start').value;
  const period_end = document.getElementById('period_end').value;
  const userData = JSON.parse(localStorage.getItem('user'));
  const evaluatorId = userData?.id;
  const evaluationId = new URLSearchParams(window.location.search).get('evaluationId');

  if (!branch || !employeeId || !toolId || !period_start || !period_end || !evaluatorId) {
    alert('الرجاء تعبئة جميع الحقول المطلوبة.');
    return;
  }

  // جمع الدرجات
  const scores = {};
  let allRated = true;
  document.querySelectorAll('.rating-buttons').forEach(group => {
    const item = group.dataset.item;
    const selected = group.querySelector('.rating-btn.active');
    if (!selected) allRated = false;
    scores[item] = selected ? parseInt(selected.dataset.value) : null;
  });

  if (!allRated) {
    alert('الرجاء تقييم جميع البنود.');
    return;
  }

  // جمع الملاحظات
  const notes = {
    strength: document.getElementById('strength').value,
    improvement: document.getElementById('improvement').value,
    general: document.getElementById('general').value
  };

  // تحديد المسار بناءً على ما إذا كنا نضيف أو نعدل
  const url = evaluationId ? `/api/evaluations/${evaluationId}` : '/api/submit-evaluation';
  const method = evaluationId ? 'PUT' : 'POST';

  // إرسال البيانات إلى الخادم
  try {
    const response = await fetch(url, {
      method: method,
      headers: {
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({
        tool_id: parseInt(toolId),
        evaluatee_employee_id: parseInt(employeeId),
        evaluator_user_id: parseInt(evaluatorId),
        period_start,
        period_end,
        scores,
        notes: JSON.stringify(notes)
      })
    });

    const result = await response.json();
    if (response.ok) {
      alert(result.message || 'تم الحفظ بنجاح');
      if (!evaluationId) {
        resetForm();
      }
    } else {
      alert('فشل في الحفظ: ' + result.message);
    }
  } catch (error) {
    console.error('خطأ في إرسال التقييم:', error);
    alert('حدث خطأ في الاتصال بالخادم.');
  }
}

// تصدير التقييم كـ PDF
function exportToPDF() {
  const userData = JSON.parse(localStorage.getItem('user'));
  const evaluatorName = userData?.name || 'مُستخدم';
  const employeeSelect = document.getElementById('employee');
  const employeeName = employeeSelect.options[employeeSelect.selectedIndex]?.text || '';
  const employeeJob = employeeSelect.options[employeeSelect.selectedIndex]?.dataset.job || '';
  const branchName = document.getElementById('branch').options[document.getElementById('branch').selectedIndex]?.text || '';
  const toolName = document.getElementById('tool').options[document.getElementById('tool').selectedIndex]?.text || '';
  const period_start = document.getElementById('period_start').value;
  const period_end = document.getElementById('period_end').value;

  let criteriaHtml = '';
  let totalScore = 0;
  let maxScore = 0;

  document.querySelectorAll('.criterion-item').forEach(item => {
    const title = item.querySelector('.criterion-title').textContent;
    const rating = item.querySelector('.rating-btn.active')?.dataset.value || '0';
    criteriaHtml += `<tr><td>${title}</td><td style="text-align:center;">${rating}</td></tr>`;
    totalScore += parseInt(rating) || 0;
    maxScore += 5;
  });

  const average = (totalScore / maxScore * 100).toFixed(1);

  const printWindow = window.open('', '_blank');
  printWindow.document.write(`
    <html>
    <head>
      <title>تقرير تقييم أداء - ${employeeName}</title>
      <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; direction: rtl; margin: 30px; }
        .header { text-align: center; border-bottom: 2px solid #3498db; padding-bottom: 15px; margin-bottom: 25px; }
        .header h2 { color: #2c3e50; }
        .info { margin: 15px 0; line-height: 2; }
        table { width: 100%; border-collapse: collapse; margin: 20px 0; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: right; }
        th { background-color: #f2f2f2; }
        .summary { margin-top: 30px; padding: 20px; background: #f9f9f9; border: 1px dashed #ccc; }
        .footer { text-align: center; margin-top: 50px; color: #7f8c8d; font-size: 12px; }
        .total-score { font-weight: bold; color: #3498db; }
      </style>
    </head>
    <body>
      <div class="header">
        <h2>تقرير تقييم أداء الموظف</h2>
      </div>
      <div class="info">
        <strong>اسم الموظف:</strong> ${employeeName}<br>
        <strong>الوظيفة:</strong> ${employeeJob}<br>
        <strong>الفرع:</strong> ${branchName}<br>
        <strong>أداة التقييم:</strong> ${toolName}<br>
        <strong>فترة التقييم:</strong> من ${period_start} إلى ${period_end}<br>
        <strong>المقيّم:</strong> ${evaluatorName}<br>
        <strong>تاريخ التصدير:</strong> ${new Date().toLocaleDateString('ar-SA')}
      </div>
      <table>
        <thead>
          <tr>
            <th>البند</th>
            <th>الدرجة</th>
          </tr>
        </thead>
        <tbody>
          ${criteriaHtml}
        </tbody>
      </table>
      <div class="summary">
        <strong>الإجمالي:</strong> <span class="total-score">${totalScore} من أصل ${maxScore} (${average}%)</span><br><br>
        <strong>نقاط القوة:</strong> ${document.getElementById('strength').value || 'لا يوجد'}<br>
        <strong>فرص التحسين:</strong> ${document.getElementById('improvement').value || 'لا يوجد'}<br>
        <strong>ملاحظات عامة:</strong> ${document.getElementById('general').value || 'لا يوجد'}
      </div>
      <div class="footer">
        نظام تقييم منارات الأداء &copy; ${new Date().getFullYear()}
      </div>
    </body>
    </html>
  `);
  printWindow.document.close();
  printWindow.print();
}

// إعادة تعيين النموذج
function resetForm() {
  document.getElementById('branch').value = '';
  document.getElementById('employee').value = '';
  document.getElementById('tool').value = '';
  document.getElementById('period_start').value = '';
  document.getElementById('period_end').value = '';
  resetEvaluationForm();
}

// إعادة تعيين نموذج التقييم فقط
function resetEvaluationForm() {
  const form = document.getElementById('evaluationForm');
  form.innerHTML = `
    <div class="form-header">
      <h3>نموذج تقييم أداء المعلمين</h3>
      <p>يرجى اختيار أداة تقييم لعرض البنود</p>
    </div>
  `;
}