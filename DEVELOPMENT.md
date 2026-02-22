# دليل التطوير - SOLOU

## البدء السريع

### متطلبات الأنظمة
- Node.js v14+
- MongoDB محلي أو سحابي
- npm أو yarn

### خطوات الإعداد

#### الخادم
```bash
cd server
npm install
cp .env.example .env
# عدّل ملف .env بـ بيانات الاتصال الخاصة بك
npm run dev
```

#### العميل (في نافذة terminal جديدة)
```bash
cd client
npm install
npm start
```

## البنية

### models/
- **User.js** - نموذج المستخدم
- **Organization.js** - نموذج المؤسسة
- **Subscription.js** - نموذج الاشتراك
- **Project.js** - نموذج المشروع
- **Task.js** - نموذج المهمة
- **Invoice.js** - نموذج الفاتورة
- **Inventory.js** - نموذج المخزون

### controllers/
كل متحكم يحتوي على منطق العمل الخاص بـ endpoint معين

### routes/
مسارات API المختلفة مع ربطها بالمتحكمات

### middleware/
- **auth.js** - التحقق من المصادقة

## API Endpoints

### Authentication
- `POST /api/auth/register` - إنشاء حساب جديد
- `POST /api/auth/login` - تسجيل الدخول
- `GET /api/auth/me` - الحصول على بيانات المستخدم الحالي
- `PUT /api/auth/profile` - تحديث الملف الشخصي

### Projects
- `POST /api/projects` - إنشاء مشروع
- `GET /api/projects` - الحصول على جميع المشاريع
- `GET /api/projects/:id` - الحصول على تفاصيل مشروع
- `PUT /api/projects/:id` - تحديث المشروع
- `DELETE /api/projects/:id` - حذف المشروع

### Tasks
- `POST /api/tasks` - إنشاء مهمة
- `GET /api/tasks` - الحصول على جميع المهام
- `PUT /api/tasks/:id` - تحديث المهمة
- `POST /api/tasks/:id/assign` - تعيين المهمة

### Invoices
- `POST /api/invoices` - إنشاء فاتورة
- `GET /api/invoices` - الحصول على الفواتير
- `POST /api/invoices/:id/mark-paid` - تحديد الفاتورة كمدفوعة

### Inventory
- `POST /api/inventory` - إضافة منتج
- `GET /api/inventory` - الحصول على المنتجات
- `PATCH /api/inventory/:id/stock` - تحديث المخزون

## خطط الاشتراك

### Basic
- 5 مستخدمين
- إدارة المشاريع الأساسية
- الفواتير البسيطة

### Professional
- 25 مستخدم
- جميع ميزات Basic
- التقارير المتقدمة
- إدارة المخزون

### Enterprise
- عدد مستخدمين غير محدود
- جميع الميزات
- الدعم 24/7
- تخصيص كامل

## الميزات المستقبلية

- [ ] نظام الإخطارات
- [ ] تكامل مع Stripe للدفع
- [ ] تقارير متقدمة
- [ ] تطبيق موبايل
- [ ] تصدير البيانات
- [ ] النسخ الاحتياطي التلقائي

## الدعم

للمزيد من المعلومات، يرجى مراجعة التوثيق الداخلية أو الاتصال بالفريق.
