---
name: bmd-theme
description: >-
  แม่แบบสไตล์ ดีไซน์ซิสเตม (Design System) และคู่มือการสร้าง Theme ระดับองค์กรภาครัฐ
  จากระบบ BMD LOEI ครอบคลุม รูปแบบหน้าเว็บ, ระบบ Typography & ฟอนต์, ตารางข้อมูล (Table),
  การ์ดสรุปผลงาน (KPI Cards), แผงตัวกรอง (Filter Panel), ระบบพิมพ์ A4 (ตราครุฑ 1.5 cm) และโค้ดตัวอย่าง
---

# แม่แบบดีไซน์ซิสเตมและมาตรฐานการสร้าง Theme ระบบราชการระดับองค์กร (BMD LOEI Design System)

เอกสาร Skill นี้เป็น **พิมพ์เขียวมาตรฐาน (Benchmark & Master Template)** สำหรับการออกแบบและพัฒนาระบบเว็บแอปพลิเคชันระดับองค์กรภาครัฐสมัยใหม่ (Modern Thai Government Enterprise Web Application) โดยถอดบทเรียนและมาตรฐานจากระบบ **BMD LOEI** เพื่อให้นักพัฒนาสามารถนำไปประยุกต์ใช้กับระบบงานอื่นๆ ได้อย่างรวดเร็ว สวยงาม เป็นเอกภาพ และถูกต้องตามหลักการออกแบบ UX/UI

---

## 🎨 1. ปรัชญาและหลักการออกแบบ (Design Philosophy)

1. **Modern Thai Government Enterprise**: เรียบหรู สะอาด สบายตา เป็นทางการ น่าเชื่อถือ และทันสมัย
2. **High Visual Hierarchy & Information Density**: จัดสัดส่วนข้อมูลชัดเจน ข้อมูลตัวเลขและยอดเงินโดดเด่น ตัวอักษรและระยะขอบกะทัดรัด (Compact & Neat) ไม่เทอะทะ
3. **No Technical Jargon on UI**: หน้าจอสำหรับผู้ใช้ต้องไม่มีชื่อตารางฐานข้อมูล (`m_actionplan`, `t_allocate`), ไม่มีชื่อฟิลด์ภาษาอังกฤษในวงเล็บ หรือชื่อเทคโนโลยีหลังบ้าน (เช่น Supabase) แสดงบน UI โดยเด็ดขาด
4. **Consistent Financial Sorting Rule**: ตารางประวัติธุรกรรมทุกหน้า (จัดสรร, เบิกจ่าย, ยืมเงิน) ต้องเรียงลำดับจากวันที่ล่าสุดไปหาวันที่เก่าสุดเสมอ (`Date DESC, created_at DESC`)
5. **Responsive & Mobile-Adaptive**: รองรับทั้งจอคอมพิวเตอร์ Desktop และแท็บเล็ต iPad/Tablet ได้อย่างลงตัว

---

## 🔤 2. ระบบตัวอักษรและชุดฟอนต์ (Typography System)

### 2.1 การนำเข้าฟอนต์ (Font Import)
ใช้ฟอนต์ภาษาไทยคุณภาพสูงที่อ่านง่าย สบายตา และรองรับระดับองค์กร:
```html
<!-- Google Fonts & Thai Web Fonts -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/lazywasabi/thai-web-fonts@main/fonts/LINESeedSansTH/LINESeedSansTH.css">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans+Thai:wght@300;400;500;600;700&family=Prompt:wght@300;400;500;600;700&display=swap">
```

### 2.2 คลาสฟอนต์แยกตามหน้าที่ (Font Classes)
```css
body                { font-family: 'LINE Seed Sans TH', 'IBM Plex Sans Thai', 'Prompt', sans-serif; }
.font-logo          { font-family: 'LINE Seed Sans TH', 'Prompt', sans-serif; font-weight: 700; }
.font-heading       { font-family: 'LINE Seed Sans TH', 'Prompt', sans-serif; font-weight: 600; }
.font-menu          { font-family: 'LINE Seed Sans TH', 'Prompt', sans-serif; font-weight: 500; }
.font-body          { font-family: 'LINE Seed Sans TH', 'IBM Plex Sans Thai', sans-serif; font-weight: 400; }
.font-table         { font-family: 'IBM Plex Sans Thai', 'LINE Seed Sans TH', sans-serif; font-weight: 400; }
.font-dashboard-num { font-family: 'LINE Seed Sans TH', 'IBM Plex Sans Thai', sans-serif; font-weight: 700; }
```

### 2.3 ตารางมาตรฐานขนาดและการใช้งานตัวอักษร (Standard Font Scale)

| ส่วนประกอบ UI | คลาส Tailwind | ขนาด Pixel | ความหนา (Weight) | สีตัวอักษร | ข้อกำหนดพิเศษ |
|---|---|---|---|---|---|
| **หัวข้อหน้า (Page Title)** | `text-sm` | 14px | `font-bold font-heading` | `text-slate-800` | แสดงไอคอนสัญลักษณ์นำหน้า |
| **คำอธิบายหน้า (Subtitle)** | `text-[11px]` | 11px | `font-normal font-body` | `text-slate-400` | คั่นด้วยเครื่องหมาย `|` |
| **หัวข้อการ์ด (Card Title)** | `text-xs` | 12px | `font-bold font-heading` | `text-slate-800` | |
| **ตัวเลขสถิติ (Stat Numbers)** | `text-sm` - `text-lg`| 14px - 18px | `font-bold font-dashboard-num` | ตามโทนสีหมวด | แสดงทศนิยม 2 ตำแหน่ง + `฿` |
| **ป้ายชื่อฟอร์ม (Form Labels)** | `text-[11px]` | 11px | `font-medium font-menu` | `text-slate-600` | |
| **ช่องกรอกข้อความ (Inputs)** | `text-xs` | 12px | `font-normal font-body` | `text-slate-800` | ⚠️ **ห้ามใช้ `font-mono` กับภาษาไทย** |
| **ช่องกรอกตัวเลขเงิน (Amount)**| `text-xs` / `text-sm`| 12px - 14px | `font-mono font-bold` | `text-slate-900` | จัดชิดขวา (`text-right`) |
| **หัวตาราง (Table Header)** | `text-[10px]`-`text-[11px]`| 10px - 11px | `font-bold font-menu` | `text-white` / `text-slate-700` | |
| **เนื้อหาตาราง (Table Body)** | `text-xs` | 12px | `font-normal font-table` | `text-slate-700` | |
| **ป้ายกำกับ (Pill Badges)** | `text-[9px]`-`text-[10px]`| 9px - 10px | `font-bold font-menu` | ตามประเภทธุรกรรม | `px-2 py-0.5 rounded-md` |

---

## 🎨 3. จานสีและโทนสีธีม (Color Palette Tokens)

### 3.1 สีหลักของระบบ (Primary Brand Colors - Emerald Theme)
- **Primary Navbar**: `#064e3b` (`bg-emerald-900`)
- **Primary Main Action**: `#059669` / `#047857` (`bg-emerald-600` / `bg-emerald-700`)
- **Primary Light Background**: `#ecfdf5` (`bg-emerald-50/60` border `border-emerald-200`)

### 3.2 สีสถานะและประเภทธุรกรรม (Semantic Transaction Colors)
- 🟢 **จัดสรรงบประมาณ (Allocation)** : `bg-emerald-100 text-emerald-800 border-emerald-200`
- 🔵 **เบิกจ่ายงบประมาณ (Disbursement)** : `bg-blue-100 text-blue-800 border-blue-200`
- 🟡 **ยืมเงินสำรองจ่าย (Loan)** : `bg-amber-100 text-amber-800 border-amber-200`
- 🟣 **ล้างหนี้แล้ว (Cleared Loan)** : `bg-purple-100 text-purple-800 border-purple-200`
- 🔴 **ยกเลิก / เกินกำหนด (Danger/Overdue)**: `bg-rose-100 text-rose-800 border-rose-200`

---

## 🖥️ 4. พิมพ์เขียวองค์ประกอบ UI (UI Component Blueprints)

### 4.1 แถบส่วนหัวหน้าเว็บ (Compact Page Header Bar)
```html
<div class="flex flex-wrap items-center justify-between gap-3 bg-white px-4 py-2.5 rounded-xl border border-slate-200 shadow-2xs">
  <div class="flex items-center gap-2">
    <h2 class="text-sm font-heading font-bold text-slate-800 flex items-center gap-1.5 whitespace-nowrap">
      <i class="fa-solid fa-bars-progress text-emerald-600"></i> ชื่อหัวข้อหน้าของระบบ
    </h2>
    <span class="hidden md:inline-block text-[11px] text-slate-400 font-body">| คำอธิบายสั้นๆ ของฟังก์ชันหน้านี้</span>
  </div>
  <div class="flex items-center gap-2">
    <button onclick="refreshData()" class="bg-slate-100 hover:bg-slate-200 text-slate-700 px-3 py-1 rounded-lg text-xs font-menu flex items-center gap-1 border border-slate-300 transition">
      <i class="fa-solid fa-arrows-rotate text-emerald-600"></i> รีเฟรช
    </button>
    <button onclick="openCreateModal()" class="bg-emerald-700 hover:bg-emerald-800 text-white px-3.5 py-1 rounded-lg text-xs font-menu font-bold flex items-center gap-1 shadow-2xs transition">
      <i class="fa-solid fa-plus"></i> เพิ่มรายการใหม่
    </button>
  </div>
</div>
```

---

### 4.2 การ์ดสรุปผลงาน (KPI Cards Grid)
```html
<div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3.5">
  <!-- Card 1: ภาพรวมองค์กร -->
  <div class="bg-white p-3.5 rounded-2xl border border-slate-200 shadow-2xs hover:shadow-md transition relative overflow-hidden group">
    <div class="flex items-center justify-between">
      <span class="text-xs font-menu font-bold text-slate-700">ภาพรวมองค์กร</span>
      <span class="w-7 h-7 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center text-xs">
        <i class="fa-solid fa-building-columns"></i>
      </span>
    </div>
    <div class="mt-2.5">
      <div class="text-lg font-bold font-dashboard-num text-emerald-800" id="kpi-org-alloc">0.00 ฿</div>
      <div class="text-[11px] text-slate-500 font-body flex items-center justify-between mt-1">
        <span>เบิกจ่าย: <strong class="text-blue-600 font-dashboard-num" id="kpi-org-spent">0.00 ฿</strong></span>
        <span class="text-[10px] font-bold text-emerald-700 bg-emerald-50 px-1.5 py-0.5 rounded" id="kpi-org-percent">0%</span>
      </div>
    </div>
    <div class="w-full bg-slate-100 h-1.5 rounded-full mt-2 overflow-hidden">
      <div id="kpi-org-bar" class="bg-emerald-500 h-full rounded-full transition-all duration-500" style="width: 0%"></div>
    </div>
  </div>
</div>
```

---

### 4.3 แผงตัวกรองแบบย่อ/ขยายได้ (Collapsible Filter Panel & Explicit Trigger)
```html
<div class="bg-white rounded-2xl border border-slate-200 shadow-2xs overflow-hidden">
  <!-- Header Bar Toggle -->
  <div onclick="toggleFilterCollapse()" class="p-3.5 bg-slate-50 border-b border-slate-200 flex items-center justify-between cursor-pointer select-none hover:bg-slate-100/80 transition">
    <div class="flex items-center gap-2 font-heading font-bold text-slate-800 text-xs">
      <i class="fa-solid fa-filter text-emerald-600"></i> ตัวกรองข้อมูล
    </div>
    <div class="flex items-center gap-3">
      <div id="filter-badges-summary" class="hidden flex flex-wrap items-center gap-1 text-[10px] font-menu"></div>
      <button type="button" class="text-xs bg-slate-200 hover:bg-slate-300 px-2.5 py-1 rounded-lg text-slate-700 font-menu flex items-center gap-1">
        <span id="filter-toggle-text">ย่อ/ขยาย</span> <i id="filter-toggle-icon" class="fa-solid fa-chevron-up text-[10px]"></i>
      </button>
    </div>
  </div>

  <!-- Filter Inputs Body -->
  <div id="filter-body" class="p-4 space-y-4">
    <div class="grid grid-cols-2 sm:grid-cols-4 md:grid-cols-6 gap-3 text-xs">
      <div>
        <label class="block text-[11px] font-menu text-emerald-800 mb-1 font-bold">ปีงบประมาณ</label>
        <select id="filter-fy" class="w-full border border-emerald-300 bg-emerald-50/60 rounded-xl p-2 text-xs font-body focus:ring-2 focus:ring-emerald-500 focus:outline-none font-bold text-emerald-900">
          <option value="2570">2570 (ปีปัจจุบัน)</option>
          <option value="2569">2569</option>
          <option value="all">-- ทุกปีงบประมาณ --</option>
        </select>
      </div>
      <div>
        <label class="block text-[11px] font-menu text-slate-600 mb-1">กลุ่มงาน</label>
        <select id="filter-workgroup" class="w-full border border-slate-300 rounded-xl p-2 text-xs font-body focus:ring-2 focus:ring-emerald-500 focus:outline-none">
          <option value="">All (ทั้งหมด)</option>
        </select>
      </div>
      <div class="col-span-2">
        <label class="block text-[11px] font-menu text-slate-600 mb-1">ค้นหาชื่อโครงการ</label>
        <input type="text" id="filter-project-name" onkeyup="if(event.key==='Enter') applyFilters()" placeholder="พิมพ์ค้นหาชื่อโครงการ..." class="w-full border border-slate-300 rounded-xl p-2 text-xs font-body focus:ring-2 focus:ring-emerald-500 focus:outline-none bg-white">
      </div>
    </div>

    <!-- Action Buttons -->
    <div class="flex items-center justify-end gap-2 pt-2 border-t border-slate-100">
      <button onclick="applyFilters()" class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-1.5 rounded-xl text-xs font-menu font-bold flex items-center gap-1 shadow-2xs transition">
        <i class="fa-solid fa-magnifying-glass"></i> ค้นหา
      </button>
      <button onclick="resetFilters()" class="bg-red-500 hover:bg-red-600 text-white px-3.5 py-1.5 rounded-xl text-xs font-menu font-medium flex items-center gap-1 shadow-2xs transition">
        <i class="fa-solid fa-rotate-left"></i> ล้างเงื่อนไข
      </button>
    </div>
  </div>
</div>
```

---

### 4.4 ตารางข้อมูลและประวัติธุรกรรม (Transaction Table Structure)
```html
<div class="bg-white rounded-2xl border border-slate-200 shadow-2xs overflow-hidden">
  <div class="overflow-x-auto">
    <table class="w-full text-left font-table text-xs border-collapse">
      <thead>
        <tr class="bg-slate-800 text-white text-[11px]">
          <th class="py-3 px-3 w-10 text-center">#</th>
          <th class="py-3 px-3 w-32">วันที่ทำรายการ</th>
          <th class="py-3 px-3">รายละเอียดโครงการ/กิจกรรม</th>
          <th class="py-3 px-3 text-right w-28">จัดสรร</th>
          <th class="py-3 px-3 text-right w-28">เบิกจ่าย</th>
          <th class="py-3 px-3 text-right w-28">คงเหลือ</th>
          <th class="py-3 px-3 text-center w-24">สถานะ</th>
          <th class="py-3 px-3 text-center w-24">จัดการ</th>
        </tr>
      </thead>
      <tbody id="tbl-body-data" class="divide-y divide-slate-200 text-slate-700">
        <!-- แถวตัวอย่างการจัดวาง Badge และ Hierarchy -->
        <tr class="hover:bg-slate-50 transition">
          <td class="py-2.5 px-3 text-center font-mono text-slate-400">1</td>
          <td class="py-2.5 px-3 font-menu whitespace-nowrap">
            <div>25 ส.ค. 2569</div>
            <div class="text-[10px] text-slate-400 font-mono">14:30 น.</div>
          </td>
          <td class="py-2.5 px-3 font-body">
            <div class="flex flex-wrap items-center gap-1.5 mb-0.5">
              <span class="bg-emerald-100 text-emerald-800 px-1.5 py-0.5 rounded text-[10px] font-mono font-bold">[29]</span>
              <span class="bg-slate-100 text-slate-700 px-1.5 py-0.5 rounded text-[10px] font-menu">สป.สธ.</span>
              <span class="bg-slate-100 text-slate-500 px-1.5 py-0.5 rounded text-[10px] font-menu">เงินบำรุง สสจ.เลย</span>
            </div>
            <div class="font-heading font-bold text-slate-900 text-xs">โครงการพัฒนาระบบเทคโนโลยีสารสนเทศสุขภาพ</div>
            <div class="text-[11px] text-slate-600 font-menu mt-0.5 pl-2 border-l-2 border-slate-300">
              กิจกรรมหลัก: พัฒนาและติดตั้งระบบ BMD LOEI (ย่อย: จัดประชุมเชิงปฏิบัติการ)
            </div>
          </td>
          <td class="py-2.5 px-3 text-right font-dashboard-num font-bold text-emerald-700">100,000.00 ฿</td>
          <td class="py-2.5 px-3 text-right font-dashboard-num font-bold text-blue-600">25,000.00 ฿</td>
          <td class="py-2.5 px-3 text-right font-dashboard-num font-bold text-amber-600">75,000.00 ฿</td>
          <td class="py-2.5 px-3 text-center">
            <span class="px-2 py-0.5 rounded text-[10px] font-menu font-bold bg-emerald-100 text-emerald-800">อนุมัติ</span>
          </td>
          <td class="py-2.5 px-3 text-center">
            <button class="text-blue-600 hover:text-blue-800 text-xs font-menu font-bold">ดูรายละเอียด</button>
          </td>
        </tr>
      </tbody>
    </table>
  </div>
</div>
```

---

## 🖨️ 5. ระบบพิมพ์เอกสารทางการ A4 (Official A4 Print System)

### 5.1 ตราครุฑทางการ (Official Black Garuda SVG 1.5 cm)
ตามระเบียบงานสารบรรณภาครัฐ:
```html
<div style="text-align: center; margin-bottom: 12px;">
  <!-- ตราครุฑสีดำ ขนาดสูง 1.5 ซม. (15 มม.) -->
  <img src="data:image/svg+xml;utf8,<svg ...></svg>" style="width: 15mm; height: 15mm; display: inline-block;" alt="ตราครุฑ" />
</div>
```

### 5.2 CSS การจัดหน้ากระดาษ A4 สำหรับพิมพ์
```css
@media print {
  @page {
    size: A4 portrait;
    margin: 20mm 15mm 20mm 20mm; /* บน ขวา ล่าง ซ้าย ตามระเบียบสารบรรณ */
  }
  body {
    font-family: 'TH Sarabun New', 'Sarabun', sans-serif !important;
    font-size: 16pt !important;
    line-height: 1.25 !important;
    color: #000000 !important;
    background: #ffffff !important;
  }
  .no-print { display: none !important; }
}
```

---

## ⚙️ 6. ฟังก์ชันยูทิลิตี้มาตรฐาน (Core Utility Functions)

```javascript
// 1. แปลงวันที่ภาษาไทย (พ.ศ.)
function formatDateThai(d) {
  if (!d) return '-';
  const dateObj = new Date(d);
  if (isNaN(dateObj.getTime())) return String(d);
  const months = ["ม.ค.", "ก.พ.", "มี.ค.", "เม.ย.", "พ.ค.", "มิ.ย.", "ก.ค.", "ส.ค.", "ก.ย.", "ต.ค.", "พ.ย.", "ธ.ค."];
  return `${dateObj.getDate()} ${months[dateObj.getMonth()]} ${dateObj.getFullYear() + 543}`;
}

// 2. ฟอร์แมตตัวเลขทศนิยม 2 ตำแหน่ง
function formatNum(num) {
  if (num === null || num === undefined || isNaN(Number(num))) return '0.00';
  return Number(num).toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
}

// 3. คำนวณปีงบประมาณราชการ (1 ต.ค. - 30 ก.ย.)
function getCurrentFiscalYear(dateObj) {
  const d = dateObj ? new Date(dateObj) : new Date();
  if (isNaN(d.getTime())) return 2570;
  const month = d.getMonth() + 1;
  let yearBE = d.getFullYear() + 543;
  if (month >= 10) yearBE += 1;
  return yearBE;
}
```
