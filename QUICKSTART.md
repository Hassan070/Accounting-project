# SOLOU - Quick Start Guide

## متطلبات التثبيت
- ✅ Node.js v14+
- ✅ MongoDB
- ✅ npm أو yarn
- ✅ Git

## Step 1: إعداد المشروع

```bash
# انسخ المشروع
git clone <repository>
cd SOLOU

# أنشئ ملفات .env
cd server
cp .env.example .env

cd ../client
cp .env.example .env
```

## Step 2: تثبيت الحزم

### الخادم
```bash
cd server
npm install
```

### العميل
```bash
cd ../client
npm install
```

## Step 3: إعدادات MongoDB

تأكد من تشغيل MongoDB على `localhost:27017` أو عدّل `MONGODB_URI` في `.env`

## Step 4: تشغيل التطبيق

### الخادم (من مجلد server)
```bash
npm run dev
```
سيعمل على: http://localhost:5000

### العميل (من مجلد client - في نافذة جديدة)
```bash
npm start
```
سيفتح على: http://localhost:3000

## خوارزمية التشغيل بـ Docker

```bash
# من جذر المشروع
docker-compose up -d

# إيقاف الخوادم
docker-compose down
```

## اختبار API

### 1. تسجيل حساب جديد
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "أحمد",
    "lastName": "محمد",
    "email": "test@example.com",
    "password": "password123",
    "organizationName": "شركتي"
  }'
```

### 2. تسجيل الدخول
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

### 3. الحصول على المشاريع
```bash
curl -X GET http://localhost:5000/api/projects \
  -H "Authorization: Bearer YOUR_TOKEN"
```

## مشاكل شائعة وحلولها

### 1. خطأ في الاتصال بـ MongoDB
- تأكد من تشغيل MongoDB
- تحقق من `MONGODB_URI` في `.env`

### 2. خطأ "Port already in use"
```bash
# غيّر PORT في .env أو استخدم:
npx kill-port 5000  # للخادم
npx kill-port 3000  # للعميل
```

### 3. حزم npm ناقصة
```bash
npm install
```

## الملفات المهمة

- `server/.env` - متغيرات بيئة الخادم
- `client/.env` - متغيرات بيئة العميل
- `docker-compose.yml` - إعدادات Docker

## الخطوات التالية

1. عدّل `.env` بـ بيانات اتصالك
2. شغّل قاعدة البيانات
3. شغّل الخادم والعميل
4. افتح http://localhost:3000

---

للمزيد من المساعدة، راجع:
- [README_AR.md](./README_AR.md)
- [DEVELOPMENT.md](./DEVELOPMENT.md)
- [API.md](./API.md)
