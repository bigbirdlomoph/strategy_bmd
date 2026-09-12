-- ==============================================================================
-- สคริปต์รีเซ็ตข้อมูลโครงการและธุรกรรมทดสอบ (Production Launch Reset Script)
-- ระบบติดตาม ตรวจสอบ และบริหารจัดการเสนอโครงการ (BMD LOEI) สำนักงานสาธารณสุขจังหวัดเลย
-- วัตถุประสงค์: ล้างข้อมูลแผนงาน โครงการ กิจกรรม และธุรกรรมการเงินทดสอบทั้งหมด
--             เพื่อเตรียมเปิดใช้งานจริงอย่างเป็นทางการ ปีงบประมาณ พ.ศ. 2570
-- หมายเหตุ: สคริปต์นี้จะคงรักษา (PRESERVE) ข้อมูล Master Data และบัญชีผู้ใช้งาน (sys_users) ไว้ 100%
-- ==============================================================================

BEGIN;

-- 1. ล้างข้อมูลจัดสรรงบประมาณรายอำเภอ (14 อำเภอ)
TRUNCATE TABLE t_project_district_allocation CASCADE;

-- 2. ล้างประวัติการส่งคืนเงินงบประมาณเข้าคลัง
TRUNCATE TABLE log_refunded_budget CASCADE;

-- 3. ล้างประวัติรายการเบิกจ่ายงบประมาณทั้งหมด
TRUNCATE TABLE t_disbursement CASCADE;

-- 4. ล้างประวัติสัญญาเงินยืมและการล้างหนี้ทั้งหมด
TRUNCATE TABLE t_loan CASCADE;

-- 5. ล้างประวัติการจัดสรร/โอนงบประมาณเพิ่มเติม
TRUNCATE TABLE t_allocate CASCADE;

-- 6. ล้างข้อมูลแผนงาน โครงการ และกิจกรรมหลัก/ย่อยทั้งหมด
TRUNCATE TABLE m_actionplan CASCADE;

-- ==============================================================================
-- ตรวจสอบความถูกต้องหลังการรีเซ็ต (Verification Queries)
-- ข้อมูลธุรกรรมและโครงการควรเป็น 0 แถว
-- ขณะที่ Master Data และรายชื่อผู้ใช้งาน (sys_users) ต้องคงอยู่ครบถ้วน
-- ==============================================================================
DO \$\$
DECLARE
  v_plans INT;
  v_alloc INT;
  v_disb INT;
  v_loan INT;
  v_district INT;
  v_users INT;
  v_depts INT;
BEGIN
  SELECT COUNT(*) INTO v_plans FROM m_actionplan;
  SELECT COUNT(*) INTO v_alloc FROM t_allocate;
  SELECT COUNT(*) INTO v_disb FROM t_disbursement;
  SELECT COUNT(*) INTO v_loan FROM t_loan;
  SELECT COUNT(*) INTO v_district FROM t_project_district_allocation;
  SELECT COUNT(*) INTO v_users FROM sys_users;
  SELECT COUNT(*) INTO v_depts FROM c_department;

  RAISE NOTICE '==================================================';
  RAISE NOTICE '✅ ผลการรีเซ็ตฐานข้อมูลเพื่อเริ่มใช้งานจริง ปี 2570:';
  RAISE NOTICE '   - m_actionplan (โครงการคงเหลือ): % แถว', v_plans;
  RAISE NOTICE '   - t_allocate (จัดสรรคงเหลือ): % แถว', v_alloc;
  RAISE NOTICE '   - t_disbursement (เบิกจ่ายคงเหลือ): % แถว', v_disb;
  RAISE NOTICE '   - t_loan (เงินยืมคงเหลือ): % แถว', v_loan;
  RAISE NOTICE '   - t_project_district_allocation (จัดสรรพื้นที่คงเหลือ): % แถว', v_district;
  RAISE NOTICE '   - sys_users (ผู้ใช้งานที่ถูกเก็บรักษา): % บัญชี', v_users;
  RAISE NOTICE '   - c_department (กลุ่มงาน Master ที่ถูกเก็บรักษา): % รายการ', v_depts;
  RAISE NOTICE '==================================================';
END \$\$;

COMMIT;
