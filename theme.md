# BMD LOEI Design System & Theme Specification (คู่มือสไตล์ ดีไซน์ซิสเตม และแม่แบบ UI มาตรฐาน)

เอกสารสถาปัตยกรรมระบบธีม การจัดวางเลย์เอาต์ โทนสี ฟอนต์ ลอจิกการคำนวณ และองค์ประกอบ UI (Design System & Benchmark Specification) ของระบบติดตาม ตรวจสอบ และบริหารจัดการเสนอโครงการ สำนักงานสาธารณสุขจังหวัดเลย (**BMD LOEI**) เพื่อใช้เป็น **แม่แบบสากล (Master Template & Benchmark Standard)** สำหรับนำไปประยุกต์ใช้กับโปรเจกต์ของหน่วยงานภาครัฐและองค์กรอื่นๆ ต่อไป

---

## 🎨 1. ปรัชญาการออกแบบ (Design Philosophy)

1. **Modern Thai Government Enterprise**: เรียบหรู สะอาด สบายตา เป็นทางการ ระดับองค์กรภาครัฐสมัยใหม่
2. **High Visual Hierarchy & Information Density**: แบ่งสัดส่วนข้อมูลชัดเจน เน้นอ่านง่าย ข้อมูลทางการเงินเด่นชัด ตัวอักษรขนาดกะทัดรัด (Compact Line Height)
3. **No Technical Jargon on UI**: หน้าจอสำหรับผู้ใช้ต้องไม่มีชื่อตาราง (`m_actionplan`, `t_allocate`, `c_plan` ฯลฯ), ชื่อฟิลด์ภาษาอังกฤษในวงเล็บ หรือชื่อเทคโนโลยีหลังบ้าน (เช่น `Supabase`) แสดงบนหน้าจอโดยเด็ดขาด
4. **Consistent Financial Transaction Sorting**: ตารางประวัติธุรกรรมการเงินทุกหน้า (จัดสรร / เบิกจ่าย / ยืมเงิน) ต้องเรียงลำดับจากวันที่ล่าสุดไปหาวันที่เก่าสุดเสมอ (`Date DESC, created_at DESC`)
5. **Responsive Grid & Fluid UX**: รองรับการใช้งานทั้งหน้าจอคอมพิวเตอร์และแท็บเล็ต พร้อมการเคลื่อนไหว micro-transitions ที่นุ่มนวล

---

## 🔤 2. ระบบฟอนต์และการตั้งค่าตัวอักษร (Typography System)

### 2.1 ชุดฟอนต์ (Font Families)
```css
/* Web Fonts Import */
@import url('https://cdn.jsdelivr.net/gh/lazywasabi/thai-web-fonts@main/fonts/LINESeedSansTH/LINESeedSansTH.css');
@import url('https://fonts.googleapis.com/css2?family=IBM+Plex+Sans+Thai:wght@300;400;500;600;700&family=Prompt:wght@300;400;500;600;700&display=swap');

body                { font-family: 'LINE Seed Sans TH', 'IBM Plex Sans Thai', 'Prompt', sans-serif; }
.font-logo          { font-family: 'LINE Seed Sans TH', 'Prompt', sans-serif; font-weight: 700; }
.font-heading       { font-family: 'LINE Seed Sans TH', 'Prompt', sans-serif; font-weight: 600; }
.font-menu          { font-family: 'LINE Seed Sans TH', 'Prompt', sans-serif; font-weight: 500; }
.font-body          { font-family: 'LINE Seed Sans TH', 'IBM Plex Sans Thai', sans-serif; font-weight: 400; }
.font-table         { font-family: 'IBM Plex Sans Thai', 'LINE Seed Sans TH', sans-serif; font-weight: 400; }
.font-dashboard-num { font-family: 'LINE Seed Sans TH', 'IBM Plex Sans Thai', sans-serif; font-weight: 700; }
```

### 2.2 มาตรฐานขนาดและการใช้งานตัวอักษร (Standard Font Scale & Usage)

| ส่วนประกอบ UI (UI Component) | ขนาดตัวอักษร (Class) | Pixel Equivalent | ความหนา (Font Weight) | หมายเหตุ |
|---|---|---|---|---|
| **หัวข้อประจำหน้า (Page Header Title)** | `text-sm` | `14px` | `font-bold` | ชัดเจน ไม่กินพื้นที่ |
| **คำอธิบายหัวข้อ (Header Subtitle)** | `text-[11px]` | `11px` | `font-normal` (Slate-400) | คั่นด้วย `|` |
| **หัวข้อการ์ดสรุป (Stat Bar Label)** | `text-xs` | `12px` | `font-bold` | |
| **ตัวเลขงบประมาณสรุป (Stat Number)** | `text-sm` / `text-base` | `14px - 16px` | `font-bold font-dashboard-num` | แสดงตัวเลข 2 ทศนิยม |
| **ป้ายชื่อช่องตัวกรอง (Filter Label)** | `text-[11px]` | `11px` | `font-menu text-slate-600` | |
| **ช่องกรอกข้อความทั่วไป (Form Inputs)** | `text-xs` / `text-sm` | `12px - 14px` | `font-medium` | **ห้ามใช้ `font-mono` กับภาษาไทย** |
| **ช่องกรอกตัวเลขเงิน (Amount Inputs)** | `text-sm` | `14px` | `font-mono font-bold text-right` | ใช้ monospace เฉพาะตัวเลข |
| **หัวตาราง (Table Header `<thead>`)** | `text-[10px]` / `text-[11px]` | `10px - 11px` | `font-bold font-menu` | Upper/Case ชัดเจน |
| **เนื้อหาตาราง (Table Body `<td>`)** | `text-xs` | `12px` | `font-body` / `font-table` | |
| **ป้ายประเภทธุรกรรม (Transaction Type Badges)**| `text-[10px]` | `10px` | `font-menu font-bold` | `px-2 py-0.5 whitespace-nowrap inline-block` |
| **ป้ายรหัส/ลำดับโครงการ (Pill Badges)** | `text-[9px]` | `9px` | `font-mono font-bold` | พื้นหลังสีอ่อน |

---

## 🎨 3. จานสีและโทนสีธีม (Color Palette Tokens)

### 3.1 สีหลักของระบบ (Primary Brand Colors - Emerald Theme)
- **Primary Dark**: `#064e3b` (`bg-emerald-900`) - สีแถบส่วนหัว (Navbar)
- **Primary Main**: `#059669` / `#047857` (`bg-emerald-600` / `bg-emerald-700`) - สีปุ่มหลักและไอคอนสำคัญ
- **Primary Light BG**: `#ecfdf5` (`bg-emerald-50/60`) - สีพื้นหลังไฮไลต์และกล่องข้อมูล

### 3.2 สีสถานะและประเภทธุรกรรม (Semantic Transaction Colors)
- 🟢 **จัดสรรงบประมาณ (Allocate)**: `emerald` (เขียว) ➔ `bg-emerald-100 text-emerald-800`
- 🔵 **เบิกจ่ายงบประมาณ (Disbursement)**: `blue` (น้ำเงิน) ➔ `bg-blue-100 text-blue-800`
- 🟡 **ยืมเงินสำรองจ่าย (Loan)**: `amber` (ส้ม/เหลือง) ➔ `bg-amber-100 text-amber-800`
- 🟣 **ล้างหนี้แล้ว (Cleared Loan)**: `purple` / `emerald` ➔ `bg-emerald-100 text-emerald-800 border-emerald-300`
- 🔴 **เกินกำหนด / ลบ / ยกเลิก (Danger)**: `red` (แดง) ➔ `bg-red-50 text-red-600 border-red-200`

---

## 🧮 4. มาตรฐานลอจิกและระบบวันเวลา (Business & Fiscal Logic Standard)

### 4.1 การคำนวณปีงบประมาณราชการ (1 ต.ค. - 30 ก.ย.)
```javascript
// Global Fiscal Year Calculator
function getCurrentFiscalYear(dateObj) {
  const d = dateObj ? new Date(dateObj) : new Date();
  if (isNaN(d.getTime())) return 2569;
  const month = d.getMonth() + 1; // 1 - 12
  let yearBE = d.getFullYear() + 543;
  if (month >= 10) {
    yearBE += 1;
  }
  return yearBE;
}
```

### 4.2 การแปลงวันที่ภาษาไทย (พ.ศ.)
```javascript
function formatDateThai(d) {
  if (!d) return '-';
  try {
    const dateObj = new Date(d);
    if (isNaN(dateObj.getTime())) return String(d);
    const day = dateObj.getDate();
    const monthNames = ["ม.ค.", "ก.พ.", "มี.ค.", "เม.ย.", "พ.ค.", "มิ.ย.", "ก.ค.", "ส.ค.", "ก.ย.", "ต.ค.", "พ.ย.", "ธ.ค."];
    const month = monthNames[dateObj.getMonth()];
    const year = dateObj.getFullYear() + 543;
    return `${day} ${month} ${year}`;
  } catch (e) {
    return String(d);
  }
}
```

---

## 🧩 5. พิมพ์เขียวองค์ประกอบ UI (UI Component Blueprints)

### 5.1 แถบหัวข้อประจำหน้า (Compact Page Header Bar)
```html
<div class="flex flex-wrap items-center justify-between gap-3 bg-white px-4 py-2.5 rounded-xl border border-slate-200 shadow-2xs">
  <div class="flex items-center gap-2">
    <h2 class="text-sm font-heading font-bold text-slate-800 flex items-center gap-1.5 whitespace-nowrap">
      <i class="fa-solid fa-hand-holding-dollar text-amber-600"></i> รายการยืมเงินสำรองจ่ายและล้างหนี้
    </h2>
    <span class="hidden md:inline-block text-[11px] text-slate-400 font-body">| สัญญายืมเงินสำรองจ่ายโครงการและการส่งคืนคลัง</span>
  </div>
  <div class="flex items-center gap-2">
    <button onclick="exportToExcel()" class="bg-emerald-600 hover:bg-emerald-700 text-white px-3 py-1.5 rounded-xl text-xs font-menu font-bold flex items-center gap-1.5 shadow-2xs transition cursor-pointer">
      <i class="fa-solid fa-file-excel text-sm"></i> ส่งออก Excel
    </button>
    <button onclick="openAddModal()" class="bg-amber-600 hover:bg-amber-700 text-white px-3.5 py-1.5 rounded-xl text-xs font-menu font-bold flex items-center gap-1.5 shadow-2xs transition cursor-pointer">
      <i class="fa-solid fa-plus text-sm"></i> บันทึกสัญญายืมเงินใหม่
    </button>
  </div>
</div>
```

---

### 5.2 แถบสรุปตัวเลขสถิติขนาดเล็ก (Small Summary Stat Bar)
```html
<div class="bg-slate-50 p-3.5 rounded-2xl border border-slate-200 flex flex-wrap items-center justify-between gap-4 text-xs font-menu text-slate-700 shadow-2xs">
  <div class="flex items-center gap-2 font-bold text-slate-800">
    <i class="fa-solid fa-calculator text-amber-600 text-sm"></i> ข้อมูลสรุปยอดเงินยืมและล้างหนี้
  </div>
  <div class="flex flex-wrap items-center gap-5 sm:gap-6">
    <div>จำนวนสัญญา: <span class="font-bold text-slate-900 font-dashboard-num text-xs">1</span> ฉบับ</div>
    <div>ยอดเงินยืมรวม: <span class="font-bold text-slate-900 font-dashboard-num text-xs">3,514.00</span> บาท</div>
    <div>ล้างหนี้แล้ว: <span class="font-bold text-emerald-700 font-dashboard-num text-xs">0.00</span> บาท</div>
    <div>คงค้างรอล้างหนี้: <span class="font-bold text-red-600 font-dashboard-num text-xs">3,514.00</span> บาท</div>
  </div>
</div>
```

---

### 5.3 แถบตัวกรองแบบย่อ/ขยายได้ (Collapsible Filter Panel & Explicit Trigger)

> [!IMPORTANT]
> **Explicit Search Trigger Paradigm**: ให้ผู้ใช้เลือกเงื่อนไขต่างๆ ในช่องให้เสร็จก่อน แล้วทำการประมวลผลค้นหาลงตาราง **เฉพาะเมื่อผู้ใช้คลิกปุ่ม 🔵 "ค้นหา"** (หรือกด `Enter` ในช่องค้นหา) เท่านั้น

```html
<div class="bg-white rounded-2xl border border-slate-200 shadow-2xs overflow-visible transition-all">
  <div onclick="toggleFilterCollapse()" class="p-3 bg-slate-50 border-b border-slate-200 flex items-center justify-between cursor-pointer select-none hover:bg-slate-100/80 transition">
    <div class="flex items-center gap-2 font-heading font-bold text-slate-800 text-xs">
      <i class="fa-solid fa-filter text-amber-600"></i> ตัวกรองประวัติการยืมเงิน
    </div>
    <div class="flex items-center gap-3">
      <div id="filter-badges" class="hidden flex flex-wrap items-center gap-1 text-[10px] font-menu">
        <span class="px-2 py-0.5 bg-amber-100 text-amber-800 rounded-md font-bold shadow-2xs">ปี 2569</span>
      </div>
      <button type="button" class="text-xs bg-slate-200 hover:bg-slate-300 px-2.5 py-1 rounded-lg text-slate-700 transition font-menu flex items-center gap-1">
        <span>ย่อ/ขยาย</span> <i class="fa-solid fa-chevron-up text-[10px]"></i>
      </button>
    </div>
  </div>

  <div id="filter-body" class="p-3.5 space-y-3 text-xs">
    <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-3">
      <div>
        <label class="block text-[11px] font-menu text-slate-500 mb-1">ปีงบประมาณ</label>
        <select id="filter-fy" class="w-full border border-slate-300 rounded-xl p-1.5 bg-white text-xs font-body focus:ring-2 focus:ring-amber-500 focus:outline-none">
          <option value="all">ทั้งหมดทุกปี</option>
          <option value="2570">ปี 2570</option>
          <option value="2569" selected>ปี 2569</option>
        </select>
      </div>
    </div>

    <div class="flex items-center gap-2">
      <input type="text" id="filter-keyword" placeholder="พิมพ์คำค้นหา..." class="flex-1 border border-slate-300 rounded-xl p-1.5 text-xs font-body focus:ring-2 focus:ring-amber-500 focus:outline-none">
      <button onclick="applyFilters()" class="bg-amber-600 hover:bg-amber-700 text-white px-4 py-1.5 rounded-xl text-xs font-menu font-bold shadow-2xs transition flex items-center gap-1 cursor-pointer">
        <i class="fa-solid fa-magnifying-glass"></i> ค้นหา
      </button>
      <button onclick="resetFilters()" class="bg-slate-100 hover:bg-slate-200 text-slate-700 px-3.5 py-1.5 rounded-xl text-xs font-menu font-medium shadow-2xs transition cursor-pointer">
        ล้างค่า
      </button>
    </div>
  </div>
</div>
```

---

### 5.4 โครงสร้างแถวตารางธุรกรรมการเงิน (Transaction Row with Multi-Layer Badges)

```html
<tr class="hover:bg-slate-50 transition-colors">
  <td class="py-3 px-4 text-center font-mono text-slate-400">1</td>
  <td class="py-3 px-3 text-slate-700 font-medium whitespace-nowrap">
    14 ส.ค. 2569
    <span class="block text-[9px] text-slate-400 mt-0.5">ครบกำหนดใน 30 วัน</span>
  </td>
  <td class="py-3 px-4">
    <!-- ชั้นที่ 1: Badges ลำดับโครงการ, ประเภทงบ, แหล่งงบ (วางเหนือชื่อโครงการ) -->
    <div class="flex flex-wrap gap-1 mb-1">
      <span class="px-1.5 py-0.5 rounded bg-slate-100 text-slate-700 text-[9px] font-mono font-bold">ลำดับ: 2569-001</span>
      <span class="px-1.5 py-0.5 rounded bg-blue-50 text-blue-700 text-[9px]">เงินนอก สป.</span>
      <span class="px-1.5 py-0.5 rounded bg-emerald-50 text-emerald-700 text-[9px]">เงินบำรุง สสจ.เลย</span>
    </div>
    <!-- ชั้นที่ 2: ชื่อโครงการหลัก -->
    <div class="font-semibold text-slate-800 text-[11px] leading-tight">โครงการพัฒนาระบบเทคโนโลยีสารสนเทศเพื่อการบริหาร</div>
    <!-- ชั้นที่ 3: กิจกรรมหลัก และกิจกรรมย่อย (วางใต้ชื่อโครงการ) -->
    <div class="text-[10px] text-slate-500 mt-0.5 font-body leading-tight">
      <i class="fa-solid fa-turn-up fa-rotate-90 text-[8px] text-slate-400 mr-0.5"></i>
      กิจกรรม: พัฒนาแพลตฟอร์มสารสนเทศ / จัดซื้ออุปกรณ์แม่ข่าย
    </div>
  </td>
  <td class="py-3 px-3 text-slate-700 font-medium">เดินทางไปราชการ</td>
  <td class="py-3 px-3 text-right font-mono font-bold text-slate-800">3,514.00</td>
  <td class="py-3 px-3 text-right font-mono text-slate-500">0.00</td>
  <td class="py-3 px-3 text-right font-mono font-bold text-red-600">3,514.00</td>
  <td class="py-3 px-3 text-center">
    <span class="inline-flex items-center gap-1 px-2 py-0.5 rounded-full text-[9px] font-bold bg-amber-50 text-amber-700 border border-amber-200">
      รอล้างหนี้
    </span>
  </td>
  <td class="py-3 px-4 text-center">
    <button class="px-2.5 py-1.5 rounded-lg bg-emerald-600 hover:bg-emerald-700 text-white font-menu text-[10px] font-bold shadow-xs hover:shadow-md transition flex items-center gap-1 mx-auto cursor-pointer">
      <i class="fa-solid fa-file-invoice-dollar"></i> จัดการล้างหนี้
    </button>
  </td>
</tr>
```

---

### 5.5 กล่องสรุปสถานะงบประมาณ 4 ด้านในแบบฟอร์ม (Infobox & Live Calculation Bar)

```html
<div class="p-3 bg-amber-50/70 rounded-2xl border border-amber-200/80 space-y-2">
  <div class="grid grid-cols-2 sm:grid-cols-4 gap-2 text-center text-xs">
    <div class="bg-white p-2 rounded-xl border border-amber-100 shadow-2xs">
      <span class="text-[10px] text-slate-500 block font-menu">งบจัดสรรจริง</span>
      <span id="info-approved-budget" class="font-mono font-bold text-slate-800 text-xs">100,000.00</span> ฿
    </div>
    <div class="bg-white p-2 rounded-xl border border-amber-100 shadow-2xs">
      <span class="text-[10px] text-slate-500 block font-menu">เบิกจ่ายสะสม</span>
      <span id="info-spent-budget" class="font-mono font-bold text-blue-600 text-xs">20,000.00</span> ฿
    </div>
    <div class="bg-white p-2 rounded-xl border border-amber-100 shadow-2xs">
      <span class="text-[10px] text-slate-500 block font-menu">เงินยืมสะสม</span>
      <span id="info-loan-budget" class="font-mono font-bold text-amber-600 text-xs">10,000.00</span> ฿
    </div>
    <div class="bg-white p-2 rounded-xl border border-amber-200 shadow-2xs">
      <span class="text-[10px] text-slate-500 block font-menu">คงเหลือให้ยืม</span>
      <span id="info-available-budget" class="font-mono font-bold text-emerald-700 text-xs">70,000.00</span> ฿
    </div>
  </div>
  
  <!-- Live Calculation Preview -->
  <div class="bg-white px-3 py-1.5 rounded-xl border border-amber-100 flex items-center justify-between text-xs">
    <span class="text-slate-600 text-[11px] font-menu">คงเหลือสุทธิหลังบันทึกรายการนี้:</span>
    <span id="info-remaining-after" class="font-mono font-bold text-emerald-700">70,000.00 ฿</span>
  </div>
</div>
```

---

### 5.6 คอมโพเนนต์ปฏิทินภาษาไทย พ.ศ. (Thai BE DatePicker Blueprint)

```html
<div class="relative font-body">
  <div onclick="toggleThaiDatePicker('dp-popup-id')" class="flex items-center justify-between border border-slate-300 rounded-xl px-3 py-2 bg-white cursor-pointer hover:border-emerald-500 transition select-none">
    <input type="text" id="dp-display-id" readonly placeholder="เลือกวันที่..." class="w-full text-xs font-body bg-transparent outline-none cursor-pointer text-slate-800 font-semibold pointer-events-none">
    <i class="fa-regular fa-calendar text-emerald-600 text-sm ml-2"></i>
  </div>
  <input type="hidden" id="dp-hidden-id" required>

  <div id="dp-popup-id" class="hidden absolute left-0 top-full mt-1 z-50 bg-white rounded-2xl shadow-2xl border border-slate-200 p-3.5 w-72 space-y-3 font-body">
    <div class="flex items-center justify-between text-xs font-menu font-bold text-slate-800">
      <button type="button" onclick="changeThaiDatePickerMonth(-1, 'dp-hidden-id')" class="p-1.5 hover:bg-slate-100 rounded-lg text-slate-600 transition"><i class="fa-solid fa-chevron-left"></i></button>
      <div class="flex items-center gap-1">
        <select id="thai-dp-month-dp-hidden-id" onchange="renderThaiDatePickerCalendar('dp-hidden-id')" class="border border-slate-200 rounded-lg px-2 py-1 text-xs font-menu bg-slate-50 focus:outline-none cursor-pointer"></select>
        <select id="thai-dp-year-dp-hidden-id" onchange="renderThaiDatePickerCalendar('dp-hidden-id')" class="border border-slate-200 rounded-lg px-2 py-1 text-xs font-menu bg-slate-50 focus:outline-none cursor-pointer"></select>
      </div>
      <button type="button" onclick="changeThaiDatePickerMonth(1, 'dp-hidden-id')" class="p-1.5 hover:bg-slate-100 rounded-lg text-slate-600 transition"><i class="fa-solid fa-chevron-right"></i></button>
    </div>
    <div class="grid grid-cols-7 gap-1 text-center text-[11px] font-menu font-bold text-slate-400 border-b pb-1">
      <span>อา</span><span>จ</span><span>อ</span><span>พ</span><span>พฤ</span><span>ศ</span><span>ส</span>
    </div>
    <div id="thai-dp-days-dp-hidden-id" class="grid grid-cols-7 gap-1 text-center text-xs font-dashboard-num"></div>
    <div class="flex items-center justify-between border-t pt-2 text-[11px] font-menu">
      <span id="dp-hidden-id-hint" class="text-emerald-700 font-bold text-[10px]"></span>
      <button type="button" onclick="clearThaiDatePicker('dp-hidden-id')" class="text-red-500 hover:text-red-700 font-semibold transition ml-auto">ล้างวันที่</button>
    </div>
  </div>
</div>
```

---

## 🛠️ 6. วิธีนำแม่แบบนี้ไปประยุกต์ใช้กับโปรเจกต์ใหม่ (Reusability & Adoption Guide)

1. **Copy CSS & Typography Setup**: ก๊อบปี้ส่วน `@import` Web Fonts และ Font Classes จากหัวข้อที่ 2 ไปวางในส่วนสไตล์ของโปรเจกต์ใหม่
2. **Standard Color Tokens**: เลย์เอาต์และสีถูกกำหนดด้วย TailwindCSS v3 Utility Classes สามารถปรับเปลี่ยนโทนสีประจำองค์กรได้ทันที (เช่น Emerald ➔ Indigo / Teal / Blue)
3. **Plug & Play UI Blueprints**: นำโค้ด HTML & JS Blueprint จากหัวข้อที่ 5 (Header Bar, Summary Stat Bar, Collapsible Filter, Multi-Layer Table, 4-Quadrant Infobox, Custom Thai DatePicker, Pagination) ไปวางและเชื่อมต่อ API ได้ทันทีโดยไม่ต้องออกแบบใหม่
4. **Data Integrity & UX Excellence**: ยึดถือกฎการเรียงลำดับ Date DESC, ห้ามแสดง Technical Jargon บนหน้าจอ, และการประมวลผลค้นหาเฉพาะเมื่อกดปุ่มค้นหา เพื่อให้ระบบมีประสิทธิภาพสูงสุดและพร้อมใช้งานระดับองค์กร (Enterprise Ready)
