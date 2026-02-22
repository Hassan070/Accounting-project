# 📋 قائمة المهام المتبقية - SOLOU 2026

## 🎯 المشاريع الجارية

### الأولوية العالية جداً 🔴

#### 1. تصحيح نظام البيانات 
- [ ] إضافة owner و organization ObjectIds لـ seed data
- [ ] اختبار seed data مع MongoDB Memory Server
- [ ] التحقق من تحميل البيانات بنجاح
- [ ] توثيق خطوات التشغيل

**الملفات المتأثرة:**
- `server/seedWithMEMS.js` - يحتاج تصحيح
- `server/src/models/Project.js` - قد يحتاج تجعيل require owner
- `server/src/models/Invoice.js` - قد يحتاج تجعيل require organization

**التقدير:** 1-2 ساعة

---

#### 2. تحسين صفحة الفواتير (InvoicesPage)
- [ ] إعادة تصميم InvoicesPage مثل ProjectsPage
- [ ] إضافة بطاقات إحصائيات:
  - [ ] إجمالي الفواتير
  - [ ] الفواتير المرسلة
  - [ ] الفواتير المدفوعة
  - [ ] إجمالي المبلغ المعلق
- [ ] إضافة نظام تصفية (الكل، مرسلة، مدفوعة)
- [ ] تحويل جدول الفواتير إلى بطاقات grid
- [ ] إضافة نموذج Modal لإنشاء/تعديل
- [ ] إضافة زر تصدير PDF

**الملفات المتأثرة:**
- `client/src/pages/InvoicesPage.js` - إعادة كتابة كاملة

**التقدير:** 2-3 ساعات

---

#### 3. تثبيت المكتبات المفقودة
```bash
cd client
npm install html2canvas jspdf
```

- [ ] تثبيت `html2canvas`
- [ ] تثبيت `jspdf`
- [ ] اختبار import في pdfExport.js
- [ ] التحقق من عدم وجود أخطاء

**التقدير:** 15 دقيقة

---

### الأولوية العالية 🟠

#### 4. تكامل PDF Export في الصفحات
- [ ] إضافة زر تصدير في ProjectsPage
  - [ ] تصدير مشروع واحد
  - [ ] تصدير جميع المشاريع
- [ ] إضافة زر تصدير في InvoicesPage
  - [ ] تصدير فاتورة واحدة
  - [ ] تصدير جميع الفواتير
- [ ] إضافة زر تصدير في DashboardPage
  - [ ] تصدير تقرير يومي
- [ ] اختبار التصدير من جميع الصفحات

**الملفات المتأثرة:**
- `client/src/pages/ProjectsPage.js`
- `client/src/pages/InvoicesPage.js`
- `client/src/pages/DashboardPage.js`
- `client/src/services/pdfExport.js` ✅ (متوفر)

**التقدير:** 2 ساعة

---

#### 5. تحسين صفحة المستودع (InventoryPage)
- [ ] إعادة تصميم مثل ProjectsPage
- [ ] إضافة إحصائيات:
  - [ ] إجمالي المنتجات
  - [ ] منتجات منخفضة المخزون
  - [ ] القيمة الإجمالية
  - [ ] عدد الفئات
- [ ] تحويل الجدول إلى بطاقات
- [ ] إضافة نموذج Modal متقدم
- [ ] أيقونات ورموز تعبيرية

**الملفات المتأثرة:**
- `client/src/pages/InventoryPage.js`

**التقدير:** 2-3 ساعات

---

#### 6. نظام الإشعارات المتقدم
- [ ] إنشاء Notification Center Component
  - [ ] عرض قائمة الإشعارات
  - [ ] تصفية (جميع، غير مقروء، مقروء)
  - [ ] حذف الإشعارات
  - [ ] تعليم كمقروء
- [ ] إضافة جرس تنوibilities بـ عداد
- [ ] حفظ الإشعارات في قاعدة البيانات
- [ ] إشعارات الرسائل والتنبيهات

**الملفات الجديدة:**
- `client/src/components/NotificationCenter.js`
- `server/src/models/Notification.js`

**التقدير:** 3-4 ساعات

---

### الأولوية المتوسطة 🟡

#### 7. اختبار وتحسين Responsive Design
- [ ] اختبار على الهاتف (320px)
- [ ] اختبار على الجهاز اللوحي (768px)
- [ ] اختبار على سطح المكتب (1920px)
- [ ] اختبار على الجوال الأفقي
- [ ] تحسين Navbar للجوال
- [ ] تحسين Modals للجوال
- [ ] اختبار جميع الصفحات
- [ ] إصلاح مشاكل الحجم

**الملفات المتأثرة:** جميع الصفحات

**التقدير:** 4-5 ساعات

---

#### 8. تحسينات الأمان
- [ ] إضافة input validation لجميع النماذج
  - [ ] التحقق من الحد الأدنى للطول
  - [ ] التحقق من صيغة البريد الإلكتروني
  - [ ] التحقق من الأرقام
  - [ ] رسائل خطأ واضحة
- [ ] تطبيق Rate Limiting على API
- [ ] إضافة CSRF Protection
- [ ] تحسين معالجة الأخطاء
- [ ] إضافة Logging للأمان

**الملفات الجديدة:**
- `client/src/utils/validation.js`
- `server/src/middleware/rateLimit.js`

**التقدير:** 3-4 ساعات

---

#### 9. تحسينات الأداء
- [ ] تحسين الصور (Lazy Loading)
- [ ] Code Splitting للصفحات الثقيلة
- [ ] Minification والـ Compression
- [ ] Caching Strategy
- [ ] اختبار الأداء
- [ ] تقليل حجم Bundle

**التقدير:** 3-4 ساعات

---

### الأولوية المنخفضة 🟢

#### 10. التقارير والإحصائيات
- [ ] صفحة تقارير محسّنة
  - [ ] رسوم بيانية للمشاريع
  - [ ] رسوم بيانية الفواتير
  - [ ] إحصائيات الأطباء
  - [ ] إحصائيات المواعيد
- [ ] نماذج تقارير مخصصة
- [ ] تصدير التقارير (PDF, Excel)

**الملفات الجديدة/المعدلة:**
- `client/src/pages/ReportsPage.js`

**التقدير:** 4-5 ساعات

---

#### 11. نظام الدفع (Stripe)
- [ ] تكامل Stripe API
- [ ] إضافة بوابة الدفع
- [ ] حفظ بطاقات الائتمان
- [ ] سجل المعاملات
- [ ] إرسال الفواتير بالبريد

**الملفات الجديدة:**
- `server/src/controllers/paymentController.js`
- `server/src/routes/paymentRoutes.js`

**التقدير:** 5-6 ساعات

---

#### 12. دعم لغات متعددة (i18n)
- [ ] إضافة مكتبة `react-i18next`
- [ ] ترجمة العربية (أساسي موجود)
- [ ] ترجمة الإنجليزية
- [ ] اختيار اللغة الديناميكي
- [ ] حفظ الخيار المفضل

**الملفات الجديدة:**
- `client/src/locales/ar.json`
- `client/src/locales/en.json`
- `client/src/i18n/config.js`

**التقدير:** 3-4 ساعات

---

---

## 📊 تقدم العمل

| المهمة | الحالة | النسبة | الأولوية |
|-------|--------|--------|---------|
| تصحيح البيانات | 🔄 In Progress | 30% | 🔴 High |
| تحسين InvoicesPage | ⏳ Pending | 0% | 🔴 High |
| تثبيت المكتبات | ⏳ Pending | 0% | 🔴 High |
| PDF Export Integration | ⏳ Pending | 0% | 🟠 High |
| تحسين InventoryPage | ⏳ Pending | 0% | 🟠 High |
| نظام الإشعارات | ⏳ Pending | 0% | 🟠 High |
| Responsive Design | 🔄 In Progress | 70% | 🟡 Medium |
| تحسينات الأمان | ⏳ Pending | 0% | 🟡 Medium |
| الأداء | ⏳ Pending | 0% | 🟡 Medium |
| التقارير | ⏳ Pending | 0% | 🟢 Low |
| نظام الدفع | ⏳ Pending | 0% | 🟢 Low |
| دعم اللغات | ⏳ Pending | 0% | 🟢 Low |

---

## 🔧 الخطوات الفورية المطلوبة

### 1️⃣ المرحلة الأولى (اليوم)
```bash
# 1. تثبيت المكتبات المفقودة
cd client
npm install html2canvas jspdf

# 2. اختبار التطبيق
npm start
# في نافذة أخرى
cd server
node startWithMEMS.js

# 3. الوصول للتطبيق
# http://localhost:3000
```

### 2️⃣ المرحلة الثانية (هذا الأسبوع)
- تصحيح Seed Data
- تحسين InvoicesPage
- دمج PDF Export

### 3️⃣ المرحلة الثالثة (الأسبوع القادم)
- نظام الإشعارات
- تحسينات Responsive
- اختبار شامل

---

## 📝 ملاحظات أثناء العمل

### عند تحسين الصفحات:
1. انسخ نفس هيكل ProjectsPage
2. غير اسم الصفحة والمتغيرات
3. اضبط الألوان والأيقونات
4. أضف الإحصائيات ذات الصلة
5. اختبر جميع الوظائف
6. تحقق من Responsive Design

### عند إضافة ميزات جديدة:
1. أنشئ ملف جديد منفصل
2. استخدم نفس أسلوب الكود
3. أضف تعليقات بالعربية
4. اختبر قبل الـ Commit
5. حدّث التوثيق

### عند حل المشاكل:
1. تحقق من الكونسول للأخطاء
2. افحص نقاط التوقف (breakpoints)
3. تحقق من تحديث الحالة
4. جرب reload الصفحة
5. امسح الـ Cache

---

## 🎓 الموارد المفيدة

- [React Documentation](https://react.dev)
- [Tailwind CSS](https://tailwindcss.com)
- [Mongoose Guide](https://mongoosejs.com)
- [Express.js](https://expressjs.com)
- [jsPDF Docs](https://github.com/parallax/jsPDF)
- [html2canvas](https://html2canvas.hertzen.com)

---

**آخر تحديث:** 17 فبراير 2026
**الحالة:** 🚀 Active Development

---
