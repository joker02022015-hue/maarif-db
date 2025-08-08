// login/script.js

// تهيئة تأثير Parallax للخلفية
document.addEventListener("DOMContentLoaded", function () {
  let scene = document.getElementById('scene');
  if (scene) {
    new Parallax(scene);
  }
});

// التعامل مع حدث النقر على زر تسجيل الدخول
document.getElementById('btn').addEventListener('click', async function (e) {
  e.preventDefault(); // منع إعادة تحميل الصفحة الافتراضية

  const username = document.getElementById('username').value;
  const password = document.getElementById('password').value;

  if (username.trim() === "" || password.trim() === "") {
    alert("من فضلك أدخل اسم المستخدم وكلمة المرور.");
    return;
  }

  // هنا يتم إرسال طلب إلى الخادم للتحقق من بيانات الدخول
  try {
    const response = await fetch('/api/login', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ username, password }),
    });

    const result = await response.json();

    if (response.ok) {
      // إذا كان تسجيل الدخول ناجحًا
      localStorage.setItem('isLoggedIn', 'true');
      localStorage.setItem('userRole', result.user.role); // حفظ صلاحية المستخدم
      window.location.href = '../index.html';
    } else {
      // إذا كان هناك خطأ في تسجيل الدخول
      alert(result.message || "خطأ في اسم المستخدم أو كلمة المرور.");
    }
  } catch (error) {
    console.error('Login error:', error);
    alert('حدث خطأ أثناء الاتصال بالخادم. حاول مرة أخرى.');
  }
});