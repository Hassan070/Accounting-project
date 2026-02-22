# 🚀 البدء السريع - 3 خطوات فقط

## ✅ الخطوة 1: فتح Terminal/PowerShell

اضغط على `Ctrl + Alt + T` أو افتح PowerShell

---

## ✅ الخطوة 2: تشغيل الخادم

```powershell
cd "C:\Users\HASSAN\OneDrive\سطح المكتب\SOLOU\server"
node startWithMEMS.js
```

**ستري رسالة مثل:**
```
🚀 Server running on port 5000
✅ Connected to Memory Database
```

---

## ✅ الخطوة 3: تشغيل التطبيق

**افتح PowerShell جديدة واكتب:**

```powershell
cd "C:\Users\HASSAN\OneDrive\سطح المكتب\SOLOU\client"
npm start
```

**ستُفتح تلقائياً في المتصفح على:**
```
http://localhost:3000
```

---

## 🔑 تسجيل الدخول

```
البريد: admin@solou.com
كلمة المرور: Admin@2026
```

---

## ✨ الصفحات الرئيسية المتاحة

| الصفحة | الرابط | الميزات |
|--------|--------|--------|
| لوحة التحكم | `/dashboard` | إحصائيات ومخطط عام |
| المشاريع | `/projects` | إدارة كاملة مع statistics |
| الفواتير | `/invoices` | إنشاء وتصدير PDF |
| المستودع | `/inventory` | تتبع المنتجات |
| المستشفيات | `/hospitals` | إدارة المستشفيات |
| العيادات | `/clinics` | إدارة العيادات |
| الأطباء | `/doctors` | إدارة الأطباء |
| المواعيد | `/appointments` | نظام الحجوزات |

---

## 🎯 تلميحات سريعة

### لإضافة مشروع جديد:
1. اذهب إلى **Projects**
2. اضغط زر **مشروع جديد**
3. ملأ البيانات واضغط **حفظ**

### لتصدير PDF:
1. اختر الفاتورة أو المشروع
2. اضغط زر **تصدير PDF**
3. سيُحمّل الملف تلقائياً

### للبحث والتصفية:
1. استخدم الأزرار في الأعلى (الكل، قيد التقدم، إلخ)
2. أو اكتب في حقل البحث

---

## 🐛 إذا واجهت مشكلة

### ❌ الخادم لا يبدأ
```powershell
# حاول منفذ آخر
$env:PORT=5001
node startWithMEMS.js
```

### ❌ الـ npm لم تعمل
```powershell
npm cache clean --force
npm install
npm start
```

### ❌ الصفحة تقول "Cannot GET /"
- تأكد من تشغيل الخادم الخلفي
- جرب F5 لإعادة التحميل
- امسح cookies من المتصفح

---

## 📚 اطلع على الملفات الأخرى

- **README.md** - دليل شامل
- **PROJECT_SUMMARY.md** - ملخص المشروع
- **CHANGELOG.md** - سجل التحديثات
- **TODO.md** - المهام المتبقية

---

## ✨ استمتع بـ SOLOU! 🎉

**هل تحتاج مساعدة؟ اقرأ README.md أو PROJECT_SUMMARY.md**

---
