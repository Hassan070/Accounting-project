# نظام إدارة المستشفيات والعيادات - الدليل الشامل

## 📋 الميزات الرئيسية

### 1️⃣ إدارة المستشفيات
- ✅ إنشاء وتعديل وحذف المستشفيات
- ✅ تتبع عدد الأسرة والأطباء والممرضين
- ✅ إدارة التخصصات الطبية
- ✅ ساعات العمل والخدمات الطارئة
- ✅ ربط العيادات بالمستشفيات

**الروابط API:**
```
POST   /api/hospitals              - إنشاء مستشفى جديد
GET    /api/hospitals              - جلب كل المستشفيات (مع البحث والفلترة)
GET    /api/hospitals/:id          - جلب تفاصيل مستشفى
PUT    /api/hospitals/:id          - تحديث بيانات مستشفى
DELETE /api/hospitals/:id          - حذف مستشفى
GET    /api/hospitals/:id/stats    - إحصائيات المستشفى
```

---

### 2️⃣ إدارة العيادات
- ✅ إنشاء عيادات متخصصة (أسنان، عيون، جلدية، إلخ)
- ✅ إدارة الأطباء في كل عيادة
- ✅ تتبع الموارد (الغرف، الموارد البشرية)
- ✅ ساعات العمل المخصصة

**الروابط API:**
```
POST   /api/clinics                - إنشاء عيادة جديدة
GET    /api/clinics                - جلب كل العيادات
GET    /api/clinics/:id            - جلب تفاصيل عيادة
PUT    /api/clinics/:id            - تحديث عيادة
DELETE /api/clinics/:id            - حذف عيادة
POST   /api/clinics/:id/doctors    - إضافة طبيب للعيادة
GET    /api/clinics/:id/stats      - إحصائيات العيادة
```

---

### 3️⃣ إدارة الأطباء
- ✅ إنشاء ملف شامل لكل طبيب
- ✅ تختبعة الشهادات والترخيص
- ✅ إدارة التقييمات والتقييمات
- ✅ جدول الأوقات المتاحة
- ✅ رسوم الاستشارة

**الروابط API:**
```
POST   /api/doctors                     - إنشاء طبيب جديد
GET    /api/doctors                     - جلب كل الأطباء
GET    /api/doctors/:id                 - جلب تفاصيل طبيب
PUT    /api/doctors/:id                 - تحديث بيانات طبيب
DELETE /api/doctors/:id                 - حذف طبيب
PATCH  /api/doctors/:id/availability    - تحديث أوقات الطبيب
PATCH  /api/doctors/:id/rating          - إضافة تقييم للطبيب
GET    /api/doctors/specialization/:spec - جلب أطباء حسب التخصص
```

---

### 4️⃣ إدارة المواعيد
- ✅ حجز مواعيد للمرضى
- ✅ تتبع حالة الموعد (مجدول، مؤكد، مكتمل، ملغى)
- ✅ إدارة الأعراض والتشخيص والعلاج
- ✅ متابعة المرضى
- ✅ إدارة الدفع

**الروابط API:**
```
POST   /api/appointments                - إنشاء موعد جديد
GET    /api/appointments                - جلب كل المواعيد
GET    /api/appointments/:id            - جلب تفاصيل موعد
PUT    /api/appointments/:id            - تحديث موعد
PATCH  /api/appointments/:id/status     - تحديث حالة الموعد
PATCH  /api/appointments/:id/cancel     - إلغاء موعد
PATCH  /api/appointments/:id/complete   - إكمال موعد مع التشخيص
GET    /api/appointments/stats          - إحصائيات المواعيد
GET    /api/appointments/doctor/:doctorId - جلب مواعيد الطبيب
```

---

## 🎨 صفحات الويب

### 1. صفحة المستشفيات (Hospitals Page)
- **المسار:** `/hospitals`
- **الميزات:**
  - عرض كل المستشفيات في بطاقات جميلة
  - بحث عن مستشفى حسب الاسم أو البريد
  - فلترة حسب الحالة (نشط/معطل)
  - إضافة/تعديل/حذف مستشفى
  - عرض الإحصائيات

### 2. صفحة العيادات (Clinics Page)
- **المسار:** `/clinics`
- **الميزات:**
  - عرض العيادات برسوم جميلة
  - فلترة حسب التخصص
  - البحث السريع
  - إدارة كاملة (CRUD)

### 3. صفحة الأطباء (Doctors Page)
- **المسار:** `/doctors`
- **الميزات:**
  - عرض الأطباء مع التقييمات
  - فلترة حسب التخصص والتقييم
  - عرض الخبرة ورسوم الاستشارة
  - إدارة كاملة للأطباء

### 4. صفحة المواعيد (Appointments Page)
- **المسار:** `/appointments`
- **الميزات:**
  - عرض جميع المواعيد
  - البحث عن موعد أو مريض
  - فلترة حسب الحالة
  - إنشاء/تعديل/حذف مواعيد
  - تحديث حالة الموعد

---

## 📊 نماذج البيانات

### Hospital Model
```javascript
{
  name: String,              // اسم المستشفى
  email: String,             // البريد الإلكتروني
  phone: String,             // الهاتف
  address: Object,           // العنوان
  licenseNumber: String,     // رقم الترخيص
  totalBeds: Number,         // إجمالي الأسرة
  totalDoctors: Number,      // إجمالي الأطباء
  specializations: [String], // التخصصات
  status: String,            // الحالة (active/inactive/suspended)
  clinics: [ObjectId]        // العيادات المرتبطة
}
```

### Clinic Model
```javascript
{
  name: String,
  email: String,
  phone: String,
  specialization: String,    // (عام، أسنان، عيون، إلخ)
  address: Object,
  totalDoctors: Number,
  totalStaff: Number,
  operatingHours: Object,
  hospital: ObjectId,        // المستشفى الأب
  doctors: [ObjectId],       // الأطباء في العيادة
  status: String
}
```

### Doctor Model
```javascript
{
  firstName: String,
  lastName: String,
  email: String,
  phone: String,
  specialization: String,
  license: Object,           // الشهادة والترخيص
  experience: Number,        // سنوات الخبرة
  consultationFee: Number,   // رسوم الاستشارة
  availability: Object,      // أوقات العمل
  clinics: [ObjectId],       // العيادات التابعة
  rating: Number,            // التقييم (0-5)
  totalReviews: Number       // عدد التقييمات
}
```

### Appointment Model
```javascript
{
  appointmentNumber: String, // رقم الموعد الفريد
  patient: Object,           // بيانات المريض
  doctor: ObjectId,          // معرف الطبيب
  clinic: ObjectId,          // معرف العيادة
  appointmentDate: Date,     // تاريخ الموعد
  timeSlot: Object,          // الفترة الزمنية
  status: String,            // الحالة
  consultationType: String,  // (in-person/online/phone)
  symptoms: String,          // الأعراض
  diagnosis: String,         // التشخيص
  prescription: String,      // الوصفة الطبية
  fee: Number,               // الرسوم
  paymentStatus: String      // حالة الدفع
}
```

---

## 🔍 خصائص البحث والفلترة

### البحث في المستشفيات
```
?search=اسم المستشفى
?status=active
?city=الرياض
?specialization=جراحة
```

### البحث في العيادات
```
?search=اسم العيادة
?specialization=أسنان
?status=active
?hospital=hospital_id
```

### البحث في الأطباء
```
?search=اسم الطبيب
?specialization=عام
?status=active
?rating=4
```

### البحث في المواعيد
```
?search=رقم الموعد أو اسم المريض
?status=scheduled
?doctor=doctor_id
?clinic=clinic_id
?dateFrom=2024-01-01
?dateTo=2024-12-31
?patientName=اسم المريض
```

---

## 🎮 كيفية الاستخدام

### 1. تسجيل الدخول
```
البريد: admin@solou.com
كلمة المرور: Admin@2026
```

### 2. الوصول إلى الإدارة
من القائمة العلوية:
- المستشفيات → `/hospitals`
- العيادات → `/clinics`
- الأطباء → `/doctors`
- المواعيد → `/appointments`

### 3. إضافة مستشفى جديد
1. اذهب إلى `/hospitals`
2. اضغط "مستشفى جديد"
3. ملء البيانات المطلوبة
4. اضغط "حفظ"

### 4. إضافة عيادة
1. اذهب إلى `/clinics`
2. اضغط "عيادة جديدة"
3. ملء التفاصيل والتخصص
4. حفظ

### 5. إضافة طبيب
1. اذهب إلى `/doctors`
2. اضغط "طبيب جديد"
3. ملء البيانات الشخصية والتخصص
4. تحديد العيادات التابعة
5. حفظ

### 6. حجز موعد
1. اذهب إلى `/appointments`
2. اضغط "موعد جديد"
3. ملء بيانات المريض
4. اختر الطبيب والعيادة
5. حدد التاريخ والوقت
6. أضف الأعراض
7. اضغط "إنشاء"

---

## 🎨 الألوان والتصميم

- **المستشفيات:** 🔵 أزرق (Blue)
- **العيادات:** 🟢 أخضر (Green)
- **الأطباء:** 🟣 بنفسجي (Purple)
- **المواعيد:** 🔷 سماوي (Cyan)

جميع الصفحات مصممة بـ **Glassmorphism** مع **backdrop-blur** و**gradient backgrounds**.

---

## 🔐 الأمان

- ✅ جميع الروابط محمية بـ `authenticate` middleware
- ✅ الفلترة حسب المنظمة للمستخدمين العاديين
- ✅ صلاحيات admin فقط للعمليات الحساسة
- ✅ تشفير كلمات المرور مع bcryptjs
- ✅ JWT tokens للمصادقة

---

## 📈 الإحصائيات

### إحصائيات المستشفى
- إجمالي الأسرة
- إجمالي الأطباء
- عدد العيادات
- عدد التخصصات

### إحصائيات العيادة
- عدد الأطباء
- عدد الموارد
- الغرف المتاحة
- معدل الاستخدام

### إحصائيات المواعيد
- إجمالي المواعيد
- المواعيد المكتملة
- المواعيد الملغاة
- معدل الإكمال

---

## 🚀 الخطوات التالية

1. **إضافة نظام الدفع:** Stripe/PayPal integration
2. **إشعارات تلقائية:** EmailerEmail notifications للمواعيد
3. **التقارير المتقدمة:** Analytics dashboard
4. **نظام التقييمات:** Patient reviews system
5. **تكامل الوسائط:** Photo/document uploads
6. **نظام الوصفات:** Digital prescriptions
7. **تكامل الفحوصات:** Lab integration
8. **جدولة متقدمة:** Advanced scheduling

---

## 📞 الدعم

للمساعدة في استخدام النظام:
- الاتصال: +966 (تعريف الوظائف)
- البريد: support@solou.com
- الموقع: https://slou.com

---

**تم إنشاء هذا النظام في:** 17 فبراير 2026
**الإصدار:** 1.0.0
