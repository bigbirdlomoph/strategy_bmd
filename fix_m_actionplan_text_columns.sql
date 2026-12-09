-- ==============================================================================
-- สคริปต์แก้ไขโครงสร้างตาราง m_actionplan ให้รองรับข้อความยาวไม่จำกัด (TEXT)
-- ป้องกัน Error: 22001 value too long for type character varying(255)
-- ระบบ BMD LOEI (สำนักงานสาธารณสุขจังหวัดเลย)
-- นำโค้ดนี้ไปรันที่ Supabase Dashboard -> SQL Editor (โปรเจกต์: gkyisroaepoclhdlnaqc)
-- ==============================================================================

BEGIN;

-- 1. ปลดล็อก View เดิมชั่วคราว เพื่อให้สามารถแก้ไข Column Types ได้
DROP VIEW IF EXISTS v_actionplan CASCADE;

-- 2. ขยายฟิลด์ข้อความในตาราง m_actionplan ทั้งหมดให้เป็น TEXT (ไม่จำกัดความยาว 255 ตัวอักษร)
ALTER TABLE m_actionplan ALTER COLUMN sub_activity TYPE TEXT;
ALTER TABLE m_actionplan ALTER COLUMN main_activity TYPE TEXT;
ALTER TABLE m_actionplan ALTER COLUMN project_name TYPE TEXT;
ALTER TABLE m_actionplan ALTER COLUMN workgroup TYPE TEXT;
ALTER TABLE m_actionplan ALTER COLUMN plan_name TYPE TEXT;
ALTER TABLE m_actionplan ALTER COLUMN responsible_person TYPE TEXT;
ALTER TABLE m_actionplan ALTER COLUMN budget_type_name TYPE TEXT;
ALTER TABLE m_actionplan ALTER COLUMN budget_source TYPE TEXT;
ALTER TABLE m_actionplan ALTER COLUMN expense_category TYPE TEXT;

-- 3. สร้าง View v_actionplan กลับคืนมาอย่างสมบูรณ์แบบ (ด้วยโครงสร้าง TEXT ใหม่)
CREATE OR REPLACE VIEW v_actionplan AS
 SELECT m.id,
    m.project_code,
    m.fiscal_year,
    m.c_category_id,
    m.c_plan_id,
    m.c_department_id,
    m.c_budget_type_id,
    m.c_source_id,
    m.project_sequence,
    m.project_name,
    m.main_activity,
    m.sub_activity,
    m.responsible_person,
    m.budget_code,
    m.activity_code,
    COALESCE(( SELECT sum(t_allocate.allocated_amount) AS sum
           FROM t_allocate
          WHERE t_allocate.m_actionplan_id = m.id), m.approved_budget, 0::numeric)::numeric(15,2) AS approved_budget,
    m.status,
    m.kpi_adjustment,
    m.operation_type,
    m.expense_type,
    m.expense_details,
    m.project_remark,
    m.created_at,
    m.updated_at,
    m.target_months,
    m.target_quarter,
    m.plan_months,
    m.approved_plan_budget,
    m.expense_category,
    m.budget_details,
    m.target_group,
    COALESCE(b.budget_type_name, m.budget_type_name) AS budget_type_name,
    COALESCE(s.source_name, m.budget_source) AS budget_source,
    COALESCE(( SELECT sum(t_disbursement.disbursed_amount) AS sum
           FROM t_disbursement
          WHERE t_disbursement.m_actionplan_id = m.id), m.spent, 0::numeric)::numeric(15,2) AS spent,
    COALESCE(( SELECT sum(t_loan.loan_amount - COALESCE(t_loan.cleared_amount, 0::numeric)) AS sum
           FROM t_loan
          WHERE t_loan.m_actionplan_id = m.id AND (t_loan.clearing_status IS NULL OR (t_loan.clearing_status::text <> ALL (ARRAY['ล้างหนี้แล้ว'::character varying, 'cleared'::character varying]::text[])))), m.loan, 0::numeric)::numeric(15,2) AS loan,
    COALESCE(p.plan_name, m.plan_name) AS plan_name,
    COALESCE(d.department_name, m.workgroup) AS workgroup,
    m.project_no,
    m.c_plan_status_id,
    d.department_name,
    p.plan_name AS c_plan_name,
    b.budget_type_name AS c_budget_type_name,
    s.source_name AS c_source_name,
    st.status_name AS resolved_status_name,
    st.badge_color AS status_badge_color
   FROM m_actionplan m
     LEFT JOIN c_department d ON m.c_department_id = d.id
     LEFT JOIN c_plan p ON m.c_plan_id = p.id
     LEFT JOIN c_budget_type b ON m.c_budget_type_id = b.id
     LEFT JOIN c_source s ON m.c_source_id = s.id
     LEFT JOIN c_plan_status st ON m.c_plan_status_id = st.id;

COMMIT;

-- ตรวจสอบผลลัพธ์
SELECT column_name, data_type 
FROM information_schema.columns 
WHERE table_name = 'm_actionplan' AND column_name IN ('sub_activity', 'main_activity', 'project_name');
