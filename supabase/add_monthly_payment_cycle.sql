-- ==============================================================================
-- Migration: Add 'monthly' to customers.payment_cycle check constraint
-- ==============================================================================

DO $$
BEGIN
  -- Drop existing check constraint if it exists
  IF EXISTS (
    SELECT 1 
    FROM pg_constraint 
    WHERE conname = 'customers_payment_cycle_check'
  ) THEN
    ALTER TABLE public.customers DROP CONSTRAINT customers_payment_cycle_check;
  END IF;

  -- Re-add check constraint including 'monthly'
  ALTER TABLE public.customers 
    ADD CONSTRAINT customers_payment_cycle_check 
    CHECK (payment_cycle IN ('daily', 'weekly', 'bi_weekly', 'monthly'));
END $$;
