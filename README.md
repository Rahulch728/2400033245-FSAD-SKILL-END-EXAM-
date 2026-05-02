# 🧾 Invoice Management System
**KLEF University · FSAD End Exam**  
Package: `com.klef.fsad.exam` | Database: `fsadendexam`

---

## 📁 Project Structure

```
invoice-project/
├── backend/                        ← Spring Boot Application
│   ├── pom.xml
│   └── src/main/
│       ├── java/com/klef/fsad/exam/
│       │   ├── InvoiceApplication.java       ← Main class
│       │   ├── model/
│       │   │   └── Invoice.java              ← JPA Entity
│       │   ├── repository/
│       │   │   └── InvoiceRepository.java    ← Spring Data JPA
│       │   ├── service/
│       │   │   ├── InvoiceService.java       ← Interface
│       │   │   └── InvoiceServiceImpl.java   ← Implementation
│       │   └── controller/
│       │       └── InvoiceController.java    ← REST Controller
│       └── resources/
│           └── application.properties        ← DB config
│
├── frontend/
│   ├── index.html                  ← Single-page UI (plain HTML/JS)
│   └── README.md
│
└── database/
    ├── schema.sql                  ← MySQL DDL + seed data
    └── README.md
```

---

## ⚙️ Prerequisites

| Tool | Version |
|------|---------|
| Java | 17+ |
| Maven | 3.8+ |
| MySQL | 8.x |
| Spring Boot | 3.2.4 |
| Postman | Any recent |

---

## 🚀 Setup & Run

### Step 1 — Database
```bash
mysql -u root -p < database/schema.sql
```
Or run the contents of `database/schema.sql` in MySQL Workbench.

### Step 2 — Configure credentials
Edit `backend/src/main/resources/application.properties`:
```properties
spring.datasource.username=root      # your MySQL user
spring.datasource.password=root      # your MySQL password
```

### Step 3 — Build & Run
```bash
cd backend
mvn clean install
mvn spring-boot:run
```
Server starts at **http://localhost:8080**

### Step 4 — Frontend
Open `frontend/index.html` in any browser.

---

## 🔌 REST API Reference

### Base URL
```
http://localhost:8080/api/invoices
```

### 1. Add Invoice — POST
```
POST /api/invoices/add
Content-Type: application/json
```
**Request Body:**
```json
{
  "invoiceId": 2001,
  "name": "Ravi Kumar",
  "date": "2024-06-15",
  "status": "PENDING",
  "customerEmail": "ravi@example.com",
  "amount": 18500.00,
  "description": "Cloud Infrastructure Setup"
}
```
> ⚠️ `invoiceId` is **mandatory** and must be unique. The application will reject null or duplicate IDs.

**Response (201 Created):**
```
Invoice added successfully with ID: 2001
```

---

### 2. Get All Invoices — GET
```
GET /api/invoices/all
```
**Response (200 OK):**
```json
[
  {
    "invoiceId": 1001,
    "name": "Ravi Kumar",
    "date": "2024-03-01",
    "status": "PAID",
    "customerEmail": "ravi@example.com",
    "amount": 15000.0,
    "description": "Web Development Services"
  },
  ...
]
```

---

### 3. Get Invoice by ID — GET
```
GET /api/invoices/{id}
```
Example: `GET /api/invoices/1001`

---

### 4. Get Invoices by Status — GET
```
GET /api/invoices/status/{status}
```
Example: `GET /api/invoices/status/PAID`

Valid status values: `DRAFT`, `PENDING`, `PAID`, `CANCELLED`

---

## 🧪 Postman Testing Guide

### Import Collection (manual steps)
1. Open Postman → **New Collection** → name it `Invoice Management`.
2. Add the requests below.

### Request 1 – Add Invoice (POST)
| Field | Value |
|-------|-------|
| Method | `POST` |
| URL | `http://localhost:8080/api/invoices/add` |
| Body | raw → JSON |

```json
{
  "invoiceId": 3001,
  "name": "Test Customer",
  "date": "2024-07-01",
  "status": "PENDING",
  "customerEmail": "test@klef.ac.in",
  "amount": 9999.99,
  "description": "Exam Test Invoice"
}
```

### Request 2 – Get All Invoices (GET)
| Field | Value |
|-------|-------|
| Method | `GET` |
| URL | `http://localhost:8080/api/invoices/all` |

### Request 3 – Get by ID (GET)
| Field | Value |
|-------|-------|
| Method | `GET` |
| URL | `http://localhost:8080/api/invoices/3001` |

### Request 4 – Get by Status (GET)
| Field | Value |
|-------|-------|
| Method | `GET` |
| URL | `http://localhost:8080/api/invoices/status/PENDING` |

---

## 🗂️ Invoice Entity Fields

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| invoiceId | Long | ✅ Yes | Must be provided manually (no auto-generate) |
| name | String | ✅ Yes | Customer / company name |
| date | LocalDate | ✅ Yes | Format: `YYYY-MM-DD` |
| status | String | ✅ Yes | DRAFT / PENDING / PAID / CANCELLED |
| customerEmail | String | No | |
| amount | Double | No | Decimal value |
| description | String | No | Max 255 characters |

---

## 👤 Author
KLEF University – FSAD End Examination
