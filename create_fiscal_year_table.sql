-- ========================================================
-- SQL SCRIPT: CREATE fiscal_year TABLE & DEFAULT SEED DATA
-- System: BMD LOEI (สำนักงานสาธารณสุขจังหวัดเลย)
-- ========================================================

-- 1. Create table fiscal_year if not exists
CREATE TABLE IF NOT EXISTS public.fiscal_year (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    fiscal_year_code INT UNIQUE NOT NULL,
    date_start DATE,
    date_end DATE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. Insert initial default fiscal years (2568, 2569, 2570)
INSERT INTO public.fiscal_year (fiscal_year_code, date_start, date_end)
VALUES 
    (2568, '2024-10-01', '2025-09-30'),
    (2569, '2025-10-01', '2026-09-30'),
    (2570, '2026-10-01', '2027-09-30')
ON CONFLICT (fiscal_year_code) DO UPDATE 
SET date_start = EXCLUDED.date_start,
    date_end = EXCLUDED.date_end,
    updated_at = NOW();

-- 3. Enable RLS and grant read access
ALTER TABLE public.fiscal_year ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow public read fiscal_year"
ON public.fiscal_year FOR SELECT
USING (true);
