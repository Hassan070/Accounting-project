version: api/v1.0.0
last_updated: 2026-02-17

## منصة SOLOU - API Documentation

### Authentication

#### POST /api/auth/register
إنشاء حساب جديد
```json
Request:
{
  "firstName": "أحمد",
  "lastName": "محمد",
  "email": "ahmed@example.com",
  "password": "password123",
  "organizationName": "شركة النور"
}

Response:
{
  "message": "User registered successfully",
  "token": "jwt_token",
  "user": {
    "id": "user_id",
    "firstName": "أحمد",
    "lastName": "محمد",
    "email": "ahmed@example.com"
  }
}
```

#### POST /api/auth/login
تسجيل الدخول
```json
Request:
{
  "email": "ahmed@example.com",
  "password": "password123"
}

Response:
{
  "message": "Logged in successfully",
  "token": "jwt_token",
  "user": { ... }
}
```

### Projects

#### POST /api/projects
إنشاء مشروع جديد
```json
Request Headers:
{
  "Authorization": "Bearer token"
}

Request Body:
{
  "name": "اسم المشروع",
  "description": "وصف المشروع",
  "budget": 10000,
  "priority": "high"
}
```

#### GET /api/projects
الحصول على جميع المشاريع

#### GET /api/projects/:id
الحصول على تفاصيل مشروع

#### PUT /api/projects/:id
تحديث المشروع

#### DELETE /api/projects/:id
حذف المشروع

### Tasks

#### POST /api/tasks
إنشاء مهمة

#### GET /api/tasks
الحصول على المهام (supports filters: status, priority, project)

#### PUT /api/tasks/:id
تحديث المهمة

#### POST /api/tasks/:id/assign
تعيين المهمة

### Invoices

#### POST /api/invoices
إنشاء فاتورة

#### GET /api/invoices
الحصول على الفواتير

#### POST /api/invoices/:id/mark-paid
تحديد الفاتورة كمدفوعة

### Inventory

#### POST /api/inventory
إضافة منتج

#### GET /api/inventory
الحصول على المنتجات

#### PATCH /api/inventory/:id/stock
تحديث المخزون

## Response Formats

### Success Response
```json
{
  "message": "Operation successful",
  "data": { ... }
}
```

### Error Response
```json
{
  "message": "Error message",
  "error": "detailed error info"
}
```

## Status Codes
- 200: OK
- 201: Created
- 400: Bad Request
- 401: Unauthorized
- 404: Not Found
- 500: Server Error
