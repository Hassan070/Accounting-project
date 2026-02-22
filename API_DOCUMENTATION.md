# API Documentation - نظام إدارة المستشفيات والعيادات

## Authentication Header
جميع الطلبات تحتاج إلى:
```
Authorization: Bearer <JWT_TOKEN>
Content-Type: application/json
```

---

## 🏥 API المستشفيات

### إنشاء مستشفى جديد
```
POST /api/hospitals
Content-Type: application/json

{
  "name": "المستشفى العام",
  "email": "info@hospital.com",
  "phone": "+966501234567",
  "licenseNumber": "LIC-2024-001",
  "totalBeds": 100,
  "totalDoctors": 50,
  "totalNurses": 80,
  "specializations": ["جراحة", "طب باطني", "أطفال"],
  "status": "active",
  "address": {
    "street": "شارع النيل",
    "city": "الرياض",
    "state": "الرياض",
    "country": "السعودية",
    "zipCode": "12345"
  },
  "emergencyServices": true,
  "ambulanceServices": true
}

Response: 201 Created
{
  "message": "Hospital created successfully",
  "hospital": { ...hospital data }
}
```

### جلب كل المستشفيات
```
GET /api/hospitals?search=اسم&status=active&city=الرياض

Response: 200 OK
{
  "total": 5,
  "hospitals": [
    {
      "_id": "...",
      "name": "...",
      "email": "...",
      "phone": "...",
      ...
    }
  ]
}
```

### جلب مستشفى معين
```
GET /api/hospitals/:id

Response: 200 OK
{ hospital data }
```

### تحديث مستشفى
```
PUT /api/hospitals/:id

{
  "name": "اسم جديد",
  "totalBeds": 120,
  ...
}

Response: 200 OK
{
  "message": "Hospital updated successfully",
  "hospital": { ...updated data }
}
```

### حذف مستشفى
```
DELETE /api/hospitals/:id

Response: 200 OK
{ "message": "Hospital deleted successfully" }
```

### إحصائيات المستشفى
```
GET /api/hospitals/:id/stats

Response: 200 OK
{
  "name": "اسم المستشفى",
  "totalBeds": 100,
  "totalDoctors": 50,
  "totalNurses": 80,
  "clinicsCount": 8,
  "specializations": 5,
  "doctorsAcrossClinic": 45
}
```

---

## 🏨 API العيادات

### إنشاء عيادة
```
POST /api/clinics

{
  "name": "عيادة الأسنان",
  "email": "clinic@hospital.com",
  "phone": "+966501234567",
  "specialization": "أسنان",
  "totalDoctors": 5,
  "totalStaff": 8,
  "consultingRooms": 4,
  "operatingTheatres": 1,
  "capacity": 20,
  "status": "active",
  "hospital": "hospital_id",
  "address": { ...address }
}

Response: 201 Created
```

### جلب كل العيادات
```
GET /api/clinics?search=&specialization=أسنان&status=active

Response: 200 OK
{
  "total": 8,
  "clinics": [ ... ]
}
```

### إضافة طبيب للعيادة
```
POST /api/clinics/:id/doctors

{
  "doctorId": "doctor_id"
}

Response: 200 OK
```

### إحصائيات العيادة
```
GET /api/clinics/:id/stats

Response: 200 OK
{
  "name": "عيادة الأسنان",
  "specialization": "أسنان",
  "totalDoctors": 5,
  "totalStaff": 8,
  "consultingRooms": 4,
  "operatingTheatres": 1,
  "capacity": 20
}
```

---

## 👨‍⚕️ API الأطباء

### إنشاء طبيب
```
POST /api/doctors

{
  "firstName": "محمد",
  "lastName": "أحمد",
  "email": "doctor@email.com",
  "phone": "+966501234567",
  "specialization": "عام",
  "experience": 10,
  "consultationFee": 150,
  "license": {
    "number": "LIC-DOC-001",
    "issueDate": "2015-01-01",
    "expiryDate": "2025-12-31"
  },
  "qualification": {
    "degree": "MBBS",
    "university": "جامعة الملك سعود",
    "graduationYear": 2015
  },
  "status": "active"
}

Response: 201 Created
```

### جلب الأطباء
```
GET /api/doctors?search=&specialization=عام&status=active&rating=4

Response: 200 OK
{
  "total": 25,
  "doctors": [ ... ]
}
```

### تحديث أوقات الطبيب
```
PATCH /api/doctors/:id/availability

{
  "availability": {
    "monday": { "available": true, "from": "09:00", "to": "17:00" },
    "tuesday": { "available": true, "from": "09:00", "to": "17:00" },
    ...
  }
}

Response: 200 OK
```

### إضافة تقييم للطبيب
```
PATCH /api/doctors/:id/rating

{
  "rating": 4.5,
  "review": "طبيب ممتاز وودود"
}

Response: 200 OK
```

### جلب أطباء حسب التخصص
```
GET /api/doctors/specialization/جراحة

Response: 200 OK
{
  "specialization": "جراحة",
  "total": 10,
  "doctors": [ ... ]
}
```

---

## 📅 API المواعيد

### حجز موعد جديد
```
POST /api/appointments

{
  "patient": {
    "name": "اسم المريض",
    "email": "patient@email.com",
    "phone": "+966501234567",
    "age": 35,
    "gender": "ذكر"
  },
  "doctor": "doctor_id",
  "clinic": "clinic_id",
  "appointmentDate": "2024-02-20T14:30:00",
  "timeSlot": {
    "startTime": "14:30",
    "endTime": "14:45"
  },
  "consultationType": "in-person",
  "symptoms": "صداع ودوار من 3 أيام"
}

Response: 201 Created
{
  "message": "Appointment created successfully",
  "appointment": {
    "appointmentNumber": "APT-1234567890-1",
    ...
  }
}
```

### جلب كل المواعيد
```
GET /api/appointments?search=&status=scheduled&doctor=&clinic=&dateFrom=&dateTo=

Response: 200 OK
{
  "total": 50,
  "appointments": [ ... ]
}
```

### تحديث حالة الموعد
```
PATCH /api/appointments/:id/status

{
  "status": "confirmed"
}

Response: 200 OK
```

### إكمال موعد مع التشخيص
```
PATCH /api/appointments/:id/complete

{
  "diagnosis": "التهاب الجيوب الأنفية",
  "prescription": "مضاد حيوي وخافض حرارة",
  "followUpDate": "2024-02-27T10:00:00"
}

Response: 200 OK
```

### إلغاء موعد
```
PATCH /api/appointments/:id/cancel

Response: 200 OK
{ "message": "Appointment cancelled successfully" }
```

### إحصائيات المواعيد
```
GET /api/appointments/stats

Response: 200 OK
{
  "totalAppointments": 150,
  "completedAppointments": 120,
  "cancelledAppointments": 15,
  "pendingAppointments": 15,
  "completionRate": "80.00"
}
```

### جلب مواعيد الطبيب
```
GET /api/appointments/doctor/:doctorId?status=&dateFrom=&dateTo=

Response: 200 OK
{
  "doctorId": "...",
  "total": 20,
  "appointments": [ ... ]
}
```

---

## Status Codes

| Code | الوصف |
|------|-------|
| 200 | OK - نجحت العملية |
| 201 | Created - تم إنشاء موارد جديدة |
| 400 | Bad Request - بيانات غير صحيحة |
| 401 | Unauthorized - لم تسجل دخولك |
| 403 | Forbidden - لا توجد صلاحيات |
| 404 | Not Found - لم يتم العثور على المورد |
| 500 | Server Error - خطأ في الخادم |

---

## Error Response

```json
{
  "message": "وصف الخطأ",
  "error": "تفاصيل الخطأ (في الإنتاج قد لا يكون مرئياً)"
}
```

---

## Query Parameters الشائعة

| المعامل | الوصف |
|--------|-------|
| search | البحث بالاسم أو البيانات ذات الصلة |
| status | الحالة (active, inactive, suspended, completed, cancelled) |
| specialization | التخصص الطبي |
| hospital | معرف المستشفى |
| clinic | معرف العيادة |
| doctor | معرف الطبيب |
| dateFrom | تاريخ البداية |
| dateTo | تاريخ النهاية |
| page | رقم الصفحة (للـ pagination) |
| limit | عدد النتائج لكل صفحة |

---

## Examples using cURL

### إنشاء مستشفى
```bash
curl -X POST http://localhost:5000/api/hospitals \
  -H "Authorization: Bearer TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "المستشفى العام",
    "email": "hospital@example.com",
    "phone": "+966501234567",
    "licenseNumber": "LIC-001"
  }'
```

### جلب المستشفيات
```bash
curl http://localhost:5000/api/hospitals?search=عام \
  -H "Authorization: Bearer TOKEN"
```

### تحديث طبيب
```bash
curl -X PUT http://localhost:5000/api/doctors/doctor_id \
  -H "Authorization: Bearer TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "consultationFee": 200
  }'
```

---

## Rate Limiting

- حد أقصى: 100 طلب لكل دقيقة
- تنبيه: عند 80 طلب
- محظور: بعد 100 طلب

---

**آخر تحديث:** 17 فبراير 2026
**الإصدار:** 1.0.0
