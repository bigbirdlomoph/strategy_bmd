# คู่มือและมาตรฐานการจัดการ GitHub (GitHub Workflow Guide)
> **ระบบติดตาม ตรวจสอบ และบริหารจัดการเสนอโครงการ (BMD LOEI)**  
> สำนักงานสาธารณสุขจังหวัดเลย

---

## 📌 1. ข้อมูล Repository
- **URL**: [https://github.com/lphostrg/strategy-bmd-loei](https://github.com/lphostrg/strategy-bmd-loei)
- **Primary Branch**: main
- **Visibility**: 🔒 Private Repository
- **Remote Name**: origin

---

## 🤖 2. บทบาทของ Jarvis ในการจัดการ GitHub (Automated Assistant)
เมื่อผู้ใช้แจ้งคำสั่ง เช่น:
- *Jarvis เอาโค้ดขึ้น GitHub*
- *upload ขึ้น github*
- *push โค้ดขึ้น github*
- *สำรองโค้ดล่าสุดขึ้น github*

**Jarvis จะดำเนินการตามขั้นตอนต่อไปนี้ให้อัตโนมัติทันที:**
1. **ตรวจสอบความเปลี่ยนแปลง**: รัน git status เพื่อดูรายการไฟล์ที่มีการแก้ไข เพิ่ม หรือลบ
2. **คัดกรองความปลอดภัย**: ตรวจสอบว่าไม่มีไฟล์ความลับ (.clasprc.json, API Tokens) หลุดเข้าไป ผ่านการคุ้มครองของ .gitignore
3. **จัดเตรียมไฟล์ (Staging)**: รัน git add .
4. **สร้าง Commit Message ที่ได้มาตรฐาน**: วิเคราะห์สิ่งที่แก้ไขในรอบนั้นและสร้าง Commit Message ตามรูปแบบ Conventional Commits เช่น:
   - eat: เพิ่มระบบ Backup & Restore Database
   - ix: แก้ไขปัญหาการโหลดกิจกรรมประจำเดือน
   - docs: ปรับปรุงเอกสาร Data Dictionary และ README
   - style: ปรับแต่งธีมและสีการแสดงผลรายงาน
5. **Push ขึ้น GitHub**: รัน git push origin main
6. **รายงานผล**: รายงาน Commit Hash, จำนวนไฟล์ที่อัปเดต, และลิงก์ไปยัง GitHub Repository ให้ผู้ใช้ทราบ

---

## 🛡️ 3. มาตรฐานความปลอดภัยของไฟล์ (.gitignore)
ไฟล์ต่อไปนี้จะถูกบล็อกและไม่ส่งขึ้น GitHub เด็ดขาด:
- .clasprc.json (Google Login Credentials)
- *.mp4, *.mov (ไฟล์วิดีโอบันทึกหน้าจอขนาดใหญ่)
- Thumbs.db, desktop.ini, .DS_Store (ไฟล์ขยะของระบบปฏิบัติการ)
- *.log (ไฟล์บันทึกข้อผิดพลาดชั่วคราว)

---

## 🔄 4. วงจรการทำงานร่วมกันระหว่าง Apps Script และ GitHub
`
[ เขียน / แก้ไขโค้ดในโปรเจกต์ ]
             │
             ├── 1. อัปเดตเว็บแอปเพื่อทดสอบ: npx clasp push --force  (/dev)
             └── 2. สำรองขึ้นคลังโค้ด: สั่ง Jarvis ให้นำโค้ดขึ้น GitHub  (git push)
`
