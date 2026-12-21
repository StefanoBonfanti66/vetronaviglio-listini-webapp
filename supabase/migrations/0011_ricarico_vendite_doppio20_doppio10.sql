-- Migrazione 0011: aggiunge le regole di vendita doppio20 e doppio10
-- Richiesta CEO 2026-12-21: fascia 2 -> doppio20, fascia 3 -> doppio10
--
-- Aggiorna il CHECK constraint su price_brackets.regola_vendita
-- per includere i nuovi valori oltre a doppio80 e percentuale.

ALTER TABLE public.price_brackets
  DROP CONSTRAINT price_brackets_regola_vendita_check;

ALTER TABLE public.price_brackets
  ADD CONSTRAINT price_brackets_regola_vendita_check
  CHECK (regola_vendita in ('doppio80', 'doppio20', 'doppio10', 'percentuale'));

-- Verifica
SELECT conname, pg_get_constraintdef(oid)
FROM pg_constraint
WHERE conrelid = 'public.price_brackets'::regclass
  AND conname = 'price_brackets_regola_vendita_check';
