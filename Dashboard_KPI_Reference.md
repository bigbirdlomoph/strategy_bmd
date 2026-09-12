# เอกสารอ้างอิง: เงื่อนไขและสูตรการคำนวณ KPI Cards และ Executive Summary (Dashboard KPI Reference)

เอกสารฉบับนี้จัดทำขึ้นโดย **Jarvis** เพื่อเป็นเอกสารอ้างอิงมาตรฐาน (Standard Reference Specification) สำหรับตรรกะการคำนวณและเงื่อนไขการกรองข้อมูลของ:
1. **KPI Cards ทั้ง 5 ใบในหน้าหลัก (Home / Dashboard)**
2. **ตารางสรุปรายละเอียดจำแนกตามแหล่งเงินงบประมาณในหน้า Executive Summary (ผู้บริหาร)**

ของระบบบริหารจัดการแผนงานโครงการและงบประมาณ (**BMD LOEI**)

---

## 🧮 1. สูตรการคำนวณตัวเลขพื้นฐาน (Core Financial Formula)

ข้อมูลทางการเงินทั้งหมดดึงมาจากตารางแผนปฏิบัติงานหลัก `m_actionplan` (หรือ View `v_actionplan`) โดยคำนวณตามปีงบประมาณ (`fiscal_year`) ที่เลือกบนหน้าจอ:

| หัวข้อตัวเลข | ฟิลด์ในฐานข้อมูล (`m_actionplan`) | นิยามและความหมาย |
| :--- | :--- | :--- |
| **จัดสรร (Allocated)** | `SUM(approved_budget)` | ยอดงบประมาณที่ได้รับการอนุมัติจัดสรรจริง (บาท) |
| **เบิกจ่าย (Spent)** | `SUM(spent)` | ยอดงบประมาณที่มีการบันทึกขออนุมัติเบิกจ่ายสะสม (บาท) |
| **เงินยืม (Loan)** | `SUM(loan)` | ยอดเงินยืมทดรองจ่ายคงค้างที่ยังไม่ได้รับการล้างหนี้ (บาท) |
| **คงเหลือสุทธิ (Balance)** | `approved_budget - spent - loan` | ยอดงบประมาณคงเหลือสุทธิที่สามารถนำไปเบิกจ่ายต่อได้ (บาท) |
| **% เบิกจ่าย (% Spent)** | `(SUM(spent) / SUM(approved_budget)) * 100` | สัดส่วนความก้าวหน้าการเบิกจ่ายเทียบกับงบจัดสรร |
| **จำนวนรายการ (Plans)** | `COUNT(id)` | จำนวนแถวโครงการ/กิจกรรมย่อยที่ตรงตามเงื่อนไข |

---

## 📊 2. ตารางสรุปเงื่อนไขการกรองข้อมูล 5 รายการหลัก (Filter Criteria)

```mermaid
graph TD
    A["ตาราง m_actionplan (ปีงบประมาณที่เลือก)"] --> B["1. ภาพรวมองค์กร (ทุกรายการทั้งหมด)"]
    A --> C["2. งบใน สป.สธ. (budget_type_name = 'สป.สธ.')"]
    A --> D["3. เงินนอก สป. (เงินบำรุง สสจ.เลย) : budget_type = 'เงินนอก สป.' AND budget_source = 'เงินบำรุง สสจ.เลย'"]
    A --> E["4. เงินบำรุง หมวด HRD : budget_type = 'เงินนอก สป.' AND budget_source = 'เงินบำรุง สสจ.เลย (หมวด HRD)'"]
    A --> F["5. เงินบำรุง หมวด HRD หลักสูตร : budget_type = 'เงินนอก สป.' AND budget_source = 'เงินบำรุง สสจ.เลย (HRD อบรมหลักสูตรต่างๆ)'"]
```

---

### 📌 รายการที่ 1: ภาพรวมองค์กร (Overall Organization)
* **การแสดงผล**:
  - หน้าหลัก: Card ใบที่ 1
  - หน้า Executive Summary: แถวที่ 1 (แถวสรุปรวมภาพรวมทั้งหน่วยงาน)
* **ตรรกะการกรองข้อมูล**:
  - `fiscal_year == Selected_Year`
  - นับรวมโครงการและกิจกรรม **ทุกรายการทั้งหมด** โดยไม่มีการจำกัดประเภทงบประมาณหรือแหล่งงบ

---

### 📌 รายการที่ 2: งบใน สป.สธ. (MOPH Central Budget)
* **การแสดงผล**:
  - หน้าหลัก: Card ใบที่ 2
  - หน้า Executive Summary: แถวที่ 2 ในตารางสรุปจำแนกตามแหล่งเงิน และ Bar Chart แท่งที่ 1
* **ตรรกะการกรองข้อมูล**:
  - `budget_type_name = "สป.สธ."` (หรือ `c_budget_type` / `budget_type_name` สป.สธ.)

---

### 📌 รายการที่ 3: เงินนอก สป. (เงินบำรุง สสจ.เลย) (Non-MOPH Budget)
* **การแสดงผล**:
  - หน้าหลัก: Card ใบที่ 3
  - หน้า Executive Summary: แถวที่ 3 ในตารางสรุปจำแนกตามแหล่งเงิน และ Bar Chart แท่งที่ 2
* **ตรรกะการกรองข้อมูล**:
  - `budget_type_name = "เงินนอก สป."` **และ** `budget_source = "เงินบำรุง สสจ.เลย"`

---

### 📌 รายการที่ 4: เงินบำรุง หมวด HRD (HRD Maintenance Budget)
* **การแสดงผล**:
  - หน้าหลัก: Card ใบที่ 4
  - หน้า Executive Summary: แถวที่ 4 ในตารางสรุปจำแนกตามแหล่งเงิน และ Bar Chart แท่งที่ 3
* **ตรรกะการกรองข้อมูล**:
  - `budget_type_name = "เงินนอก สป."` **และ** `budget_source = "เงินบำรุง สสจ.เลย (หมวด HRD)"`

---

### 📌 รายการที่ 5: เงินบำรุง หมวด HRD หลักสูตร (HRD Training Courses)
* **การแสดงผล**:
  - หน้าหลัก: Card ใบที่ 5
  - หน้า Executive Summary: แถวที่ 5 ในตารางสรุปจำแนกตามแหล่งเงิน และ Bar Chart แท่งที่ 4
* **ตรรกะการกรองข้อมูล**:
  - `budget_type_name = "เงินนอก สป."` **และ** `budget_source = "เงินบำรุง สสจ.เลย (HRD อบรมหลักสูตรต่างๆ)"`

---

## 💻 3. การประมวลผลในโค้ดระบบ

### 1. ฝั่ง Backend (`Code.gs` - ฟังก์ชัน `getDashboardKPIs`)
ประมวลผลสำหรับ KPI Cards และ Cache Data:
```javascript
plans.forEach(p => {
  const alloc = Number(p.approved_budget) || 0;
  const spent = Number(p.spent) || 0;
  const loan  = Number(p.loan) || 0;
  const bal   = alloc - spent - loan;

  // 1. ภาพรวมองค์กร
  overall.allocated += alloc;
  overall.spent     += spent;
  overall.loan      += loan;
  overall.balance   += bal;
  overall.planCount++;

  const type   = (p.budget_type_name || p.budget_type || '').trim();
  const source = (p.budget_source || '').trim();

  // 2. งบใน สป.สธ.
  if (type === 'สป.สธ.' || type.includes('สป.สธ.')) {
    sp.allocated += alloc;
    sp.spent     += spent;
    sp.loan      += loan;
    sp.balance   += bal;
    sp.planCount++;
  }
  
  // 3. เงินนอก สป. (เงินบำรุง สสจ.เลย)
  if (type === 'เงินนอก สป.' && (source === 'เงินบำรุง สสจ.เลย' || source === 'เงินบำรุง สสจ.')) {
    nonSp.allocated += alloc;
    nonSp.spent     += spent;
    nonSp.loan      += loan;
    nonSp.balance   += bal;
    nonSp.planCount++;
  }

  // 4. เงินบำรุง หมวด HRD
  if (type === 'เงินนอก สป.' && (source === 'เงินบำรุง สสจ.เลย (หมวด HRD)' || source.includes('หมวด HRD'))) {
    hrdBamrung.allocated += alloc;
    hrdBamrung.spent     += spent;
    hrdBamrung.loan      += loan;
    hrdBamrung.balance   += bal;
    hrdBamrung.planCount++;
  }

  // 5. เงินบำรุง หมวด HRD หลักสูตร
  if (type === 'เงินนอก สป.' && (source === 'เงินบำรุง สสจ.เลย (HRD อบรมหลักสูตรต่างๆ)' || source.includes('HRD อบรมหลักสูตร') || source.includes('หลักสูตรต่างๆ'))) {
    hrdCourses.allocated += alloc;
    hrdCourses.spent     += spent;
    hrdCourses.loan      += loan;
    hrdCourses.balance   += bal;
    hrdCourses.planCount++;
  }
});
```

### 2. ฝั่ง Frontend (`js.html` - ฟังก์ชัน `renderExecutiveSummaryPage`)
ประมวลผลสำหรับตารางสรุปจำแนกตามแหล่งเงินและ Bar Chart ในหน้า Executive Summary:
- แถวแรก `1. ภาพรวมองค์กร` แสดงสรุปรวมทั้งหมด
- แถว 2-5 แสดงแจกแจงตามประเภทงบและแหล่งเงิน
- Bar Chart แสดงแท่งเปรียบเทียบจัดสรร vs เบิกจ่าย ของหมวดงบประมาณที่ 2-5

---

> [!NOTE]
> ตัวเลขและสัดส่วนความก้าวหน้าทั้งหมดจะเชื่อมโยงกันทั้งระบบ (Single Source of Truth) หากมีการบันทึกธุรกรรมจัดสรร/เบิกจ่าย/ยืมเงิน ข้อมูลในทุกหน้าจะสอดคล้องตรงกันเสมอ
