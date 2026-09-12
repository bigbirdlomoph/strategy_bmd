---
name: bmd-allocation
description: >-
  องค์ความรู้และคู่มือมาตรฐานสำหรับกระบวนการจัดสรรงบประมาณ (Budget Allocation)
  ในระบบ BMD LOEI สำนักงานสาธารณสุขจังหวัดเลย ครอบคลุมการจัดสรรต้นปี, การโอนงบเพิ่มระหว่างปี,
  การจัดสรรงบประมาณรายอำเภอ 14 อำเภอ, โครงสร้างตารางฐานข้อมูล และลอจิกการคำนวณทางการเงิน
---

# คู่มือและมาตรฐานกระบวนการจัดสรรงบประมาณ (Budget Allocation) - ระบบ BMD LOEI

เอกสาร Skill นี้สรุปข้อกำหนด ลอจิกทางบัญชี/การเงิน โครงสร้างฐานข้อมูล และแนวทางการพัฒนาสำหรับกระบวนการ **การจัดสรรงบประมาณ (Budget Allocation)** ของระบบบริหารจัดการแผนงานโครงการและงบประมาณ สำนักงานสาธารณสุขจังหวัดเลย (**BMD LOEI**)

---

## 🎯 1. ภาพรวมและวัตถุประสงค์ (Overview & Objectives)

การจัดสรรงบประมาณในระบบ BMD LOEI แบ่งออกเป็น 2 ระดับหลัก:
1. **การจัดสรรงบประมาณเข้าโครงการ/กิจกรรม (Project/Activity Allocation)**:
   - **จัดสรรต้นปี (Initial Allocation)**: ยอดงบประมาณที่ได้รับอนุมัติตามแผนปฏิบัติการประจำปี (`approved_plan_budget`)
   - **จัดสรร/โอนงบเพิ่มเติมระหว่างปี (Supplemental Allocation/Transfer)**: การโอนจัดสรรงบประมาณเพิ่มเติมเข้าโครงการระหว่างปีงบประมาณ มีการออกเลขที่หนังสืออนุมัติจัดสรร (`t_allocate`)
2. **การจัดสรรงบประมาณลงพื้นที่รายอำเภอ (District Allocation)**:
   - การกระจายสัดส่วนยอดงบประมาณจัดสรรลงสู่พื้นที่ 14 อำเภอในจังหวัดเลย (`t_project_district_allocation`)

---

## 📊 2. โครงสร้างตารางฐานข้อมูลที่เกี่ยวข้อง (Database Schema)

### 2.1 ตาราง `m_actionplan` (แผนปฏิบัติการ/กิจกรรมหลัก)
* `id` : UUID (Primary Key)
* `approved_plan_budget` : ยอดงบประมาณตามแผนอนุมัติแรกเริ่ม (บาท)
* `approved_budget` : ยอดงบประมาณจัดสรรจริงสุทธิ (บาท) = `approved_plan_budget + SUM(t_allocate.allocated_amount)`
* `spent` : ยอดเบิกจ่ายสะสม (บาท)
* `loan` : ยอดเงินยืมสำรองจ่ายคงค้าง (บาท)

### 2.2 ตาราง `t_allocate` (ธุรกรรมการจัดสรร/โอนงบประมาณเพิ่มเติม)
* `id` : UUID (Primary Key)
* `m_actionplan_id` : UUID (Foreign Key -> `m_actionplan.id`)
* `allocation_date` : DATE (วันที่อนุมัติจัดสรร)
* `allocated_amount` : NUMERIC(15,2) (จำนวนเงินจัดสรรเพิ่มเติม)
* `document_no` : VARCHAR(100) (เลขที่หนังสืออนุมัติจัดสรร เช่น `ลย 0032.022/555`)
* `remark` : TEXT (หมายเหตุ)

### 2.3 ตาราง `t_project_district_allocation` (การจัดสรรรายอำเภอ 14 อำเภอ)
* `id` : UUID (Primary Key)
* `m_actionplan_id` : UUID (Foreign Key -> `m_actionplan.id`)
* `district` : VARCHAR(100) (ชื่ออำเภอ เช่น `เมืองเลย`, `วังสะพุง`, `เชียงคาน`, ฯลฯ)
* `allocated_amount` : NUMERIC(15,2) (ยอดเงินจัดสรรให้อำเภอนั้น)
* `remark` : TEXT (หมายเหตุ)

---

## 🧮 3. กฎและลอจิกทางการเงิน (Financial Business Logic)

1. **สูตรการคำนวณงบจัดสรรสุทธิ**:
   $$\text{approved\_budget} = \text{approved\_plan\_budget} + \sum \text{t\_allocate.allocated\_amount}$$
2. **สูตรการคำนวณงบคงเหลือจัดสรร**:
   $$\text{remaining\_budget} = \text{approved\_budget} - \text{spent} - \text{loan}$$
3. **การตรวจสอบยอดจัดสรรรายอำเภอ**:
   - ผลรวมของยอดจัดสรร 14 อำเภอใน `t_project_district_allocation` ต้องไม่เกินยอดจัดสรรสุทธิ `approved_budget` ของโครงการ/กิจกรรมนั้น
   - รายชื่อ 14 อำเภอมาตรฐาน: *เมืองเลย, วังสะพุง, เชียงคาน, ด่านซ้าย, ภูเรือ, ท่าลี่, ภูกระดึง, ปากชม, นาแห้ว, ภูหลวง, ผาขาว, เอราวัณ, หนองหิน, นาด้วง*

---

## 📋 4. กฎการแสดงผลตารางธุรกรรม (Transaction Table & UI Rules)

ตามกฎเหล็กของระบบ (.agents/AGENTS.md ข้อ 8):
1. **การเรียงลำดับ (Sorting)**: ตารางประวัติธุรกรรมการจัดสรรทุกหน้าต้องเรียงลำดับจากวันที่ล่าสุดไปหาวันที่เก่าสุดเสมอ (`allocation_date DESC, created_at DESC`)
2. **โครงสร้างการแสดงผล (Compact Hierarchy)**:
   - แสดง Badge `[ลำดับโครงการ]` (เช่น `[29]`), ประเภทงบ และแหล่งงบประมาณ ไว้เหนือชื่อโครงการ
   - แสดงชื่อโครงการหลักเป็นตัวหนา
   - แสดงชื่อกิจกรรมหลักและกิจกรรมย่อย (เยื้องหรือแสดงใต้ชื่อโครงการ)

---

## 💻 5. ฟังก์ชันสำคัญในโค้ด (Code Reference)

* **Backend (`Code.gs`)**:
  - `allocateBudget(formData)` : บันทึกธุรกรรมจัดสรรงบประมาณลงตาราง `t_allocate` และอัปเดตยอด `approved_budget` ใน `m_actionplan`
  - `saveDistrictAllocations(projectId, allocations)` : บันทึกสัดส่วนงบจัดสรร 14 อำเภอลง `t_project_district_allocation`
  - `getDistrictAllocations(projectId)` : ดึงข้อมูลการจัดสรร 14 อำเภอ
* **Frontend (`js.html`)**:
  - `renderAllocatePage(container)` : เรนเดอร์หน้าจอระบบจัดสรรงบประมาณ
  - `submitAllocateForm()` : ตรวจสอบและส่งฟอร์มจัดสรรงบประมาณ
  - `openDistrictAllocationModal(planId)` : เปิดหน้าต่างจัดสรรงบประมาณรายอำเภอ
