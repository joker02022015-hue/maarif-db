document.addEventListener('DOMContentLoaded', () => {
  const menuItems = document.querySelectorAll('.menu li');
  const tabContents = document.querySelectorAll('.tab-content');

  // إخفاء جميع الأقسام
  function hideAllTabs() {
    tabContents.forEach(tab => {
      tab.style.display = 'none';
      tab.classList.remove('active');
    });
  }

  // تفعيل قسم معين
  function showTab(tabId) {
    hideAllTabs();
    const tab = document.getElementById(tabId);
    if (tab) {
      tab.style.display = 'block';
      tab.classList.add('active');
    }
  }

  // تفعيل القسم عند النقر على القائمة
  menuItems.forEach(item => {
    item.addEventListener('click', () => {
      menuItems.forEach(i => i.classList.remove('active'));
      item.classList.add('active');
      
      const text = item.querySelector('span').textContent.trim();
      let tabId = '';
      
      if (text.includes('الرئيسي')) tabId = 'home';
      else if (text.includes('استكشف')) tabId = 'explore';
      else if (text.includes('تقييمات')) tabId = 'reviews';
      else if (text.includes('تنبيهات')) tabId = 'messages';
      else if (text.includes('انجازات')) tabId = 'projects';
      else if (text.includes('ملاحظات')) tabId = 'notes';
      
      showTab(tabId);
      
      // تحميل التقييمات عند النقر على قسم التقييمات
      if (tabId === 'reviews') {
        loadReviews();
      }
    });
  });

  // تأثيرات الكروت
  const cards = document.querySelectorAll('.card');
  cards.forEach(card => {
    card.addEventListener('mousemove', (e) => {
      const rect = card.getBoundingClientRect();
      const x = e.clientX - rect.left;
      const y = e.clientY - rect.top;
      
      const rotateY = (x / rect.width - 0.5) * 10;
      const rotateX = (y / rect.height - 0.5) * -10;
      
      card.style.transform = `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) scale(1.05)`;
    });
    
    card.addEventListener('mouseleave', () => {
      card.style.transform = 'translateY(0) scale(1)';
      card.style.transition = 'transform 0.5s ease';
    });
  });

  // تحميل التقييمات
  async function loadReviews() {
    const reviewsList = document.getElementById('reviews-list');
    reviewsList.innerHTML = `
      <div class="loading-placeholder">
        <i class="fas fa-spinner fa-spin"></i>
        <p>جاري تحميل التقييمات...</p>
      </div>
    `;
    
    try {
      // بيانات تجريبية - يمكن استبدالها بطلب AJAX حقيقي
      const mockReviews = [
        {
          id: 1,
          title: "تقييم المعلم أحمد محمد",
          date: "2023-08-15",
          rating: 4,
          comment: "أداء ممتاز في إدارة الصف مع تحفيز الطلاب",
          branch: "noor"
        },
        {
          id: 2,
          title: "تقييم المعلم خالد علي",
          date: "2023-08-10",
          rating: 5,
          comment: "التزام كامل بالخطة الدراسية وتفاعل ممتاز مع الطلاب",
          branch: "manaratk"
        },
        {
          id: 3,
          title: "تقييم المعلمة سارة أحمد",
          date: "2023-08-05",
          rating: 3,
          comment: "تحتاج إلى تحسين في استخدام الوسائل التعليمية",
          branch: "noor"
        },

        {
          id: 4,
          title: "تقييم المعلم محمد البربري",
          date: "2023-08-05",
          rating: 5,
          comment: "ممتاز في استخدام الوسائل التعليمية",
          branch: "manaratd"
        }

      ];
      
      renderReviews(mockReviews);
      updateStats(mockReviews);
      
    } catch (error) {
      console.error('Error loading reviews:', error);
      reviewsList.innerHTML = `
        <div class="loading-placeholder">
          <i class="fas fa-exclamation-circle"></i>
          <p>حدث خطأ في تحميل التقييمات</p>
        </div>
      `;
    }
  }

  // عرض التقييمات
  function renderReviews(reviews) {
    const container = document.getElementById('reviews-list');
    
    if (reviews.length === 0) {
      container.innerHTML = `
        <div class="loading-placeholder">
          <i class="fas fa-info-circle"></i>
          <p>لا توجد تقييمات متاحة</p>
        </div>
      `;
      return;
    }
    
    container.innerHTML = reviews.map(review => `
      <div class="review-item" data-branch="${review.branch}" data-date="${review.date}">
        <div class="review-header">
          <div class="review-title">${review.title}</div>
          <div class="review-date">${review.date}</div>
        </div>
        <div class="review-rating">
          ${'★'.repeat(review.rating)}${'☆'.repeat(5 - review.rating)}
        </div>
        <div class="review-comment">${review.comment}</div>
      </div>
    `).join('');
  }

  // تحديث الإحصائيات
  function updateStats(reviews) {
    document.getElementById('completed-evals').textContent = reviews.length;
    document.getElementById('pending-evals').textContent = Math.floor(Math.random() * 5); // بيانات عشوائية للتوضيح
    
    const avgRating = reviews.reduce((sum, review) => sum + review.rating, 0) / reviews.length;
    document.getElementById('avg-rating').textContent = avgRating.toFixed(1);
  }

  // تصفية التقييمات
  function filterReviews() {
    const branchFilter = document.getElementById('branch-filter').value;
    const dateFilter = document.getElementById('date-filter').value;
    
    const allReviews = document.querySelectorAll('.review-item');
    const now = new Date();
    
    allReviews.forEach(review => {
      const reviewBranch = review.dataset.branch;
      const reviewDate = new Date(review.dataset.date);
      const diffTime = now - reviewDate;
      const diffDays = diffTime / (1000 * 60 * 60 * 24);
      
      const branchMatch = branchFilter === 'all' || reviewBranch === branchFilter;
      let dateMatch = true;
      
      if (dateFilter === 'week') {
        dateMatch = diffDays <= 7;
      } else if (dateFilter === 'month') {
        dateMatch = diffDays <= 30;
      }
      
      review.style.display = branchMatch && dateMatch ? 'block' : 'none';
    });
  }


// 🔹 جلب الفروع من جدول الموظفين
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

// 🔹 جلب التقييمات
app.get('/api/evaluations', (req, res) => {
  const sql = `
    SELECT 
      e.*,
      emp.name AS employee_name,
      emp.branch,
      u.name AS evaluator_name
    FROM evaluations e
    JOIN employees emp ON e.evaluatee_employee_id = emp.id
    JOIN users u ON e.evaluator_user_id = u.id
    ORDER BY e.created_at DESC
  `;
  db.query(sql, (err, results) => {
    if (err) {
      console.error('خطأ في جلب التقييمات:', err);
      return res.status(500).json({ message: 'خطأ في قاعدة البيانات' });
    }
    res.status(200).json(results);
  });
});


  // تفعيل الفلاتر
  document.getElementById('branch-filter').addEventListener('change', filterReviews);
  document.getElementById('date-filter').addEventListener('change', filterReviews);

  // تفعيل القسم الرئيسي عند التحميل
  menuItems[0].click();
});