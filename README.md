# FishBoxx WebApp

ระบบ Web Application สำหรับโครงการ **FishBoxx — Smart Aquarium Health Assessment System**

## 1. Project Structure

```text
FishBoxx_WebApp/
├── backend/              # NestJS + Prisma
├── frontend/             # React + Vite + TypeScript
├── docker-compose.yml    # PostgreSQL
├── .env.example         # Root environment template
├── .gitignore
└── README.md
```

> AI/CV Service และ IoT Service จะถูกพัฒนาแยกจาก Backend และยังไม่รวมอยู่ใน setup ปัจจุบัน

---

## 2. Requirements

ติดตั้งเครื่องมือเหล่านี้ก่อนเริ่มต้น:

* Node.js 24.x
* npm
* Docker Desktop
* Git

ตรวจสอบเวอร์ชัน:

```bash
node -v
npm -v
docker --version
git --version
```

---

## 3. Clone Project

```bash
git clone <repository-url>
cd FishBoxx_WebApp
```

---

## 4. Environment Setup

โปรเจกต์ใช้ Environment แยกตามส่วนของระบบ

```text
Root
├── .env
├── backend/.env
└── frontend/.env
```

ไฟล์ `.env` เป็น configuration เฉพาะเครื่องและ **ห้าม commit เข้า Git**

### 4.1 Root Environment

จาก Root:

```bash
cp .env.example .env
```

บน Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

ตัวอย่าง:

```env
POSTGRES_DB=FishBoxx_DB
POSTGRES_USER=postgres
POSTGRES_PASSWORD=postgres
POSTGRES_PORT=5432
```

### 4.2 Backend Environment

เข้า Backend:

```bash
cd backend
```

สร้าง `.env`:

```bash
cp .env.example .env
```

บน Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

ตั้งค่า:

```env
DATABASE_URL="postgresql://postgres:postgres@localhost:5432/FishBoxx_DB?schema=public"
```

จากนั้นกลับ Root:

```bash
cd ..
```

### 4.3 Frontend Environment

เข้า Frontend:

```bash
cd frontend
```

สร้าง `.env`:

```bash
cp .env.example .env
```

บน Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

ตั้งค่า:

```env
VITE_API_BASE_URL=http://localhost:3000/api
```

จากนั้นกลับ Root:

```bash
cd ..
```

---

## 5. Start PostgreSQL

จาก Root ของโปรเจกต์:

```bash
docker compose up -d
```

ตรวจสอบ:

```bash
docker compose ps
```

ควรเห็น PostgreSQL container ทำงานอยู่

หยุด PostgreSQL:

```bash
docker compose down
```

---

## 6. Backend Setup

เข้า Backend:

```bash
cd backend
```

ติดตั้ง dependencies:

```bash
npm install
```

Generate Prisma Client:

```bash
npx prisma generate
```

ตรวจสอบ migration:

```bash
npx prisma migrate status
```

สำหรับ Development ให้ apply migration:

```bash
npx prisma migrate dev
```

เริ่ม Backend:

```bash
npm run start:dev
```

Backend:

```text
http://localhost:3000
```

Health Check:

```text
http://localhost:3000/api/health
```

---

## 7. Frontend Setup

เปิด Terminal ใหม่ แล้วเข้า:

```bash
cd frontend
```

ติดตั้ง dependencies:

```bash
npm install
```

เริ่ม Development Server:

```bash
npm run dev
```

Frontend:

```text
http://localhost:5173
```

---

## 8. Development Workflow

โดยปกติให้เปิด 3 ส่วน:

### Terminal 1 — PostgreSQL

จาก Root:

```bash
docker compose up -d
```

### Terminal 2 — Backend

```bash
cd backend
npm run start:dev
```

### Terminal 3 — Frontend

```bash
cd frontend
npm run dev
```

Architecture ปัจจุบัน:

```text
Frontend
http://localhost:5173
        │
        ▼
Backend API
http://localhost:3000/api
        │
        ▼
PostgreSQL
localhost:5432
```

---

## 9. Database Commands

ตรวจสอบ migration:

```bash
cd backend
npx prisma migrate status
```

สร้างและ apply migration ระหว่าง Development:

```bash
npx prisma migrate dev
```

Generate Prisma Client:

```bash
npx prisma generate
```

เปิด Prisma Studio:

```bash
npx prisma studio
```

> Database schema ต้องเปลี่ยนผ่าน Prisma Migration ไม่ควรแก้ Database โดยตรง

---

## 10. Build

### Backend

```bash
cd backend
npm run build
```

### Frontend

```bash
cd frontend
npm run build
```

---

## 11. Code Quality

### Backend

```bash
cd backend

npx tsc --noEmit
npm run lint
```

### Frontend

```bash
cd frontend

npx tsc --noEmit
npm run lint
```

---

## 12. Important Rules

* ห้าม commit `.env`
* ห้าม commit `node_modules/`
* ห้าม commit `dist/`
* ห้าม commit generated Prisma Client
* ใช้ `.env.example` เป็น Environment template
* Database schema ต้องเปลี่ยนผ่าน Prisma Migration
* หลีกเลี่ยง Hard-coded configuration
* ติดตั้ง dependencies ผ่าน `package.json`
* Commit `package-lock.json` เพื่อให้ทีมใช้ dependency version เดียวกัน
* โครงสร้าง Folder ที่มี `.gitkeep` สามารถ commit ได้ เพื่อรักษาโครงสร้างโปรเจกต์สำหรับทีม
* Bruno API collection จะจัดทำแยกภายหลัง
* AI/CV Service และ IoT Service จะพัฒนาแยกจาก Backend

---

## 13. Project Architecture

### Backend

```text
backend/src/
├── common/
│   ├── constants/
│   ├── filters/
│   └── interceptors/
│
├── config/
├── health/
├── modules/
│   ├── aquariums/
│   ├── assessments/
│   ├── auth/
│   ├── devices/
│   ├── parameters/
│   ├── recommendations/
│   ├── species/
│   ├── users/
│   ├── videos/
│   └── water-quality/
│
└── prisma/
```

### Frontend

```text
frontend/src/
├── assets/
├── components/
├── config/
├── features/
├── hooks/
├── layouts/
├── pages/
├── services/
├── types/
└── utils/
```

### Future Services

```text
FishBoxx_WebApp/
├── backend/
├── frontend/
├── ai-service/       # Future: Computer Vision
└── iot-service/      # Future: ESP32 / IoT
```

> `ai-service` และ `iot-service` ยังไม่ถูกสร้างใน setup ปัจจุบัน

---

## 14. Troubleshooting

### PostgreSQL Port ถูกใช้งาน

ตรวจสอบ:

```powershell
netstat -ano | findstr :5432
```

หากมี PostgreSQL ตัวอื่นใช้งาน Port `5432` อยู่ ให้หยุดตัวที่ชน Port หรือเปลี่ยน `POSTGRES_PORT` ใน Root `.env`

### Prisma Authentication Failed

ตรวจสอบว่า:

```text
Root .env

POSTGRES_USER
POSTGRES_PASSWORD
POSTGRES_DB
POSTGRES_PORT
```

สอดคล้องกับ:

```text
backend/.env

DATABASE_URL
```

หากเป็น Development Environment ใหม่และสามารถลบ Database ได้:

```bash
docker compose down -v
docker compose up -d
```

จากนั้น:

```bash
cd backend
npx prisma migrate dev
```

> `docker compose down -v` จะลบ PostgreSQL volume และข้อมูลใน Database

---

## 15. Current Stack

### Frontend

* React
* TypeScript
* Vite
* ESLint

### Backend

* Node.js
* NestJS
* TypeScript
* Prisma
* PostgreSQL

### Infrastructure

* Docker
* Docker Compose

### Testing / API

* Jest
* Supertest
* Bruno — จะจัดทำภายหลัง

### Future Services

* Python Computer Vision Service
* IoT / ESP32 Service

---

## 16. First-Time Setup Checklist

สำหรับสมาชิกทีมที่ Clone โปรเจกต์ครั้งแรก:

```text
1. Clone repository
2. ตรวจสอบ Node.js / npm / Docker / Git
3. สร้าง Root .env จาก .env.example
4. สร้าง backend/.env จาก backend/.env.example
5. สร้าง frontend/.env จาก frontend/.env.example
6. docker compose up -d
7. cd backend && npm install
8. npx prisma generate
9. npx prisma migrate dev
10. npm run start:dev
11. เปิด Terminal ใหม่
12. cd frontend && npm install
13. npm run dev
```

หลังจาก setup เสร็จ:

```text
Frontend  → http://localhost:5173
Backend   → http://localhost:3000
Health    → http://localhost:3000/api/health
Database  → localhost:5432
```

จากนั้นสมาชิกทีมสามารถเริ่มพัฒนา Feature ได้ทันที