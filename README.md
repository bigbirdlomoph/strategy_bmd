# BMD LOEI - Budget Management Dashboard
> **ระบบติดตาม ตรวจสอบ และบริหารจัดการเสนอโครงการ**  
> สำนักงานสาธารณสุขจังหวัดเลย (Strategy Loei MOPH) | เวอร์ชั่น 1.2.0

---

## 📌 บทนำและภาพรวมของระบบ (Overview)
**BMD LOEI** เป็นระบบสารสนเทศสำหรับการบริหารจัดการ แผนปฏิบัติการ โครงการ กิจกรรม และการกำกับติดตามวินัยการเงินการคลังของสำนักงานสาธารณสุขจังหวัดเลย ออกแบบมาเพื่อเพิ่มประสิทธิภาพ ความโปร่งใส และความรวดเร็วในการติดตามผลการใช้จ่ายงบประมาณ ทั้งงบกระทรวงสาธารณสุข (สป.สธ.) และงบเงินบำรุง/เงินนอก สป. ครอบคลุมการดำเนินงานในระดับจังหวัดและพื้นที่ 14 อำเภอ

---

## ✨ ฟังก์ชันและความสามารถหลัก (Core Capabilities)

1. **การบริหารจัดการแผนปฏิบัติการ (Action Plan Management)**
   - รองรับโครงสร้างข้อมูล 17 คอลัมน์ (A ถึง Q) ตามมาตรฐานไฟล์ Template BMD_Import_Template-2570.xlsx
   - ระบบจัดกลุ่มกิจกรรมหลักและกิจกรรมย่อย พร้อมสรุปผลรวมงบประมาณรายกิจกรรมหลัก
   - การนำเข้าข้อมูลชุดใหญ่จากไฟล์ Excel (Bulk Excel Import) และการเพิ่ม/แก้ไขทีละโครงการผ่านหน้าเว็บ

2. **ระบบธุรกรรมการเงินและกำกับวินัยทางบัญชี (Financial Transactions)**
   - **การจัดสรรงบประมาณ (Allocation)**: บันทึกประวัติการแจ้งจัดสรร/โอนงบประมาณเพิ่มเติม
   - **การเบิกจ่ายงบประมาณ (Disbursement)**: ตรวจสอบยอดเงินคงเหลือสุทธิก่อนเบิก และคำนวณยอดเบิกสะสมแบบ Atomic
   - **สัญญาเงินยืมและล้างหนี้ (Loan & Clearing)**: ติดตามอายุสัญญาเงินยืม 30 วัน, บันทึกการใช้จ่ายจริง และการส่งคืนเงินสดคงเหลือ
   - **การพิมพ์ใบปะหน้าเบิกจ่าย (Printable A4 Cover Sheet)**: ขนาดตราครุฑมาตรฐานราชการ 1.5 cm พร้อมระบบ Checklist เอกสาร

3. **การกำกับติดตามงบประมาณลงพื้นที่ 14 อำเภอ (Area Budget Governance)**
   - จัดสรรงบประมาณระบุรายอำเภอ 14 อำเภอในจังหวัดเลย
   - หน้าจอ Executive Area Cockpit จัดอันดับผลการเบิกจ่าย (Top Performers & Focus Watchlist)
   - Zero Disbursement Alert ไฮไลต์เตือนโครงการที่ยังไม่มีการเบิกจ่ายในพื้นที่

4. **การบริหารจัดการระบบและความปลอดภัย (System & Data Governance)**
   - **ระบบสำรองและกู้คืนฐานข้อมูล (Database Backup & Restore Center)**: ส่งออกและกู้คืนฐานข้อมูลทั้ง 19 ตารางผ่านหน้าเว็บ UI ในรูปแบบไฟล์ .sql มาตรฐาน
   - **ระบบรีเซ็ตข้อมูลเปิดใช้งานจริง (Production Launch Reset)**: ล้างข้อมูลโครงการและธุรกรรมทดสอบทั้งหมด พร้อมเริ่มปีงบประมาณ พ.ศ. 2570 โดยคง Master Data และผู้ใช้งานไว้ 100%
   - **ระบบตรวจสอบสิทธิ์ 2 ระดับ**: Google Account Whitelist (sys_users) กำหนดสิทธิ์ Admin / Editor / Executive

---

## 🏗️ สถาปัตยกรรมทางเทคนิค (Technical Architecture)

`
[ Client Browser ]
        │  HTML5 / Tailwind CSS / FontAwesome 6 / Canvas-Confetti
        ▼
[ Google Apps Script (GAS) Web App ]  <─── CacheService (Server Caching)
        │  Backend Controller (Code.gs)
        ▼  REST API (UrlFetchApp HTTPS)
[ Supabase Cloud (PostgreSQL) ]
        │  3NF Relational Tables & Views
        ├── Master Lookups (c_department, c_plan, c_budget_type, c_source, ...)
        ├── Action Plans (m_actionplan, t_project_district_allocation)
        └── Transactions (t_allocate, t_disbursement, t_loan, log_refunded_budget)
`

---

## 📁 โครงสร้างไฟล์ในโครงการ (Project Structure)

| ไฟล์ / โฟลเดอร์ | หน้าที่และความรับผิดชอบ |
| :--- | :--- |
| Code.gs | Backend Controller, Supabase REST API Service, CacheService และฟังก์ชัน API |
| Index.html | โครงสร้างหลักของหน้าเว็บ (Layout, Sidebar, Modals, Components) |
| js.html | Frontend Controller, Event Listeners, State Management, UI Renderers |
| eport.html | หน้าจอรายงานสรุปผู้บริหาร และรายงานความก้าวหน้าโครงการ (Timeline & Monthly Calendar) |
| css.html | สไตล์ CSS เสริม, ฟอนต์สารบรรณ/อนุพันธ์/ใบบัว และ Print Layout (A4 ครุฑ 1.5 cm) |
| ppsscript.json | Manifest การตั้งค่า Google Apps Script Runtime & Libraries |
| DATA_DICTIONARY.md | พจนานุกรมข้อมูล (Data Dictionary Specification) ครอบคลุม 19 ตารางและลอจิกบัญชี |
| production_reset_2570.sql | สคริปต์ SQL สำหรับรีเซ็ตฐานข้อมูลเพื่อเริ่มปีงบประมาณ 2570 บน Supabase |
| .clasp.json | การตั้งค่าเชื่อมต่อ Google Apps Script ผ่าน Google Clasp CLI |
| .agents/ | องค์ความรู้ ทักษะ (Skills) และกฎระเบียบของระบบ (AGENTS.md) |

---

## 🚀 ขั้นตอนการนำขึ้นระบบ (Deployment Guide)

### 1. ทดสอบบนสภาพแวดล้อมทดสอบ (/dev)
```bash
npx clasp push --force
```
- **Development Web App URL**: [https://script.google.com/macros/s/AKfycbzN_5y_ssQlvDanpWJEcK8PRXFXIT-kcUzkLCjq5_E1/dev](https://script.google.com/macros/s/AKfycbzN_5y_ssQlvDanpWJEcK8PRXFXIT-kcUzkLCjq5_E1/dev)
- **Deployment ID (@HEAD)**: `AKfycbzN_5y_ssQlvDanpWJEcK8PRXFXIT-kcUzkLCjq5_E1`

### 2. นำขึ้นใช้งานจริงบนระบบงานหลัก (/exec)
สามารถอัปเดตเวอร์ชัน Production ผ่าน Clasp CLI ได้โดยตรง:
```bash
# สร้าง Version ใหม่บน Apps Script
npx clasp version "v1.4.0 - คำอธิบายเวอร์ชัน"

# Deploy เข้าสู่ Production Deployment ID เดิม
npx clasp deploy -i AKfycbwAU-4jpU7AJmXARSrgU4DwoK8tdp1ueBJtGdy8Q5T2-99nyg1Z6A4DjxhfZuCXRVC4GA -V <VERSION_NUMBER> -d "คำอธิบาย"
```

- **Production Portal URL (Netlify Short Link)**: [https://bmd-loei.netlify.app](https://bmd-loei.netlify.app)
- **Production Web App URL (GAS Direct)**: [https://script.google.com/macros/s/AKfycbwAU-4jpU7AJmXARSrgU4DwoK8tdp1ueBJtGdy8Q5T2-99nyg1Z6A4DjxhfZuCXRVC4GA/exec](https://script.google.com/macros/s/AKfycbwAU-4jpU7AJmXARSrgU4DwoK8tdp1ueBJtGdy8Q5T2-99nyg1Z6A4DjxhfZuCXRVC4GA/exec)
- **Deployment ID**: `AKfycbwAU-4jpU7AJmXARSrgU4DwoK8tdp1ueBJtGdy8Q5T2-99nyg1Z6A4DjxhfZuCXRVC4GA`

---

## 👥 ลิขสิทธิ์และทีมพัฒนา
- **กลุ่มงานพัฒนายุทธศาสตร์สาธารณสุข สำนักงานสาธารณสุขจังหวัดเลย**
- อำเภอเมืองเลย จังหวัดเลย 42000
